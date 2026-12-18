#!/usr/bin/env python3
"""Compile custom C/ASM patches for Bafang M510RS, link against symbols.json, and pack .bin."""

import argparse
import glob
import json
import os
import shutil
import struct
import subprocess
import sys
import tempfile

from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB, CS_MODE_MCLASS
from elftools.elf.elffile import ELFFile

from pack import DATA_ORIG_SLOT_SIZE, REGION_TABLE_VA, prepare_data, repack
from unpack import EXTRACTED_DIR, FLASH_BASE, crc16_xmodem

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_DIR = os.path.join(ROOT_DIR, "src")
BUILD_DIR = os.path.join(ROOT_DIR, "build")
SYMBOLS_PATH = os.path.join(ROOT_DIR, "symbols.json")


def find_toolchain() -> tuple[str, list[str]]:
    gcc = shutil.which("arm-none-eabi-gcc")
    if gcc:
        return "gcc", [gcc]
    # Use python -m ziglang cc
    r = subprocess.run([sys.executable, "-m", "ziglang", "version"], capture_output=True, text=True)
    if r.returncode == 0:
        return "zig", [sys.executable, "-m", "ziglang", "cc"]
    raise SystemExit("No ARM Thumb-2 compiler found (install arm-none-eabi-gcc or pip install ziglang).")


