#!/usr/bin/env python3
"""Generate annotated Thumb-2 disassembly (.asm) and ARM ELF from symbols.json.

Re-run this script whenever you edit symbols.json to refresh disasm/ and build/firmware.elf.
"""

import collections
import json
import os
import struct
from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB, CS_MODE_MCLASS
from capstone.arm import ARM_OP_IMM, ARM_OP_MEM, ARM_REG_PC

from analyze import (
    FLASH_BASE,
    RODATA_END,
    RODATA_START,
    SRAM_BASE,
    SRAM_DATA_END,
    SRAM_END,
    TEXT_END,
    TEXT_START,
    decode_movw_movt,
    resolve_periph,
)

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXTRACTED_DIR = os.path.join(ROOT_DIR, "extracted")
ANALYSIS_DIR = os.path.join(ROOT_DIR, "analysis")
DISASM_DIR = os.path.join(ROOT_DIR, "disasm")
SUBSYS_DIR = os.path.join(DISASM_DIR, "by_subsystem")
BUILD_DIR = os.path.join(ROOT_DIR, "build")
SYMBOLS_PATH = os.path.join(ROOT_DIR, "symbols.json")


def load_inputs():
    with open(os.path.join(EXTRACTED_DIR, "payload.bin"), "rb") as f:
        payload = f.read()
    with open(os.path.join(EXTRACTED_DIR, "sram_data_init.bin"), "rb") as f:
        sram_data = f.read()
    with open(SYMBOLS_PATH, "r", encoding="utf-8") as f:
        symbols = json.load(f)
    with open(os.path.join(ANALYSIS_DIR, "callgraph.json"), "r", encoding="utf-8") as f:
        callgraph = json.load(f)
    return payload, sram_data, symbols, callgraph


def build_name_lookup(symbols: dict) -> tuple[dict[int, str], dict[int, str], dict[int, str]]:
    func_names = {int(k, 16): v["name"] for k, v in symbols["functions"].items()}
    global_names = {int(k, 16): v["name"] for k, v in symbols["globals"].items()}
    table_names = {int(k, 16): v["name"] for k, v in symbols["tables"].items()}
    return func_names, global_names, table_names


def describe_value(val: int, func_names: dict, global_names: dict, table_names: dict, sram_data: bytes, payload: bytes) -> str:
    rp = resolve_periph(val)
    if rp:
        return rp[1]
    if val in global_names:
        gname = global_names[val]
        if SRAM_BASE <= val < SRAM_DATA_END:
            off = val - SRAM_BASE
            if all(32 <= b < 127 for b in sram_data[off : off + 4]):
                s = sram_data[off : off + 24].split(b"\x00", 1)[0].decode("ascii", "ignore")
                return f"{gname} ({s!r})"
        return gname
    if val in table_names:
        return table_names[val]
    if (val & ~1) in func_names and FLASH_BASE <= val < TEXT_END:
        return func_names[val & ~1]
    if SRAM_BASE <= val < SRAM_END:
        sec = ".data" if val < SRAM_DATA_END else ".bss"
        return f"SRAM_{sec}_0x{val:08X}"
    if RODATA_START <= val < RODATA_END:
        return f"RODATA_0x{val:08X}"
    return ""


