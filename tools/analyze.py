#!/usr/bin/env python3
"""Static analyzer for Bafang M510RS (GD32F303) firmware.

Discovers functions, resolves MOVW/MOVT and literal-pool constants, maps GD32F303
peripherals, builds the call graph, identifies subsystems and .rodata tables, and
produces symbols.json, analysis/callgraph.json, and analysis/firmware_report.md.
"""

import collections
import json
import os
import re
import struct
from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB, CS_MODE_MCLASS
from capstone.arm import ARM_OP_IMM, ARM_OP_MEM, ARM_OP_REG, ARM_REG_PC

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXTRACTED_DIR = os.path.join(ROOT_DIR, "extracted")
ANALYSIS_DIR = os.path.join(ROOT_DIR, "analysis")
SYMBOLS_PATH = os.path.join(ROOT_DIR, "symbols.json")

FLASH_BASE = 0x0800A800
TEXT_START = 0x0800A930
TEXT_END = 0x080231D0
RODATA_START = 0x080231D0
RODATA_END = 0x08030370
SRAM_BASE = 0x20000000
SRAM_DATA_END = 0x200010A8
SRAM_END = 0x200093D8

# GD32F303 / STM32F103 peripheral base blocks (sorted longest/most specific first)
PERIPHERAL_BLOCKS = [
    (0x40000000, 0x400, "TIM2"),
    (0x40000400, 0x400, "TIM3"),
    (0x40000800, 0x400, "TIM4"),
    (0x40000C00, 0x400, "TIM5"),
    (0x40001000, 0x400, "TIM6"),
    (0x40001400, 0x400, "TIM7"),
    (0x40001800, 0x400, "TIM12"),
    (0x40001C00, 0x400, "TIM13"),
    (0x40002000, 0x400, "TIM14"),
    (0x40002800, 0x400, "RTC"),
    (0x40002C00, 0x400, "WWDG"),
    (0x40003000, 0x400, "IWDG"),
    (0x40003800, 0x400, "SPI2"),
    (0x40003C00, 0x400, "SPI3"),
    (0x40004400, 0x400, "USART2"),
    (0x40004800, 0x400, "USART3"),
    (0x40004C00, 0x400, "UART4"),
    (0x40005000, 0x400, "UART5"),
    (0x40005400, 0x400, "I2C1"),
    (0x40005800, 0x400, "I2C2"),
    (0x40006400, 0x400, "CAN1"),
    (0x40006800, 0x400, "CAN2"),
    (0x40006C00, 0x400, "BKP"),
    (0x40007000, 0x400, "PWR"),
    (0x40007400, 0x400, "DAC"),
    (0x40010000, 0x400, "AFIO"),
    (0x40010400, 0x400, "EXTI"),
    (0x40010800, 0x400, "GPIOA"),
    (0x40010C00, 0x400, "GPIOB"),
    (0x40011000, 0x400, "GPIOC"),
    (0x40011400, 0x400, "GPIOD"),
    (0x40011800, 0x400, "GPIOE"),
    (0x40012400, 0x400, "ADC1"),
    (0x40012800, 0x400, "ADC2"),
    (0x40012C00, 0x400, "TIM1"),
    (0x40013000, 0x400, "SPI1"),
    (0x40013400, 0x400, "TIM8"),
    (0x40013800, 0x400, "USART1"),
    (0x40013C00, 0x400, "ADC3"),
    (0x40014C00, 0x400, "TIM9"),
    (0x40015000, 0x400, "TIM10"),
    (0x40015400, 0x400, "TIM11"),
    (0x40020000, 0x400, "DMA1"),
    (0x40020400, 0x400, "DMA2"),
    (0x40021000, 0x400, "RCC"),
    (0x40022000, 0x400, "FLASH"),
    (0x40023000, 0x400, "CRC"),
    (0xE000E010, 0x10, "SysTick"),
    (0xE000E100, 0x300, "NVIC"),
    (0xE000ED00, 0x100, "SCB"),
    (0xE000EF00, 0x100, "FPU_SCB"),
]