def generate_symbols_ld(symbols_path: str, out_ld: str) -> dict[str, int]:
    with open(symbols_path, "r", encoding="utf-8") as f:
        symbols = json.load(f)

    sym_map: dict[str, int] = {}
    lines = ["/* Auto-generated from symbols.json by tools/build_patch.py */", ""]
    for addr_hex, info in sorted(symbols.get("functions", {}).items(), key=lambda kv: int(kv[0], 16)):
        va = int(addr_hex, 16) | 1  # Thumb interworking bit
        name = info["name"]
        if name not in sym_map:
            sym_map[name] = va
            lines.append(f"PROVIDE({name} = 0x{va:08X});")
    lines.append("")
    for section in ("tables", "globals"):
        for addr_hex, info in sorted(symbols.get(section, {}).items(), key=lambda kv: int(kv[0], 16)):
            va = int(addr_hex, 16)
            name = info["name"]
            if name not in sym_map:
                sym_map[name] = va
                lines.append(f"PROVIDE({name} = 0x{va:08X});")

    os.makedirs(os.path.dirname(out_ld), exist_ok=True)
    with open(out_ld, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    return sym_map


def encode_thumb_bw(from_va: int, to_va: int) -> bytes:
    """Encode 32-bit Thumb-2 unconditional branch B.W <to_va> at <from_va>."""
    from_va &= ~1
    to_va &= ~1
    offset = to_va - (from_va + 4)
    if not (-(1 << 24) <= offset < (1 << 24)):
        raise ValueError(f"B.W target out of +/-16MB range: 0x{from_va:08X} -> 0x{to_va:08X}")
    if offset < 0:
        imm25 = offset + (1 << 25)
    else:
        imm25 = offset
    s = (imm25 >> 24) & 1
    i1 = (imm25 >> 23) & 1
    i2 = (imm25 >> 22) & 1
    imm10 = (imm25 >> 12) & 0x3FF
    imm11 = (imm25 >> 1) & 0x7FF
    j1 = (1 - i1) ^ s
    j2 = (1 - i2) ^ s
    hw1 = 0xF000 | (s << 10) | imm10
    hw2 = 0x9000 | (j1 << 13) | (j2 << 11) | imm11
    return struct.pack("<HH", hw1, hw2)


def compile_and_link(
    c_files: list[str],
    patch_base_va: int,
    symbols_ld: str,
    out_elf: str,
    include_dirs: list[str],
) -> tuple[bytes, dict[str, int]]:
    kind, cmd_prefix = find_toolchain()
    patch_ld = os.path.join(os.path.dirname(out_elf), "_patch_layout.ld")
    with open(patch_ld, "w", encoding="utf-8") as f:
        f.write(
            f"""INCLUDE "{symbols_ld.replace(os.sep, '/')}"
MEMORY
{{
  PATCH_FLASH (rx) : ORIGIN = 0x{patch_base_va:08X}, LENGTH = 0x10000
}}
SECTIONS
{{
  .text 0x{patch_base_va:08X} : {{
    KEEP(*(.text*))
    KEEP(*(.rodata*))
  }} > PATCH_FLASH
  /DISCARD/ : {{
    *(.ARM.exidx*)
    *(.ARM.attributes*)
    *(.comment*)
  }}
}}
"""
        )

    if kind == "gcc":
        cmd = (
            cmd_prefix
            + [
                "-mcpu=cortex-m4",
                "-mthumb",
                "-mfloat-abi=soft",
                "-Os",
                "-ffunction-sections",
                "-fdata-sections",
                "-nostdlib",
                "-Wl,--gc-sections",
                "-T",
                patch_ld,
                "-o",
                out_elf,
            ]
            + [f"-I{d}" for d in include_dirs]
            + c_files
        )
    else:
        cmd = (
            cmd_prefix
            + [
                "-target",
                "thumb-freestanding-eabi",
                "-mcpu=cortex_m4",
                "-mfloat-abi=soft",
                "-Os",
                "-g",
                "-ffunction-sections",
                "-fdata-sections",
                "-nostdlib",
                "-fno-builtin",
                "-Wl,-T," + patch_ld,
                "-o",
                out_elf,
            ]
            + [f"-I{d}" for d in include_dirs]
            + c_files
        )

    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        raise RuntimeError(f"Compile/link failed:\nCMD: {' '.join(cmd)}\nSTDERR:\n{res.stderr}\nSTDOUT:\n{res.stdout}")

    # Extract flat binary bytes of .text (starting at patch_base_va) + defined symbols via pyelftools
    defined_syms: dict[str, int] = {}
    blob = bytearray()
    with open(out_elf, "rb") as f:
        elf = ELFFile(f)
        text_sec = elf.get_section_by_name(".text")
        if text_sec is not None:
            blob.extend(text_sec.data())
        symtab = elf.get_section_by_name(".symtab")
        if symtab is not None:
            for sym in symtab.iter_symbols():
                if sym.name and sym["st_value"] >= patch_base_va:
                    defined_syms[sym.name] = sym["st_value"]

    return bytes(blob), defined_syms


def build_from_sources(
    c_files: list[str],
    hooks_list: list[dict],
    out_bin: str,
    data_bin: str | None = None,
    patch_json: str | None = None,
) -> tuple[bytes, dict[str, int], int]:
    os.makedirs(BUILD_DIR, exist_ok=True)
    symbols_ld = os.path.join(BUILD_DIR, "symbols.ld")
    sym_map = generate_symbols_ld(SYMBOLS_PATH, symbols_ld)

    payload_path = os.path.join(EXTRACTED_DIR, "payload.bin")
    with open(payload_path, "rb") as f:
        payload_len = len(f.read())

    # Link after both the payload and any relocated SRAM initializer.
    patch_base_va = FLASH_BASE + ((payload_len + 3) & ~3)
    if data_bin:
        size = len(prepare_data(data_bin))
        if size > DATA_ORIG_SLOT_SIZE:
            patch_base_va += size
    patch_elf = os.path.join(BUILD_DIR, "patch.elf")
    code_blob, defined_syms = compile_and_link(
        c_files, patch_base_va, symbols_ld, patch_elf, [SRC_DIR]
    )

    blobs: list[tuple[int, bytes]] = []
    if code_blob:
        blobs.append((patch_base_va, code_blob))
        print(f"Compiled patch code: {len(code_blob)} bytes @ 0x{patch_base_va:08X}")

    for h in hooks_list:
        tgt_spec = h["target"]
        if isinstance(tgt_spec, str) and tgt_spec in sym_map:
            tgt_va = sym_map[tgt_spec] & ~1
        else:
            tgt_va = (int(tgt_spec, 16) if isinstance(tgt_spec, str) else int(tgt_spec)) & ~1

        rep_name = h["replacement"]
        if rep_name not in defined_syms:
            raise ValueError(f"Replacement symbol {rep_name!r} not found in compiled patch ELF!")
        rep_va = defined_syms[rep_name] & ~1

        bw = encode_thumb_bw(tgt_va, rep_va)
        blobs.append((tgt_va, bw))
        print(f"  Trampoline @ 0x{tgt_va:08X}: B.W 0x{rep_va:08X} ({rep_name})")

    final_bin = repack(
        os.path.join(EXTRACTED_DIR, "header.bin"),
        payload_path,
        out_bin,
        data_bin_path=data_bin,
        patch_json_path=patch_json,
        extra_code_blobs=blobs,
    )
    return final_bin, defined_syms, patch_base_va


def self_test() -> None:
    print("Running build_patch.py --self-test ...")
    with tempfile.TemporaryDirectory() as tmpdir:
        test_c = os.path.join(tmpdir, "test_hook.c")
        with open(test_c, "w", encoding="utf-8") as f:
            f.write(
                """#include "firmware_api.h"

uint32_t test_hook_fn(void) {
    iwdg_feed();
    return systick_check_countflag() + 1U;
}
"""
            )
        out_bin = os.path.join(tmpdir, "test_out.bin")
        hooks = [{"target": "0x0801ABD4", "replacement": "test_hook_fn"}]
        final_bin, defined_syms, patch_base = build_from_sources([test_c], hooks, out_bin)

        # Verify CRC16-XMODEM
        stored_crc = struct.unpack_from(">H", final_bin, 0x10)[0]
        comp_crc = crc16_xmodem(final_bin[0x20:])
        assert stored_crc == comp_crc, f"CRC mismatch: {stored_crc:04x} != {comp_crc:04x}"

        # Disassemble trampoline & compiled hook with Capstone
        md = Cs(CS_ARCH_ARM, CS_MODE_THUMB | CS_MODE_MCLASS)
        tramp_off = 0x20 + (0x0801ABD4 - FLASH_BASE)
        tramp_insns = list(md.disasm(final_bin[tramp_off : tramp_off + 4], 0x0801ABD4))
        assert len(tramp_insns) == 1 and tramp_insns[0].mnemonic == "b.w"
        hook_va = defined_syms["test_hook_fn"] & ~1
        assert int(tramp_insns[0].op_str.lstrip("#"), 0) == hook_va
        hook_off = 0x20 + (hook_va - FLASH_BASE)
        hook_insns = list(md.disasm(final_bin[hook_off : hook_off + 32], hook_va))
        print(f"  Verified trampoline: 0x{tramp_insns[0].address:08X} {tramp_insns[0].mnemonic} {tramp_insns[0].op_str}")
        for ins in hook_insns[:8]:
            print(f"  Verified hook insn:  0x{ins.address:08X} {ins.mnemonic} {ins.op_str}")
            if ins.mnemonic == "pop" or ins.mnemonic == "bx":
                break
        # Rebuild with the initializer that currently overflows its original slot.
        data_path = os.path.join(EXTRACTED_DIR, "sram_data_init.bin")
        combined, _, code_va = build_from_sources([test_c], hooks, out_bin, data_bin=data_path)
        payload = combined[0x20:]
        src = struct.unpack_from("<I", payload, REGION_TABLE_VA - FLASH_BASE)[0]
        compressed = prepare_data(data_path)
        assert src + len(compressed) <= code_va
        assert payload[src - FLASH_BASE:src - FLASH_BASE + len(compressed)] == compressed
        print(f"[PASS] build_patch self-test passed! (CRC16=0x{comp_crc:04X}, total={len(final_bin)}B)")


def main() -> None:
    parser = argparse.ArgumentParser(description="Compile C/ASM patches and pack Bafang M510RS firmware.")
    parser.add_argument("--hooks-json", default=os.path.join(SRC_DIR, "hooks.json"))
    parser.add_argument("--data-bin", default=None)
    parser.add_argument("--patch-json", default=None)
    parser.add_argument("-o", "--out", default=os.path.join(BUILD_DIR, "M510RS_patched.bin"))
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()

    if args.self_test:
        self_test()
        return

    c_files = sorted(glob.glob(os.path.join(SRC_DIR, "*.c")) + glob.glob(os.path.join(SRC_DIR, "*.s")))
    hooks_list = []
    if os.path.exists(args.hooks_json):
        with open(args.hooks_json, "r", encoding="utf-8") as f:
            hooks_list = json.load(f).get("hooks", [])

    build_from_sources(c_files, hooks_list, args.out, data_bin=args.data_bin, patch_json=args.patch_json)


if __name__ == "__main__":
    main()