def disasm_function(
    va: int,
    end: int,
    payload: bytes,
    sram_data: bytes,
    symbols: dict,
    cg_func: dict,
    func_names: dict,
    global_names: dict,
    table_names: dict,
    md: Cs,
) -> list[str]:
    f_sym = symbols["functions"].get(f"0x{va:08X}", {})
    name = f_sym.get("name", f"sub_{va:08x}")
    subsys = f_sym.get("subsystem", "control")
    comment = f_sym.get("comment", "")

    callers = [func_names.get(c, f"0x{c:08X}") for c in cg_func.get("callers", [])]
    callees = [func_names.get(c, f"0x{c:08X}") for c in cg_func.get("callees", [])]
    periphs = cg_func.get("periph_regs", [])

    lines = [
        "; ===========================================================================",
        f"; Function: {name} @ 0x{va:08X} (size={end - va} bytes, subsystem={subsys})",
    ]
    if comment:
        lines.append(f"; Note:     {comment}")
    if callers:
        lines.append(f"; Callers:  {', '.join(callers[:12])}" + (" ..." if len(callers) > 12 else ""))
    if callees:
        lines.append(f"; Callees:  {', '.join(callees[:12])}" + (" ..." if len(callees) > 12 else ""))
    if periphs:
        lines.append(f"; Periphs:  {', '.join(periphs[:12])}" + (" ..." if len(periphs) > 12 else ""))
    lines.append(f"{name}:")

    # Collect literal pool & switch table byte masks inside [va, end)
    sw_bytes: set[int] = set()
    for lo, hi in cg_func.get("switch_tables", []):
        for a in range(lo, hi, 2):
            sw_bytes.add(a)
    if va == 0x08022C70:
        for a in range(0x08022E98, 0x08022F98, 2):
            sw_bytes.add(a)

    lit_words: set[int] = set()
    # Pre-scan for PC-relative LDR pool addresses inside [va, end)
    for insn in md.disasm(payload[va - FLASH_BASE : end - FLASH_BASE], va):
        if insn.address in sw_bytes:
            continue
        if insn.mnemonic.startswith("ldr") and len(insn.operands) >= 2:
            op1 = insn.operands[1]
            if op1.type == ARM_OP_MEM and op1.mem.base == ARM_REG_PC:
                pool_va = ((insn.address + 4) & ~3) + op1.mem.disp
                if va <= pool_va < end:
                    lit_words.add(pool_va)

    lit_halves: set[int] = set()
    for w in lit_words:
        lit_halves.add(w)
        lit_halves.add(w + 2)

    movw_state: dict[int, tuple[int, int]] = {}
    pos = va
    while pos < end:
        if pos in lit_words and pos + 4 <= end:
            val = struct.unpack_from("<I", payload, pos - FLASH_BASE)[0]
            desc = describe_value(val, func_names, global_names, table_names, sram_data, payload)
            cmt = f" ; {desc}" if desc else ""
            lines.append(f"  0x{pos:08x}: {val:08x}  .word    0x{val:08X}{cmt}")
            pos += 4
            continue
        if pos in lit_halves or pos in sw_bytes:
            hw = struct.unpack_from("<H", payload, pos - FLASH_BASE)[0]
            kind = "switch_tbl" if pos in sw_bytes else "lit_pad"
            lines.append(f"  0x{pos:08x}: {hw:04x}      .hword   0x{hw:04X} ; {kind}")
            pos += 2
            continue

        # Disassemble contiguous code run up to next data item
        run_end = pos + 2
        while run_end < end and run_end not in lit_halves and run_end not in sw_bytes:
            run_end += 2

        insns = list(md.disasm(payload[pos - FLASH_BASE : run_end - FLASH_BASE], pos))
        if not insns:
            hw = struct.unpack_from("<H", payload, pos - FLASH_BASE)[0]
            lines.append(f"  0x{pos:08x}: {hw:04x}      .hword   0x{hw:04X} ; undecoded")
            pos += 2
            continue

        for insn in insns:
            annots = []
            # Resolve branch targets
            if insn.mnemonic.startswith(("bl", "b")) and len(insn.operands) == 1 and insn.operands[0].type == ARM_OP_IMM:
                tgt = insn.operands[0].imm & ~1
                if tgt in func_names:
                    annots.append(func_names[tgt])
            elif insn.mnemonic in ("cbz", "cbnz") and len(insn.operands) == 2 and insn.operands[1].type == ARM_OP_IMM:
                tgt = insn.operands[1].imm & ~1
                if tgt in func_names:
                    annots.append(func_names[tgt])

            # Resolve PC-relative LDR literal
            if insn.mnemonic.startswith("ldr") and len(insn.operands) >= 2:
                op1 = insn.operands[1]
                if op1.type == ARM_OP_MEM and op1.mem.base == ARM_REG_PC:
                    pool_va = ((insn.address + 4) & ~3) + op1.mem.disp
                    pool_off = pool_va - FLASH_BASE
                    if 0 <= pool_off <= len(payload) - 4:
                        val = struct.unpack_from("<I", payload, pool_off)[0]
                        desc = describe_value(val, func_names, global_names, table_names, sram_data, payload)
                        annots.append(f"=0x{val:08X}" + (f" ({desc})" if desc else ""))

            # Resolve MOVW + MOVT 32-bit constants
            if insn.size == 4:
                hw1, hw2 = struct.unpack_from("<HH", payload, insn.address - FLASH_BASE)
                d = decode_movw_movt(hw1, hw2)
                if d:
                    kind, rd, imm16 = d
                    if kind == "MOVW":
                        movw_state[rd] = (insn.address, imm16)
                    elif kind == "MOVT" and rd in movw_state:
                        prev_pc, lo = movw_state[rd]
                        if insn.address - prev_pc <= 32:
                            val = (imm16 << 16) | lo
                            desc = describe_value(val, func_names, global_names, table_names, sram_data, payload)
                            annots.append(f"=0x{val:08X}" + (f" ({desc})" if desc else ""))
                        del movw_state[rd]

            cmt = f" ; {' | '.join(annots)}" if annots else ""
            lines.append(f"  0x{insn.address:08x}: {insn.bytes.hex():8s}  {insn.mnemonic:8s} {insn.op_str}{cmt}")
            pos = insn.address + insn.size

        # If Capstone stopped short of run_end (e.g., data word inside code stream), advance 2 bytes
        if pos < run_end:
            hw = struct.unpack_from("<H", payload, pos - FLASH_BASE)[0]
            lines.append(f"  0x{pos:08x}: {hw:04x}      .hword   0x{hw:04X} ; raw")
            pos += 2

    lines.append("")
    return lines