PERIPH_REGS = {
    "RCC": {0x00: "CR", 0x04: "CFGR", 0x08: "CIR", 0x0C: "APB2RSTR", 0x10: "APB1RSTR", 0x14: "AHBENR", 0x18: "APB2ENR", 0x1C: "APB1ENR", 0x20: "BDCR", 0x24: "CSR"},
    "FLASH": {0x00: "ACR", 0x04: "KEYR", 0x08: "OPTKEYR", 0x0C: "SR", 0x10: "CR", 0x14: "AR", 0x1C: "OBR", 0x20: "WRPR"},
    "CRC": {0x00: "DR", 0x04: "IDR", 0x08: "CR"},
    "IWDG": {0x00: "KR", 0x04: "PR", 0x08: "RLR", 0x0C: "SR"},
    "GPIOA": {0x00: "CRL", 0x04: "CRH", 0x08: "IDR", 0x0C: "ODR", 0x10: "BSRR", 0x14: "BRR", 0x18: "LCKR"},
    "GPIOB": {0x00: "CRL", 0x04: "CRH", 0x08: "IDR", 0x0C: "ODR", 0x10: "BSRR", 0x14: "BRR", 0x18: "LCKR"},
    "GPIOC": {0x00: "CRL", 0x04: "CRH", 0x08: "IDR", 0x0C: "ODR", 0x10: "BSRR", 0x14: "BRR", 0x18: "LCKR"},
    "ADC1": {0x00: "SR", 0x04: "CR1", 0x08: "CR2", 0x0C: "SMPR1", 0x10: "SMPR2", 0x2C: "SQR1", 0x34: "SQR3", 0x38: "JSQR", 0x3C: "JDR1", 0x40: "JDR2", 0x44: "JDR3", 0x48: "JDR4", 0x4C: "DR"},
    "ADC2": {0x00: "SR", 0x04: "CR1", 0x08: "CR2", 0x3C: "JDR1", 0x4C: "DR"},
    "ADC3": {0x00: "SR", 0x04: "CR1", 0x08: "CR2", 0x3C: "JDR1", 0x4C: "DR"},
    "TIM1": {0x00: "CR1", 0x04: "CR2", 0x08: "SMCR", 0x0C: "DIER", 0x10: "SR", 0x14: "EGR", 0x18: "CCMR1", 0x1C: "CCMR2", 0x20: "CCER", 0x24: "CNT", 0x28: "PSC", 0x2C: "ARR", 0x30: "RCR", 0x34: "CCR1", 0x38: "CCR2", 0x3C: "CCR3", 0x40: "CCR4", 0x44: "BDTR"},
    "TIM8": {0x00: "CR1", 0x04: "CR2", 0x08: "SMCR", 0x0C: "DIER", 0x10: "SR", 0x14: "EGR", 0x18: "CCMR1", 0x1C: "CCMR2", 0x20: "CCER", 0x24: "CNT", 0x28: "PSC", 0x2C: "ARR", 0x30: "RCR", 0x34: "CCR1", 0x38: "CCR2", 0x3C: "CCR3", 0x40: "CCR4", 0x44: "BDTR"},
    "CAN1": {0x00: "MCR", 0x04: "MSR", 0x08: "TSR", 0x0C: "RF0R", 0x10: "RF1R", 0x14: "IER", 0x18: "ESR", 0x1C: "BTR", 0x180: "TI0R", 0x1B0: "RI0R", 0x200: "FMR", 0x204: "FM1R", 0x20C: "FS1R", 0x214: "FFA1R", 0x21C: "FA1R"},
    "USART1": {0x00: "SR", 0x04: "DR", 0x08: "BRR", 0x0C: "CR1", 0x10: "CR2", 0x14: "CR3"},
    "USART3": {0x00: "SR", 0x04: "DR", 0x08: "BRR", 0x0C: "CR1", 0x10: "CR2", 0x14: "CR3"},
    "SPI1": {0x00: "CR1", 0x04: "CR2", 0x08: "SR", 0x0C: "DR", 0x10: "CRCPR"},
    "SysTick": {0x00: "CTRL", 0x04: "LOAD", 0x08: "VAL", 0x0C: "CALIB"},
    "SCB": {0x00: "CPUID", 0x04: "ICSR", 0x08: "VTOR", 0x0C: "AIRCR", 0x10: "SCR", 0x14: "CCR", 0x24: "SHCSR", 0x88: "CPACR"},
}


def resolve_periph(addr: int) -> tuple[str, str] | None:
    for base, size, name in PERIPHERAL_BLOCKS:
        if base <= addr < base + size:
            off = addr - base
            reg = PERIPH_REGS.get(name, {}).get(off)
            if reg:
                return name, f"{name}->{reg}"
            return name, f"{name}+0x{off:X}"
    return None


def decode_bl_target(hw1: int, hw2: int, pc: int) -> int | None:
    if (hw1 & 0xF800) == 0xF000 and (hw2 & 0xD000) == 0xD000:
        s = (hw1 >> 10) & 1
        imm10 = hw1 & 0x3FF
        j1 = (hw2 >> 13) & 1
        j2 = (hw2 >> 11) & 1
        imm11 = hw2 & 0x7FF
        i1 = 1 - (j1 ^ s)
        i2 = 1 - (j2 ^ s)
        imm25 = (s << 24) | (i1 << 23) | (i2 << 22) | (imm10 << 12) | (imm11 << 1)
        if s:
            imm25 -= 1 << 25
        return pc + 4 + imm25
    return None


def decode_bw_target(hw1: int, hw2: int, pc: int) -> int | None:
    if (hw1 & 0xF800) == 0xF000 and (hw2 & 0xD000) == 0x9000:
        s = (hw1 >> 10) & 1
        imm10 = hw1 & 0x3FF
        j1 = (hw2 >> 13) & 1
        j2 = (hw2 >> 11) & 1
        imm11 = hw2 & 0x7FF
        i1 = 1 - (j1 ^ s)
        i2 = 1 - (j2 ^ s)
        imm25 = (s << 24) | (i1 << 23) | (i2 << 22) | (imm10 << 12) | (imm11 << 1)
        if s:
            imm25 -= 1 << 25
        return pc + 4 + imm25
    return None


def decode_movw_movt(hw1: int, hw2: int):
    if (hw1 & 0xFBF0) == 0xF240 and (hw2 & 0x8000) == 0:
        kind = "MOVW"
    elif (hw1 & 0xFBF0) == 0xF2C0 and (hw2 & 0x8000) == 0:
        kind = "MOVT"
    else:
        return None
    i = (hw1 >> 10) & 1
    imm4 = hw1 & 0xF
    imm3 = (hw2 >> 12) & 0x7
    rd = (hw2 >> 8) & 0xF
    imm8 = hw2 & 0xFF
    return (kind, rd, (imm4 << 12) | (i << 11) | (imm3 << 8) | imm8)