def build_arm_elf(payload: bytes, sram_data: bytes, symbols: dict, out_path: str) -> None:
    """Emit a standard 32-bit little-endian ARM ELF with .text, .rodata, .data, .bss, and .symtab."""
    text_bytes = payload[: TEXT_END - FLASH_BASE]
    rodata_bytes = payload[RODATA_START - FLASH_BASE :]  # up to end of payload (includes Region$$Table & compressed .data)

    # Align section offsets in ELF file
    def align4(n: int) -> int:
        return (n + 3) & ~3

    # Sections:
    # 0: null
    # 1: .text    (PROGBITS, ALLOC|EXECINSTR, addr=0x0800A800)
    # 2: .rodata  (PROGBITS, ALLOC,           addr=0x080231D0)
    # 3: .data    (PROGBITS, ALLOC|WRITE,     addr=0x20000000)
    # 4: .bss     (NOBITS,   ALLOC|WRITE,     addr=0x200010A8, size=0x8330)
    # 5: .symtab
    # 6: .strtab
    # 7: .shstrtab
    shstr_names = [b"", b".text", b".rodata", b".data", b".bss", b".symtab", b".strtab", b".shstrtab"]
    shstrtab = bytearray()
    sh_name_offs = []
    for n in shstr_names:
        sh_name_offs.append(len(shstrtab))
        shstrtab.extend(n + b"\x00")

    # Build .strtab and .symtab
    strtab = bytearray(b"\x00")
    sym_entries = [
        # STN_UNDEF
        struct.pack("<IIIBBH", 0, 0, 0, 0, 0, 0)
    ]

    def add_sym(name: str, value: int, size: int, st_info: int, shndx: int):
        off = len(strtab)
        strtab.extend(name.encode("utf-8") + b"\x00")
        sym_entries.append(struct.pack("<IIIBBH", off, value, size, st_info, 0, shndx))

    # Add section symbols (STT_SECTION = 3, STB_LOCAL = 0 -> info = 0x03)
    add_sym(".text", FLASH_BASE, 0, 0x03, 1)
    add_sym(".rodata", RODATA_START, 0, 0x03, 2)
    add_sym(".data", SRAM_BASE, 0, 0x03, 3)
    add_sym(".bss", SRAM_DATA_END, 0, 0x03, 4)
    local_count = len(sym_entries)

    # Add Thumb functions (STB_GLOBAL=1, STT_FUNC=2 -> 0x12, value = va | 1)
    for addr_str, info in sorted(symbols["functions"].items(), key=lambda kv: int(kv[0], 16)):
        va = int(addr_str, 16)
        add_sym(info["name"], va | 1, info.get("size", 0), 0x12, 1)

    # Add .rodata tables (STB_GLOBAL=1, STT_OBJECT=1 -> 0x11)
    for addr_str, info in sorted(symbols["tables"].items(), key=lambda kv: int(kv[0], 16)):
        va = int(addr_str, 16)
        add_sym(info["name"], va, info.get("size", 0), 0x11, 2)

    # Add SRAM globals
    for addr_str, info in sorted(symbols["globals"].items(), key=lambda kv: int(kv[0], 16)):
        va = int(addr_str, 16)
        shndx = 3 if va < SRAM_DATA_END else 4
        add_sym(info["name"], va, info.get("size", 4), 0x11, shndx)

    symtab = b"".join(sym_entries)

    ehdr_size = 52
    phdr_size = 32
    num_phdrs = 2  # PT_LOAD Flash, PT_LOAD SRAM
    data_start = align4(ehdr_size + phdr_size * num_phdrs)

    off_text = data_start
    off_rodata = align4(off_text + len(text_bytes))
    off_data = align4(off_rodata + len(rodata_bytes))
    off_symtab = align4(off_data + len(sram_data))
    off_strtab = align4(off_symtab + len(symtab))
    off_shstrtab = align4(off_strtab + len(strtab))
    off_shdrs = align4(off_shstrtab + len(shstrtab))

    # Program headers:
    # 1. Flash segment (0x0800A800 .. end of payload)
    flash_filesz = (off_rodata + len(rodata_bytes)) - off_text
    # Ensure contiguous Flash in segment 1 by checking off_rodata == off_text + len(text_bytes)
    assert off_rodata == off_text + len(text_bytes), "text_bytes must be 4-byte aligned"
    phdr_flash = struct.pack(
        "<8I",
        1,              # PT_LOAD
        off_text,       # p_offset
        FLASH_BASE,     # p_vaddr
        FLASH_BASE,     # p_paddr
        len(payload),   # p_filesz
        len(payload),   # p_memsz
        5,              # PF_R | PF_X
        4,              # p_align
    )
    # 2. SRAM segment (.data + .bss)
    sram_memsz = (SRAM_END - SRAM_BASE)
    phdr_sram = struct.pack(
        "<8I",
        1,              # PT_LOAD
        off_data,       # p_offset
        SRAM_BASE,      # p_vaddr
        SRAM_BASE,      # p_paddr
        len(sram_data), # p_filesz
        sram_memsz,     # p_memsz
        6,              # PF_R | PF_W
        4,              # p_align
    )

    shdrs = [
        struct.pack("<10I", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
        struct.pack("<10I", sh_name_offs[1], 1, 6, FLASH_BASE, off_text, len(text_bytes), 0, 0, 4, 0),      # .text
        struct.pack("<10I", sh_name_offs[2], 1, 2, RODATA_START, off_rodata, len(rodata_bytes), 0, 0, 4, 0), # .rodata
        struct.pack("<10I", sh_name_offs[3], 1, 3, SRAM_BASE, off_data, len(sram_data), 0, 0, 4, 0),        # .data
        struct.pack("<10I", sh_name_offs[4], 8, 3, SRAM_DATA_END, off_data + len(sram_data), SRAM_END - SRAM_DATA_END, 0, 0, 4, 0), # .bss
        struct.pack("<10I", sh_name_offs[5], 2, 0, 0, off_symtab, len(symtab), 6, local_count, 4, 16),       # .symtab (link=.strtab)
        struct.pack("<10I", sh_name_offs[6], 3, 0, 0, off_strtab, len(strtab), 0, 0, 1, 0),                  # .strtab
        struct.pack("<10I", sh_name_offs[7], 3, 0, 0, off_shstrtab, len(shstrtab), 0, 0, 1, 0),              # .shstrtab
    ]

    entry_va = struct.unpack_from("<I", payload, 4)[0]  # Reset_Handler | 1
    ehdr = struct.pack(
        "<16sHHIIIIIHHHHHH",
        b"\x7fELF\x01\x01\x01\x00" + b"\x00" * 8,
        2,          # ET_EXEC
        40,         # EM_ARM
        1,          # EV_CURRENT
        entry_va,   # e_entry
        ehdr_size,  # e_phoff
        off_shdrs,  # e_shoff
        0x05000200, # EF_ARM_EABI_VER5 | EF_ARM_SOFT_FLOAT
        ehdr_size,
        phdr_size,
        num_phdrs,
        40,
        len(shdrs),
        7,          # e_shstrndx = .shstrtab
    )

    out = bytearray(off_shdrs + len(shdrs) * 40)
    out[0:ehdr_size] = ehdr
    out[ehdr_size : ehdr_size + phdr_size] = phdr_flash
    out[ehdr_size + phdr_size : ehdr_size + 2 * phdr_size] = phdr_sram
    out[off_text : off_text + len(text_bytes)] = text_bytes
    out[off_rodata : off_rodata + len(rodata_bytes)] = rodata_bytes
    out[off_data : off_data + len(sram_data)] = sram_data
    out[off_symtab : off_symtab + len(symtab)] = symtab
    out[off_strtab : off_strtab + len(strtab)] = strtab
    out[off_shstrtab : off_shstrtab + len(shstrtab)] = shstrtab
    for i, s in enumerate(shdrs):
        p = off_shdrs + i * 40
        out[p : p + 40] = s

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "wb") as f:
        f.write(out)