def is_thumb_prologue(payload: bytes, va: int) -> bool:
    off = va - FLASH_BASE
    if off < 0 or off + 4 > len(payload):
        return False
    hw1, hw2 = struct.unpack_from("<HH", payload, off)
    # 16-bit PUSH {.., lr}: 1011 010 1 xxxxxxxx -> (hw1 & 0xFF00) == 0xB500
    if (hw1 & 0xFF00) == 0xB500:
        return True
    # 32-bit PUSH.W / STMDB SP!, {.., lr}: hw1 == 0xE92D and bit 14 of hw2 (LR) set
    if hw1 == 0xE92D and (hw2 & 0x4000):
        return True
    return False


# Known exact symbols anchored by verified startup / vector / Keil runtime / disassembly inspection
KNOWN_FUNCTIONS = {
    0x0800A930: ("__main", "startup", "Keil C runtime entry: calls __scatterload then __rt_entry"),
    0x0800A938: ("__scatterload", "startup", "Keil scatter loader iterating Region$$Table"),
    0x0800A96C: ("__decompress1", "startup", "Keil LZ77/RLE decompressor for .data section"),
    0x0800A9C8: ("__scatterload_zeroinit", "startup", "Keil .bss zero-initializer"),
    0x0800A9E4: ("_sys_exit_stub", "startup", "Keil runtime stub"),
    0x0800A9E8: ("__rt_lib_init_stub", "startup", "Keil runtime library init stub"),
    0x0800A9EC: ("__rt_entry", "startup", "Keil runtime setup calling main() at 0x08022C4C"),
    0x0800AA0C: ("Reset_Handler", "startup", "ARM reset vector: calls SystemInit then __main"),
    0x0800AA14: ("HardFault_Handler", "startup", "Default infinite loop handler"),
    0x0800AA16: ("MemManage_Handler", "startup", "Default infinite loop handler"),
    0x0800AA18: ("BusFault_Handler", "startup", "Default infinite loop handler"),
    0x0800AA1A: ("UsageFault_Handler", "startup", "Default infinite loop handler"),
    0x0800AA1C: ("SVC_Handler", "startup", "Default infinite loop handler"),
    0x0800AA1E: ("DebugMon_Handler", "startup", "Default infinite loop handler"),
    0x0800AA20: ("PendSV_Handler", "startup", "Default infinite loop handler"),
    0x0800AA22: ("SysTick_Handler", "startup", "Default infinite loop handler (SysTick polled via COUNTFLAG)"),
    0x0800AA24: ("Default_IRQHandler", "startup", "Default infinite loop handler for unused IRQs"),
    0x0800AA28: ("__rt_stackheap_init", "startup", "Initializes stack/heap bounds from literal pool"),
    0x0800AA4C: ("memcpy", "stdlib", "ARMCC memcpy entry; copies src->dst for n bytes, returns dst [high]"),
    0x0800AA70: ("memcpy_dst_align_loop", "stdlib", "INTERIOR of memcpy; dst-aligned fast loop for n>=4 [high]"),
    0x0800AA94: ("memcpy_src_align_loop", "stdlib", "INTERIOR of memcpy; src-aligned word-copy loop [high]"),
    0x0800AAB8: ("memcpy_tail_bytes", "stdlib", "INTERIOR of memcpy; tail copy of remaining 1-3 bytes [high]"),
    0x0800AAD6: ("__aeabi_memclr", "stdlib", "ARMCC memclr(dst, n): TWO args, always zeroes; not C memset(dst, v, n) [high]"),
    0x0800AB1A: ("__aeabi_memclr4", "stdlib", "ARMCC memclr4(dst, n): TWO args, word-aligned dst; also a branch target of memclr [high]"),
    0x0800AD74: ("adc_regular_channel_config", "adc", "Configure ADC regular sequence channel & sample time"),
    0x0800ADD8: ("adc_injected_channel_config", "adc", "Configure ADC injected sequence channel & sample time"),
    0x0800AE44: ("adc_sw_start_conv_cmd", "adc", "Trigger software ADC conversion (ADC->CR2)"),
    0x080112AC: ("crc32_hw_calc", "flash_crc", "Feed data buffer into hardware CRC->DR (0x40023000) and return CRC32"),
    0x080112EA: ("crc_hw_init_reset", "flash_crc", "Enable AHB CRC clock and reset CRC->CR"),
    0x08011302: ("crc_hw_reset", "flash_crc", "Reset hardware CRC->CR = 1"),
    0x080121C8: ("flash_clear_flag", "flash_crc", "Clear FLASH->SR flags"),
    0x080121D4: ("flash_erase_page", "flash_crc", "Erase 1 flash page via FLASH->CR/AR"),
    0x08012214: ("flash_get_status", "flash_crc", "Read FLASH->SR busy/error status"),
    0x0801223E: ("flash_lock", "flash_crc", "Locks flash: sets FLASH->CR LOCK (bit 7) [high]"),
    0x08012264: ("flash_program_halfword_interior", "flash_crc", "INTERIOR of flash_program_halfword (0x08012250); not a callable entry [high]"),
    0x0801228E: ("flash_unlock_interior", "flash_crc", "INTERIOR of flash_unlock (0x0801228A); not a callable entry [high]"),
    0x080122A8: ("flash_wait_for_last_operation", "flash_crc", "Poll flash_get_status with timeout"),
    0x08013468: ("iwdg_enable", "system", "Enable Independent Watchdog (IWDG->KR = 0xCCCC)"),
    0x08013478: ("iwdg_feed", "system", "Reload Independent Watchdog (IWDG->KR = 0xAAAA)"),
    0x08013488: ("iwdg_set_prescaler", "system", "Write IWDG->PR"),
    0x08013494: ("iwdg_set_reload", "system", "Write IWDG->RLR"),
    0x080134A0: ("iwdg_write_access_cmd", "system", "Write IWDG->KR access key"),
    0x08018F6C: ("systick_check_countflag", "system", "Poll SysTick->CTRL bit 16 (COUNTFLAG) for 1ms/loop pacing"),
    0x0801A542: ("NMI_Handler", "startup", "NMI interrupt handler: checks RCC clock security / clears flags"),
    0x0801AA50: ("rcc_ahb_clock_cmd", "system", "Enable/disable AHB peripheral clocks (RCC->AHBENR)"),
    0x0801ABD4: ("main_state_machine_tick", "control", "Main 24-state controller dispatcher (tbh jump table at 0x0801AC0C)"),
    0x0801B3D0: ("SystemInit", "startup", "Configure Flash prefetch/wait states, RCC PLL/clocks, and VTOR"),
    0x0801B688: ("TIM1_CC_IRQHandler", "foc_motor", "Primary FOC motor control ISR triggered by TIM1 CC4"),
    0x0801B746: ("tim_clear_it_pending_bit", "foc_motor", "Clear TIMx->SR interrupt pending flag"),
    0x0801B9F4: ("tim_get_it_status", "foc_motor", "Check TIMx->SR & TIMx->DIER interrupt status"),
    0x0801F1BC: ("system_app_init", "control", "Top-level hardware, peripherals, and parameter initialization called by main()"),
    0x08022C4C: ("main", "control", "Firmware entry point: calls system_app_init then runs SysTick-paced main_state_machine_tick loop"),
    0x08022C70: ("__aeabi_ddiv", "stdlib", "ARM EABI software double-precision floating-point division"),
    0x08023128: ("__aeabi_dadd_core", "stdlib", "ARM EABI software double-precision add/sub core"),
}