def main() -> None:
    os.makedirs(SUBSYS_DIR, exist_ok=True)
    os.makedirs(BUILD_DIR, exist_ok=True)

    payload, sram_data, symbols, callgraph = load_inputs()
    func_names, global_names, table_names = build_name_lookup(symbols)
    md = Cs(CS_ARCH_ARM, CS_MODE_THUMB | CS_MODE_MCLASS)
    md.detail = True

    all_lines = [
        "; ===========================================================================",
        "; Bafang M510RS Firmware Annotated Disassembly (GD32F303 / ARM Cortex-M4)",
        "; Source: M510RSC4814F804002.4_G522_250W.bin (payload base 0x0800A800)",
        "; Edit symbols.json and run `python tools/disassemble.py` to update labels.",
        "; ===========================================================================",
        "",
        "; --- Vector Table (0x0800A800 .. 0x0800A92F) ---",
    ]
    vt = struct.unpack_from("<76I", payload, 0)
    for i, v in enumerate(vt):
        va = FLASH_BASE + i * 4
        if i == 0:
            all_lines.append(f"  0x{va:08x}: {v:08x}  .word    0x{v:08X} ; Initial SP")
        else:
            lbl = func_names.get(v & ~1, f"0x{v:08X}")
            irq = f"SYS_{i}" if i < 16 else f"IRQ_{i-16}"
            all_lines.append(f"  0x{va:08x}: {v:08x}  .word    0x{v:08X} ; {irq} -> {lbl}")
    all_lines.append("")

    # Map subsystem -> output filename
    subsys_files = {
        "startup": "startup_keil.asm",
        "foc_motor": "foc_motor_tim1_adc.asm",
        "adc": "foc_motor_tim1_adc.asm",
        "can": "can_bus.asm",
        "flash_crc": "flash_crc_eeprom.asm",
        "usart_spi": "usart_spi_sensors.asm",
        "system": "system_rcc_gpio_dma.asm",
        "control": "control_logic.asm",
        "stdlib": "startup_keil.asm",
    }
    subsys_buckets: dict[str, list[str]] = collections.defaultdict(list)

    sorted_funcs = sorted(
        ((int(k, 16), v) for k, v in callgraph["functions"].items()),
        key=lambda kv: kv[0],
    )
    for va, cg_func in sorted_funcs:
        end = cg_func["end"]
        flines = disasm_function(
            va, end, payload, sram_data, symbols, cg_func, func_names, global_names, table_names, md
        )
        all_lines.extend(flines)
        sub = symbols["functions"].get(f"0x{va:08X}", {}).get("subsystem", "control")
        fname = subsys_files.get(sub, "control_logic.asm")
        subsys_buckets[fname].extend(flines)

    fw_asm_path = os.path.join(DISASM_DIR, "firmware.asm")
    with open(fw_asm_path, "w", encoding="utf-8") as f:
        f.write("\n".join(all_lines))

    for fname, lines in subsys_buckets.items():
        with open(os.path.join(SUBSYS_DIR, fname), "w", encoding="utf-8") as f:
            f.write(f"; Subsystem Disassembly: {fname}\n; Re-generate via: python tools/disassemble.py\n\n")
            f.write("\n".join(lines))

    elf_path = os.path.join(BUILD_DIR, "firmware.elf")
    build_arm_elf(payload, sram_data, symbols, elf_path)

    print(f"Wrote {fw_asm_path} ({len(all_lines)} lines)")
    print(f"Wrote {len(subsys_buckets)} subsystem files under {SUBSYS_DIR}")
    print(f"Wrote {elf_path}")


if __name__ == "__main__":
    main()