def main() -> None:
    os.makedirs(ANALYSIS_DIR, exist_ok=True)
    with open(os.path.join(EXTRACTED_DIR, "payload.bin"), "rb") as f:
        payload = f.read()
    with open(os.path.join(EXTRACTED_DIR, "sram_data_init.bin"), "rb") as f:
        sram_data = f.read()

    md = Cs(CS_ARCH_ARM, CS_MODE_THUMB | CS_MODE_MCLASS)
    md.detail = True

    # 1. Seed function entry points
    seeds: set[int] = set(KNOWN_FUNCTIONS.keys())

    # Vector table
    vt = struct.unpack_from("<76I", payload, 0)
    for v in vt[1:]:
        if FLASH_BASE <= v < TEXT_END and (v & 1):
            seeds.add(v & ~1)

    # All BL / BLX targets across .text
    for off in range(TEXT_START - FLASH_BASE, TEXT_END - FLASH_BASE - 4, 2):
        hw1, hw2 = struct.unpack_from("<HH", payload, off)
        pc = FLASH_BASE + off
        t = decode_bl_target(hw1, hw2, pc)
        if t and TEXT_START <= t < TEXT_END:
            seeds.add(t & ~1)

    # Code pointers in .rodata and decompressed .data
    for buf in (payload[RODATA_START - FLASH_BASE :], sram_data):
        for off in range(0, len(buf) - 3, 4):
            w = struct.unpack_from("<I", buf, off)[0]
            if (w & 1) and TEXT_START <= (w & ~1) < TEXT_END:
                if is_thumb_prologue(payload, w & ~1):
                    seeds.add(w & ~1)

    # Discover tail-call targets (B.W where target looks like a prologue or is outside sequential block)
    # First sweep: also add clear Thumb PUSH {..., lr} prologues aligned to 2 bytes that aren't inside inline pools
    # Let's first identify literal pool slots referenced by PC-relative LDR instructions across .text!
    lit_pool_addrs: set[int] = set()
    tbh_ranges: list[tuple[int, int]] = []

    for insn in md.disasm(payload[TEXT_START - FLASH_BASE : TEXT_END - FLASH_BASE], TEXT_START):
        # Track PC-relative LDR
        if insn.mnemonic.startswith("ldr") and len(insn.operands) >= 2:
            op1 = insn.operands[1]
            if op1.type == ARM_OP_MEM and op1.mem.base == ARM_REG_PC:
                pc_aligned = (insn.address + 4) & ~3
                target = pc_aligned + op1.mem.disp
                if TEXT_START <= target < TEXT_END:
                    lit_pool_addrs.add(target)
                    lit_pool_addrs.add(target + 2)
        if insn.mnemonic in ("tbh", "tbb"):
            tbh_ranges.append((insn.address, insn.address + insn.size))

    # Add tail-call B.W targets that land on prologues or known non-branch targets
    for off in range(TEXT_START - FLASH_BASE, TEXT_END - FLASH_BASE - 4, 2):
        pc = FLASH_BASE + off
        if pc in lit_pool_addrs:
            continue
        hw1, hw2 = struct.unpack_from("<HH", payload, off)
        t = decode_bw_target(hw1, hw2, pc)
        if t and TEXT_START <= t < TEXT_END and t not in lit_pool_addrs:
            if is_thumb_prologue(payload, t):
                seeds.add(t)

    # Prologue scan in .text (only when preceded by bx lr / pop / b / padding / literal pool)
    for off in range(0x0800AA40 - FLASH_BASE, TEXT_END - FLASH_BASE - 4, 2):
        va = FLASH_BASE + off
        if va in lit_pool_addrs or va in seeds:
            continue
        if is_thumb_prologue(payload, va):
            prev_hw = struct.unpack_from("<H", payload, off - 2)[0]
            # Check if previous halfword looks like end of function or NOP/pool/branch
            if (
                prev_hw in (0x4770, 0x0000, 0xBF00)
                or (prev_hw & 0xFF00) == 0xBD00
                or (prev_hw & 0xF800) == 0xE000
                or (va - 2) in lit_pool_addrs
                or (off >= 4 and struct.unpack_from("<HH", payload, off - 4)[0] == 0xE8BD)
            ):
                seeds.add(va)

    # Sort function starts, remove bogus ones inside literal pools or known switch tables
    # Specifically filter out anything inside main_state_machine_tick tbh table 0x0801AC10..0x0801AC40
    # and __aeabi_ddiv reciprocal table 0x08022E98..0x08022F98
    skip_ranges = [(0x0801AC10, 0x0801AC40), (0x08022E98, 0x08022F98)]
    func_starts = sorted(
        a for a in seeds
        if TEXT_START <= a < TEXT_END
        and a not in lit_pool_addrs
        and not any(lo <= a < hi for lo, hi in skip_ranges)
    )

    # Special adjustment: SystemInit literal pool / end, vector handlers are 2-byte stubs
    func_bounds: list[tuple[int, int]] = []
    for idx, start in enumerate(func_starts):
        end = func_starts[idx + 1] if idx + 1 < len(func_starts) else TEXT_END
        func_bounds.append((start, end))

    # 2. Disassemble each function and analyze constants, calls, peripherals, globals, rodata
    # Note: for accurate MOVW+MOVT and literal pool tracking, we disassemble each function
    # skipping known literal-pool / switch-table ranges inside it.
    functions_info: dict[int, dict] = {}
    callgraph_out: dict[int, set[int]] = collections.defaultdict(set)
    callgraph_in: dict[int, set[int]] = collections.defaultdict(set)
    globals_refs: dict[int, set[int]] = collections.defaultdict(set)
    rodata_refs: dict[int, set[int]] = collections.defaultdict(set)

    # First detect switch tables (TBB/TBH) inside each function by disassembling linearly and stopping at TBB/TBH
    func_switch_ranges: dict[int, list[tuple[int, int]]] = collections.defaultdict(list)
    for start, end in func_bounds:
        chunk = payload[start - FLASH_BASE : end - FLASH_BASE]
        # Track literal pool targets inside this function
        local_lits: set[int] = set()
        insns = list(md.disasm(chunk, start))
        i = 0
        while i < len(insns):
            ins = insns[i]
            if ins.address in local_lits:
                i += 1
                continue
            if ins.mnemonic.startswith("ldr") and len(ins.operands) >= 2:
                op1 = ins.operands[1]
                if op1.type == ARM_OP_MEM and op1.mem.base == ARM_REG_PC:
                    t = ((ins.address + 4) & ~3) + op1.mem.disp
                    if start <= t < end:
                        local_lits.add(t)
                        local_lits.add(t + 2)
            if ins.mnemonic in ("tbb", "tbh"):
                # Estimate table size from preceding CMP instruction if present
                tbl_start = ins.address + ins.size
                max_idx = 0
                for back in range(max(0, i - 6), i):
                    if insns[back].mnemonic == "cmp" and len(insns[back].operands) == 2:
                        if insns[back].operands[1].type == ARM_OP_IMM:
                            max_idx = insns[back].operands[1].imm
                if max_idx > 0:
                    entry_sz = 1 if ins.mnemonic == "tbb" else 2
                    tbl_end = tbl_start + (max_idx + 1) * entry_sz
                    if tbl_end % 2:
                        tbl_end += 1
                    func_switch_ranges[start].append((tbl_start, min(tbl_end, end)))
            i += 1

    # Full per-function analysis pass
    for start, end in func_bounds:
        sw_ranges = list(func_switch_ranges.get(start, []))
        if start == 0x08022C70:
            sw_ranges.append((0x08022E98, 0x08022F98))

        # Build mask of non-instruction bytes inside [start, end)
        data_addrs: set[int] = set()
        for lo, hi in sw_ranges:
            for a in range(lo, hi, 2):
                data_addrs.add(a)

        # Iteratively collect PC-relative LDR pool addresses within [start, end)
        chunk = payload[start - FLASH_BASE : end - FLASH_BASE]
        # Disassemble linearly skipping data_addrs (re-scan in contiguous code runs)
        code_runs: list[tuple[int, int]] = []
        pos = start
        while pos < end:
            if pos in data_addrs or pos in lit_pool_addrs:
                pos += 2
                continue
            run_start = pos
            while pos < end and pos not in data_addrs and pos not in lit_pool_addrs:
                pos += 2
            code_runs.append((run_start, pos))

        periphs: set[str] = set()
        periph_regs: set[str] = set()
        sram_addrs: set[int] = set()
        ro_addrs: set[int] = set()
        callees: set[int] = set()
        movw_state: dict[int, tuple[int, int]] = {}
        const_vals: list[int] = []
        insn_count = 0

        for r_start, r_end in code_runs:
            sub_chunk = payload[r_start - FLASH_BASE : r_end - FLASH_BASE]
            for insn in md.disasm(sub_chunk, r_start):
                insn_count += 1
                # Direct branch / call
                if insn.mnemonic.startswith("bl") and len(insn.operands) == 1 and insn.operands[0].type == ARM_OP_IMM:
                    tgt = insn.operands[0].imm & ~1
                    if TEXT_START <= tgt < TEXT_END:
                        callees.add(tgt)
                elif insn.mnemonic in ("b", "b.w") and len(insn.operands) == 1 and insn.operands[0].type == ARM_OP_IMM:
                    tgt = insn.operands[0].imm & ~1
                    if not (start <= tgt < end) and TEXT_START <= tgt < TEXT_END:
                        callees.add(tgt)

                # PC-relative LDR literal
                if insn.mnemonic.startswith("ldr") and len(insn.operands) >= 2:
                    op1 = insn.operands[1]
                    if op1.type == ARM_OP_MEM and op1.mem.base == ARM_REG_PC:
                        pool_va = ((insn.address + 4) & ~3) + op1.mem.disp
                        pool_off = pool_va - FLASH_BASE
                        if 0 <= pool_off <= len(payload) - 4:
                            val = struct.unpack_from("<I", payload, pool_off)[0]
                            const_vals.append(val)

                # MOVW + MOVT tracking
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
                                const_vals.append(val)
                            del movw_state[rd]

        for val in const_vals:
            rp = resolve_periph(val)
            if rp:
                periphs.add(rp[0])
                periph_regs.add(rp[1])
            elif SRAM_BASE <= val < SRAM_END:
                sram_addrs.add(val)
                globals_refs[val].add(start)
            elif RODATA_START <= val < RODATA_END:
                ro_addrs.add(val)
                rodata_refs[val].add(start)

        for c in callees:
            callgraph_out[start].add(c)
            callgraph_in[c].add(start)

        functions_info[start] = {
            "addr": start,
            "end": end,
            "size": end - start,
            "insn_count": insn_count,
            "peripherals": sorted(periphs),
            "periph_regs": sorted(periph_regs),
            "sram_refs": sorted(sram_addrs),
            "rodata_refs": sorted(ro_addrs),
            "callees": sorted(callees),
            "switch_tables": [[lo, hi] for lo, hi in sw_ranges],
        }

    # 3. Subsystem classification & automatic labeling
    def classify_function(va: int, info: dict) -> tuple[str, str, str, bool]:
        if va in KNOWN_FUNCTIONS:
            name, subsys, comment = KNOWN_FUNCTIONS[va]
            return name, subsys, comment, False

        ps = set(info["peripherals"])
        callees = set(info["callees"])
        callers = callgraph_in.get(va, set())

        # Direct helper / subsystem matching
        if ps & {"FLASH", "CRC"}:
            return f"flash_crc_sub_{va:08x}", "flash_crc", "Accesses Flash/FMC or CRC peripheral", True
        if ps & {"CAN1", "CAN2"}:
            return f"can_sub_{va:08x}", "can", "Accesses CAN1 controller registers", True
        if ps & {"USART1", "USART2", "USART3", "UART4", "UART5"}:
            u = sorted(ps & {"USART1", "USART2", "USART3", "UART4", "UART5"})[0].lower()
            return f"{u}_sub_{va:08x}", "usart_spi", f"Accesses {u.upper()} registers", True
        if ps & {"SPI1", "SPI2", "SPI3"}:
            return f"spi_sub_{va:08x}", "usart_spi", "Accesses SPI registers", True
        if ps & {"TIM1", "TIM8", "ADC1", "ADC2", "ADC3"}:
            return f"foc_sub_{va:08x}", "foc_motor", f"Accesses motor/PWM/ADC ({', '.join(sorted(ps))})", True
        if ps & {"RCC", "DMA1", "DMA2", "GPIOA", "GPIOB", "GPIOC", "GPIOD", "AFIO", "EXTI", "IWDG", "SCB", "NVIC", "SysTick", "TIM3", "TIM4", "TIM5", "TIM6", "TIM7", "TIM9", "TIM10", "TIM11"}:
            return f"hal_sub_{va:08x}", "system", f"Accesses system/HAL peripherals ({', '.join(sorted(ps))})", True

        # Propagate from callers/callees
        if 0x0801B688 in callers:
            return f"foc_isr_task_{va:08x}", "foc_motor", "Called directly from TIM1_CC_IRQHandler (FOC loop)", True
        if 0x080112AC in callees or 0x080121D4 in callees or 0x08012214 in callees:
            return f"flash_param_sub_{va:08x}", "flash_crc", "Calls Flash or CRC32 helpers", True
        if 0x0800AAD6 in callees or 0x0800AB1A in callees or 0x0800AD74 in callees or 0x0800ADD8 in callees:
            return f"adc_sub_{va:08x}", "foc_motor", "Calls ADC HAL helpers", True
        if va >= 0x08022C70:
            return f"__aeabi_helper_{va:08x}", "stdlib", "ARM EABI / C runtime helper", True
        if info["rodata_refs"]:
            return f"lut_sub_{va:08x}", "control", "References Flash .rodata lookup tables", True
        return f"sub_{va:08x}", "control", "", True

    symbols_functions = {}
    subsys_counts = collections.Counter()
    for va in sorted(functions_info):
        info = functions_info[va]
        name, subsys, comment, auto_named = classify_function(va, info)
        info["name"] = name
        info["subsystem"] = subsys
        info["comment"] = comment
        info["callers"] = sorted(callgraph_in.get(va, set()))
        subsys_counts[subsys] += 1
        symbols_functions[f"0x{va:08X}"] = {
            "name": name,
            "size": info["size"],
            "subsystem": subsys,
            "comment": comment,
            "auto_named": auto_named,
        }

    # 4. Identify SRAM globals and .rodata tables
    symbols_globals = {
        "0x20000E0A": {"name": "g_hw_model_str", "size": 32, "section": ".data", "comment": "'CR X10N.510.FC 4.0'"},
        "0x20000E4C": {"name": "g_fw_version_str", "size": 32, "section": ".data", "comment": "'M510RSC4814F804002.4'"},
        "0x20000E8E": {"name": "g_motor_short_str", "size": 16, "section": ".data", "comment": "'M510RS'"},
        "0x20000ED0": {"name": "g_customer_code_str", "size": 16, "section": ".data", "comment": "'CHN001'"},
        "0x20000F12": {"name": "g_manufacturer_str", "size": 16, "section": ".data", "comment": "'BAFANG'"},
        "0x20000F54": {"name": "g_sample_id_str", "size": 32, "section": ".data", "comment": "'Sample_71321f8c'"},
        "0x20000F96": {"name": "g_brand_ebike_str", "size": 32, "section": ".data", "comment": "'BAFANG eBIKE'"},
        "0x20000FD8": {"name": "g_rsvd_str", "size": 16, "section": ".data", "comment": "'Rsvd'"},
        "0x20001018": {"name": "g_bootloader_str", "size": 32, "section": ".data", "comment": "'BOOTLOADER_V3'"},
        "0x2000108C": {"name": "g_rodata_ptr_table", "size": 24, "section": ".data", "comment": "6 Flash LUT pointers (0x0803035C, 0x080232A4, 0x08026216, 0x08028998, 0x0802B22E, 0x0802DBD8)"},
        "0x20003B5A": {"name": "g_main_state_ctx", "size": 32, "section": ".bss", "comment": "Main state machine context (+0x08 = state 0..23)"},
    }
    for addr in sorted(globals_refs):
        key = f"0x{addr:08X}"
        if key not in symbols_globals:
            sec = ".data" if addr < SRAM_DATA_END else ".bss"
            refs = sorted(globals_refs[addr])
            symbols_globals[key] = {
                "name": f"g_{sec[1:]}_{addr:08x}",
                "size": 4,
                "section": sec,
                "comment": f"Referenced by {len(refs)} function(s)",
            }

    # Analyze .rodata tables: combine pointers from .data (0x2000108C..0x200010A0) and code refs
    known_table_addrs = {
        0x080231E6: ("lut_battery_soc_mv", "Battery voltage/SOC curve (u16 pairs: pct, mV)"),
        0x080232A4: ("lut_motor_map_1", "Primary motor assist/torque map #1 (pointed to by g_rodata_ptr_table[1])"),
        0x08026216: ("lut_motor_map_2", "Primary motor assist/torque map #2 (pointed to by g_rodata_ptr_table[2])"),
        0x08028998: ("lut_motor_map_3", "Primary motor assist/torque map #3 (pointed to by g_rodata_ptr_table[3])"),
        0x0802B22E: ("lut_motor_map_4", "Primary motor assist/torque map #4 (pointed to by g_rodata_ptr_table[4])"),
        0x0802DBD8: ("lut_motor_map_5", "Primary motor assist/torque map #5 (pointed to by g_rodata_ptr_table[5])"),
        0x0803035C: ("lut_end_descriptor", "Descriptor/table at end of .rodata (pointed to by g_rodata_ptr_table[0])"),
    }
    all_table_addrs = sorted(set(known_table_addrs.keys()) | set(rodata_refs.keys()))
    symbols_tables = {}
    for idx, addr in enumerate(all_table_addrs):
        next_addr = all_table_addrs[idx + 1] if idx + 1 < len(all_table_addrs) else RODATA_END
        size = next_addr - addr
        if addr in known_table_addrs:
            tname, tcomment = known_table_addrs[addr]
        else:
            tname = f"rodata_{addr:08x}"
            refs = [functions_info[r]["name"] for r in sorted(rodata_refs.get(addr, set())) if r in functions_info]
            tcomment = f"Referenced by: {', '.join(refs[:5])}" if refs else "Unreferenced .rodata block"
        symbols_tables[f"0x{addr:08X}"] = {
            "name": tname,
            "size": size,
            "element_type": "u16" if size >= 32 and (size % 2 == 0) else "bytes",
            "comment": tcomment,
        }

    # Check if user already customized symbols.json; preserve non-auto names if present
    if os.path.exists(SYMBOLS_PATH):
        try:
            with open(SYMBOLS_PATH, "r", encoding="utf-8") as f:
                existing = json.load(f)
            for k, v in existing.get("functions", {}).items():
                if not v.get("auto_named", True) and k in symbols_functions:
                    symbols_functions[k].update(v)
            for k, v in existing.get("globals", {}).items():
                if not str(v.get("name", "")).startswith(("g_data_", "g_bss_")) and k in symbols_globals:
                    symbols_globals[k].update(v)
            for k, v in existing.get("tables", {}).items():
                if not str(v.get("name", "")).startswith("rodata_") and k in symbols_tables:
                    symbols_tables[k].update(v)
        except Exception:
            pass

    symbols_doc = {
        "meta": {
            "firmware_file": "M510RSC4814F804002.4_G522_250W.bin",
            "mcu": "GD32F303 (ARM Cortex-M4 Thumb-2, STM32F103-compatible peripheral map)",
            "flash_base": f"0x{FLASH_BASE:08X}",
            "text_end": f"0x{TEXT_END:08X}",
            "rodata_start": f"0x{RODATA_START:08X}",
            "rodata_end": f"0x{RODATA_END:08X}",
            "sram_base": f"0x{SRAM_BASE:08X}",
            "sram_data_size": 0x10A8,
            "sram_bss_size": 0x8330,
        },
        "functions": symbols_functions,
        "globals": symbols_globals,
        "tables": symbols_tables,
    }
    with open(SYMBOLS_PATH, "w", encoding="utf-8") as f:
        json.dump(symbols_doc, f, indent=2)

    callgraph_doc = {
        "functions": {f"0x{k:08X}": v for k, v in sorted(functions_info.items())},
        "subsystems": dict(subsys_counts),
    }
    with open(os.path.join(ANALYSIS_DIR, "callgraph.json"), "w", encoding="utf-8") as f:
        json.dump(callgraph_doc, f, indent=2)

    # 5. Write human-readable technical report
    periph_summary = collections.Counter()
    for info in functions_info.values():
        for p in info["peripherals"]:
            periph_summary[p] += 1

    crc_callers = sorted(callgraph_in.get(0x080112AC, set()))
    flash_callers = sorted(
        callgraph_in.get(0x080121D4, set())
        | callgraph_in.get(0x08012214, set())
        | callgraph_in.get(0x0801223E, set())
        | callgraph_in.get(0x08012264, set())
    )

    report = [
        "# Bafang M510RS (`M510RSC4814F804002.4_G522_250W.bin`) Firmware Analysis Report",
        "",
        "## 1. Binary & MCU Overview",
        "- **MCU Architecture**: GigaDevice **GD32F303** (ARM Cortex-M4, Thumb-2 little-endian, STM32F103-compatible peripheral map, soft-float EABI).",
        "- **Compiler / Runtime**: Keil MDK / ARMCC (`__main`, `__scatterload`, `__decompress1`, `__scatterload_zeroinit`, `Region$$Table`).",
        "- **Bootloader Offset**: Application starts at **`0x0800A800`** (preceded by `BOOTLOADER_V3` / Bafang BL38 in `0x08000000..0x0800A7FF`).",
        f"- **Discovered Functions**: **{len(functions_info)}** functions in `.text` (`0x{TEXT_START:08X}..0x{TEXT_END:08X}`)",
        "",
        "## 2. Memory Map",
        "| Region | Address Range | Size | Notes |",
        "|--------|--------------|------|-------|",
        "| File Header | `file 0x00000..0x0001F` | 32 B | `header[0x10:0x12]` BE = `0x497A` (`CRC16-XMODEM` of payload) |",
        "| Vector Table | `0x0800A800..0x0800A92F` | 304 B | 76 vectors; active IRQs: `Reset`, `NMI`, `IRQ27 (TIM1_CC)` |",
        "| `.text` (Code) | `0x0800A930..0x080231CF` | 100,512 B | Executable Thumb-2 + inline literal pools & `TBB`/`TBH` tables |",
        "| `.rodata` (LUTs) | `0x080231D0..0x0803036F` | 53,664 B | Motor maps, battery/voltage LUTs, calibration constants |",
        "| `Region$$Table` | `0x08030370..0x0803038F` | 32 B | Keil scatter init table (2 entries) |",
        "| `.data` (LZ77) | `0x08030390..0x080304F7` | 360 B | Decompresses to `0x20000000..0x200010A7` (4,264 B) |",
        "| `.bss` (ZeroInit) | `0x200010A8..0x200093D7` | 33,584 B | Zeroed at boot; initial `SP = 0x200093D8` |",
        "",
        "## 3. Subsystem Breakdown",
    ]
    for sub, cnt in sorted(subsys_counts.items(), key=lambda x: -x[1]):
        report.append(f"- **`{sub}`**: {cnt} functions")

    report += [
        "",
        "## 4. Confirmed Peripheral Usage (Functions Touching Each Peripheral)",
    ]
    for p, cnt in periph_summary.most_common():
        report.append(f"- **`{p}`**: {cnt} function(s)")

    report += [
        "",
        "## 5. Key Entry Points & Core Functions",
        "| Address | Symbol | Subsystem | Notes |",
        "|---------|--------|-----------|-------|",
    ]
    for va in sorted(KNOWN_FUNCTIONS):
        name, sub, cmt = KNOWN_FUNCTIONS[va]
        report.append(f"| `0x{va:08X}` | `{name}` | `{sub}` | {cmt} |")

    report += [
        "",
        "## 6. Flash & Hardware CRC32 Findings",
        f"- Hardware `CRC` (`0x40023000`) helper `crc32_hw_calc` (`0x080112AC`) is called by {len(crc_callers)} function(s): {', '.join(f'`0x{a:08X}`' for a in crc_callers)}.",
        f"- Flash HAL (`FLASH_ErasePage` / `FLASH_Program*`) is called by {len(flash_callers)} function(s): {', '.join(f'`0x{a:08X}`' for a in flash_callers)}.",
        "- **Conclusion**: The application uses hardware CRC32 and Flash page erase/program for runtime parameter/EEPROM storage and protocol checks, while image-level boot verification is performed by the factory bootloader (`0x08000000..0x0800A7FF`) before jumping to `0x0800A800`.",
        "",
        "## 7. Major `.rodata` Lookup Tables",
        "| Address | Name | Size | Notes |",
        "|---------|------|------|-------|",
    ]
    for k, v in symbols_tables.items():
        if not v["name"].startswith("rodata_") or v["size"] >= 64:
            report.append(f"| `{k}` | `{v['name']}` | {v['size']} B | {v['comment']} |")

    with open(os.path.join(ANALYSIS_DIR, "firmware_report.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(report) + "\n")

    print(f"Analyzed {len(functions_info)} functions across {len(subsys_counts)} subsystems.")
    print("Subsystems:", dict(subsys_counts))
    print(f"Globals tracked: {len(symbols_globals)}, .rodata blocks: {len(symbols_tables)}")
    print(f"Wrote {SYMBOLS_PATH}, analysis/callgraph.json, analysis/firmware_report.md")


if __name__ == "__main__":
    main()
