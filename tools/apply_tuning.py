#!/usr/bin/env python3
"""Parameterized firmware builder & verifier for Bafang M510RS pedal tuning.

Reads a tuning config (e.g. tuning/pedal_response.json), locates all matching
13-byte parameter descriptors across all 5 .rodata tables, generates verified
Thumb-2 instruction patches in torque_proc_tick_10ms (0x0800EB62), repacks the
firmware with a valid CRC16-XMODEM via tools/pack.py, and verifies every patched
byte and disassembled instruction in the output binary.
"""

from __future__ import annotations

import argparse
import tempfile
from pathlib import Path
import hashlib
import json
import os
import struct
import sys

from capstone import CS_ARCH_ARM, CS_MODE_THUMB, Cs

from pack import repack
from unpack import DEFAULT_BIN, EXTRACTED_DIR, FLASH_BASE, HEADER_SIZE, crc16_xmodem
from unpack import main as unpack_main

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_CONFIG = os.path.join(ROOT_DIR, "tuning", "pedal_response.json")
DEFAULT_OUT = os.path.join(ROOT_DIR, "build", "M510RS_tuned.bin")
DEFAULT_MANIFEST = os.path.join(ROOT_DIR, "build", "tuning_patches.json")

STOCK_SHA256 = "8c83d7e359c93ce729fa6ebfffc66a286c456b2a96d65c2d5fcd7993e5868a46"

DESCRIPTOR_TABLES = [
    ("profile0", 0x0802DBD8, 778),
    ("profile1", 0x08028998, 778),
    ("profile2", 0x08026216, 778),
    ("profile3", 0x0802B22E, 778),
    ("global",   0x080232A4, 934),
]

# Expected stock bytes in torque_proc_tick_10ms (0x0800EB62),
# torque_proc_load_params (0x0800EA94), and pas_assist_load_params (0x0800D640)
STOCK_BYTES = {
    0x0800EC0A: bytes.fromhex("40f2ee27"),      # movw r7, #0x2ee (750)
    0x0800EC8A: bytes.fromhex("8bb9"),          # cbnz r3, #0x800ecb0
    0x0800ECE8: bytes.fromhex("40f2ee20"),      # movw r0, #0x2ee (750)
    0x0800ECF0: bytes.fromhex("b1f5797f"),      # cmp.w r1, #0x3e4 (996)
    0x0800ECF6: bytes.fromhex("40f2e330"),      # movw r0, #0x3e3 (995)
    0x0800ED08: bytes.fromhex("01f1f500"),      # addeq.w r0, r1, #0xf5 (245)
    0x0800EB54: bytes.fromhex("41f62000"),      # movw r0, #0x1820 (iir_alpha=6176)
    0x0800D6A2: bytes.fromhex("3223"),          # movs r3, #0x32 (override scale=50)
    0x0800D688: bytes.fromhex("022998bf0221"),  # cmp r1, #2; it ls; movls r1, #2
    0x0800D706: bytes.fromhex("0a29"),          # cmp r1, #0xa (runtime ramp floor=10)
    0x0800D9B2: bytes.fromhex("4ff42f70"),      # mov.w r0, #0x2bc (startup_cad_eff_floor=700)
    0x0800ED24: bytes.fromhex("aeeb00000104"),  # sub.w r0, lr, r0; lsls r1, r0, #0x10
    0x0800D916: bytes.fromhex("2822"),          # moveq r2, #0x28 (zero_cadence_decay_k=40)
}


def enc_movw(rd: int, imm16: int) -> bytes:
    assert 0 <= rd <= 12 and 0 <= imm16 <= 0xFFFF
    imm4 = (imm16 >> 12) & 0xF
    i = (imm16 >> 11) & 0x1
    imm3 = (imm16 >> 8) & 0x7
    imm8 = imm16 & 0xFF
    hw1 = 0xF240 | (i << 10) | imm4
    hw2 = (imm3 << 12) | (rd << 8) | imm8
    return struct.pack("<HH", hw1, hw2)


def enc_thumb_mod_imm(val: int) -> int | None:
    if 0 <= val <= 0xFF:
        return val
    for rot in range(8, 32):
        unrot = ((val << rot) | (val >> (32 - rot))) & 0xFFFFFFFF
        if 0x80 <= unrot <= 0xFF:
            i = (rot >> 4) & 1
            imm3 = (rot >> 1) & 7
            a = rot & 1
            imm8 = (a << 7) | (unrot & 0x7F)
            return (i << 11) | (imm3 << 8) | imm8
    return None


def enc_cmp_w(rn: int, val: int) -> bytes:
    imm12 = enc_thumb_mod_imm(val)
    if imm12 is None:
        raise ValueError(f"0x{val:X} is not representable as a Thumb-2 modified immediate")
    i = (imm12 >> 11) & 1
    imm3 = (imm12 >> 8) & 7
    imm8 = imm12 & 0xFF
    hw1 = 0xF1B0 | (i << 10) | rn
    hw2 = (imm3 << 12) | 0x0F00 | imm8
    return struct.pack("<HH", hw1, hw2)


def enc_add_w_imm8(rd: int, rn: int, imm8: int) -> bytes:
    assert 0 <= imm8 <= 0xFF
    hw1 = 0xF100 | rn
    hw2 = (rd << 8) | imm8
    return struct.pack("<HH", hw1, hw2)


def nearest_valid_rezero_max(target_mv: int) -> list[int]:
    valid = []
    for mv in range(max(0, target_mv - 32), min(3200, target_mv + 33)):
        if enc_thumb_mod_imm(mv + 1) is not None:
            valid.append(mv)
    return sorted(valid, key=lambda v: abs(v - target_mv))[:6]


def scan_descriptors(payload: bytes) -> dict[int, list[dict]]:
    by_pid: dict[int, list[dict]] = {}
    for tbl_name, tbl_va, count in DESCRIPTOR_TABLES:
        base_off = tbl_va - FLASH_BASE
        for idx in range(count):
            rec_va = tbl_va + idx * 13
            rec_off = base_off + idx * 13
            pid, sram_ptr, mn, mx, dflt, flags = struct.unpack_from("<HIHHHB", payload, rec_off)
            if 0x20000000 <= sram_ptr <= 0x2000A000:
                by_pid.setdefault(pid, []).append(
                    {
                        "table": tbl_name,
                        "rec_va": rec_va,
                        "pid": pid,
                        "sram_ptr": sram_ptr,
                        "min": mn,
                        "max": mx,
                        "default": dflt,
                        "flags": flags,
                    }
                )
    return by_pid


def build_patches(cfg: dict, payload: bytes) -> tuple[list[dict], list[tuple]]:
    by_pid = scan_descriptors(payload)
    patches: list[dict] = []
    summary_rows: list[tuple] = []

    torq = cfg["torque_sensor"]
    pas = cfg["pas_start"]
    ramp = cfg["soft_start_ramp"]
    slew = cfg["motor_current_slew"]
    override_eeprom = bool(cfg.get("force_override_eeprom", True))

    zero_mv = int(torq["zero_mv"])
    run_thresh_mv = int(torq["running_threshold_mv"])
    startup_off_mv = int(torq["startup_deadzone_offset_mv"])
    rezero_en = bool(torq["dynamic_rezero_enabled"])
    rezero_max_mv = int(torq["dynamic_rezero_max_mv"])
    iir_alpha = int(torq.get("iir_alpha", 6176))
    gate_only_dz = bool(torq.get("gate_only_deadzone", False))
    min_start_edges = int(pas.get("min_start_edges", 2))
    ovr_scale = int(pas.get("start_torque_override_scale_mv", 50))
    cad_eff_floor = int(pas.get("startup_cad_eff_floor", 700))
    k_zero = int(pas.get("zero_cadence_decay_k", 40))

    if not (0 <= zero_mv <= run_thresh_mv <= 3200):
        raise ValueError(f"Expected 0 <= zero_mv ({zero_mv}) <= running_threshold_mv ({run_thresh_mv}) <= 3200")
    if not (0 <= startup_off_mv <= 255):
        raise ValueError(f"startup_deadzone_offset_mv must be 0..255 (got {startup_off_mv})")
    if gate_only_dz and (zero_mv + startup_off_mv < run_thresh_mv):
        raise ValueError(
            f"gate_only_deadzone requires zero_mv + startup_deadzone_offset_mv ({zero_mv + startup_off_mv}) "
            f">= running_threshold_mv ({run_thresh_mv})"
        )
    if not (1024 <= iir_alpha <= 16384):
        raise ValueError(f"torque_sensor.iir_alpha must be 1024..16384 (got {iir_alpha})")
    if min_start_edges not in (1, 2):
        raise ValueError(f"pas_start.min_start_edges must be 1 or 2 (got {min_start_edges})")
    if not (1 <= ovr_scale <= 255):
        raise ValueError(f"pas_start.start_torque_override_scale_mv must be 1..255 (got {ovr_scale})")
    if not (350 <= cad_eff_floor <= 1200):
        raise ValueError(f"pas_start.startup_cad_eff_floor must be 350..1200 (got {cad_eff_floor})")
    if not (2 <= k_zero <= 254 and k_zero % 2 == 0):
        raise ValueError(f"pas_start.zero_cadence_decay_k must be an even integer in 2..254 (got {k_zero})")
    if rezero_en:
        if rezero_max_mv < zero_mv or rezero_max_mv > 3200:
            raise ValueError(f"dynamic_rezero_max_mv ({rezero_max_mv}) must be in [{zero_mv}..3200]")
        if enc_thumb_mod_imm(rezero_max_mv + 1) is None:
            near = nearest_valid_rezero_max(rezero_max_mv)
            raise ValueError(
                f"dynamic_rezero_max_mv={rezero_max_mv} -> {rezero_max_mv+1} is not representable as a "
                f"Thumb-2 CMP.W immediate. Nearest valid values: {near}"
            )

    min_ramp = int(ramp["min_ramp_ticks_10ms"])
    max_ramp = int(ramp["max_ramp_ticks_10ms"])
    ramp_down = int(ramp["ramp_down_ticks_10ms"])
    sens_list = [int(x) for x in ramp["start_sensitivity_by_level"]]
    if len(sens_list) != 9:
        raise ValueError("start_sensitivity_by_level must have 9 entries (assist levels 1..9)")
    if min_ramp < 10:
        raise ValueError(f"min_ramp_ticks_10ms ({min_ramp}) < 10 would trip runtime validator fault @ 0x0800D706")
    if min_ramp > max_ramp:
        raise ValueError(f"min_ramp_ticks_10ms ({min_ramp}) > max_ramp_ticks_10ms ({max_ramp})")

    param_map: list[tuple[str, int, int]] = [
        ("torque_sensor.zero_mv", 0x0163, zero_mv),
        ("torque_sensor.running_threshold_mv", 0x0164, run_thresh_mv),
        ("pas_start.start_degree_deg", 0x0166, int(pas["start_degree_deg"])),
        ("pas_start.start_torque_override_param", 0x0083, int(pas["start_torque_override_param"])),
        ("soft_start_ramp.min_ramp_ticks_10ms", 0x0167, min_ramp),
        ("soft_start_ramp.max_ramp_ticks_10ms", 0x0168, max_ramp),
        ("soft_start_ramp.ramp_down_ticks_10ms", 0x0169, ramp_down),
        ("motor_current_slew.pas_ramp_up_raw", 0x013E, int(slew["pas_ramp_up_raw"])),
    ]
    for i, s_val in enumerate(sens_list):
        param_map.append((f"soft_start_ramp.start_sensitivity_lvl{i+1}", 0x0084 + i, s_val))

    current = cfg.get("rider_power_current_a")
    if current is not None:
        if type(current) is not int or not 1 <= current <= 18:
            raise ValueError("rider_power_current_a must be a whole number in 1..18")
        param_map.append(("rider_power_current_a", 0x00B5, current))

    thr = cfg.get("throttle")
    if thr is not None:
        assist_mode = int(thr.get("assist_mode", 0))
        if not (0 <= assist_mode <= 4):
            raise ValueError(f"throttle.assist_mode must be in 0..4 (got {assist_mode})")
        param_map.append(("throttle.assist_mode", 0x00BE, assist_mode))

        if assist_mode in (2, 3, 4) and max_ramp <= min_ramp:
            raise ValueError(
                f"throttle.assist_mode={assist_mode} requires max_ramp_ticks_10ms ({max_ramp}) > "
                f"min_ramp_ticks_10ms ({min_ramp}) for throttle_load_params @ 0x080192A6"
            )

        low_v = int(thr.get("low_fault_voltage_dv", 6))
        start_v = int(thr.get("start_voltage_dv", 12))
        full_v = int(thr.get("full_voltage_dv", 36))
        high_v = int(thr.get("high_fault_voltage_dv", 47))
        if assist_mode in (2, 3, 4) and not (low_v < start_v < full_v < high_v):
            raise ValueError(
                f"Throttle voltages must satisfy low ({low_v}) < start ({start_v}) < "
                f"full ({full_v}) < high ({high_v}) for throttle_load_params @ 0x08019260"
            )

        if "low_fault_voltage_dv" in thr:
            param_map.append(("throttle.low_fault_voltage_dv", 0x02B5, low_v))
        if "start_voltage_dv" in thr:
            param_map.append(("throttle.start_voltage_dv", 0x00CD, start_v))
        if "full_voltage_dv" in thr:
            param_map.append(("throttle.full_voltage_dv", 0x00CE, full_v))
        if "high_fault_voltage_dv" in thr:
            param_map.append(("throttle.high_fault_voltage_dv", 0x02B6, high_v))
        if "min_start_speed_raw" in thr:
            param_map.append(("throttle.min_start_speed_raw", 0x0059, int(thr["min_start_speed_raw"])))
        if "speed_limit_enabled" in thr:
            param_map.append(("throttle.speed_limit_enabled", 0x00CF, int(bool(thr["speed_limit_enabled"]))))
        if "max_speed_raw" in thr:
            param_map.append(("throttle.max_speed_raw", 0x005A, int(thr["max_speed_raw"])))
        if "voltage_mode_enabled" in thr:
            param_map.append(("throttle.voltage_mode_enabled", 0x0183, int(bool(thr["voltage_mode_enabled"]))))

        if "ramp_sensitivity_by_level" in thr:
            thr_sens = [int(x) for x in thr["ramp_sensitivity_by_level"]]
            if len(thr_sens) != 9:
                raise ValueError("throttle.ramp_sensitivity_by_level must have 9 entries (assist levels 1..9)")
            for i, val in enumerate(thr_sens):
                param_map.append((f"throttle.ramp_sensitivity_lvl{i+1}", 0x005B + i, val))

        if "current_pct_by_level" in thr:
            thr_cur = [int(x) for x in thr["current_pct_by_level"]]
            if len(thr_cur) != 9:
                raise ValueError("throttle.current_pct_by_level must have 9 entries (assist levels 1..9)")
            for i, val in enumerate(thr_cur):
                param_map.append((f"throttle.current_pct_lvl{i+1}", 0x0047 + i, val))

        if "speed_pct_by_level" in thr:
            thr_spd = [int(x) for x in thr["speed_pct_by_level"]]
            if len(thr_spd) != 9:
                raise ValueError("throttle.speed_pct_by_level must have 9 entries (assist levels 1..9)")
            for i, val in enumerate(thr_spd):
                param_map.append((f"throttle.speed_pct_lvl{i+1}", 0x0050 + i, val))

    for key_name, pid, new_val in param_map:
        recs = by_pid.get(pid, [])
        if len(recs) < 4:
            raise RuntimeError(f"Expected >= 4 descriptor records for param_id 0x{pid:04X}, found {len(recs)}")
        stock_vals = {r["default"] for r in recs}
        stock_flags = recs[0]["flags"]
        for r in recs:
            eff_min = 10 if (pid in (0x0167, 0x0168) and new_val < r["min"] and new_val >= 10) else r["min"]
            if not (eff_min <= new_val <= r["max"]):
                raise ValueError(
                    f"{key_name} (0x{pid:04X}) = {new_val} outside bounds [{eff_min}..{r['max']}]"
                )
            if pid in (0x0167, 0x0168) and new_val < r["min"]:
                patches.append(
                    {
                        "addr": f"0x{r['rec_va'] + 6:08X}",
                        "u16": 10,
                        "note": f"{key_name} ({r['table']} lower descriptor min: {r['min']} -> 10, runtime floor=10)",
                    }
                )
            if new_val != r["default"]:
                patches.append(
                    {
                        "addr": f"0x{r['rec_va'] + 10:08X}",
                        "u16": new_val,
                        "note": f"{key_name} ({r['table']} id=0x{pid:04X}: {r['default']} -> {new_val})",
                    }
                )
            if override_eeprom and (r["flags"] & 0x03) != 0:
                patches.append(
                    {
                        "addr": f"0x{r['rec_va'] + 12:08X}",
                        "u8": r["flags"] & ~0x03,
                        "note": f"{key_name} ({r['table']} clear EEPROM flags&3: 0x{r['flags']:02X} -> 0x{r['flags']&~0x03:02X})",
                    }
                )
        new_flags = (stock_flags & ~0x03) if override_eeprom else stock_flags
        summary_rows.append((key_name, pid, sorted(stock_vals)[0], new_val, stock_flags, new_flags, len(recs)))

    # Verify stock bytes at all Thumb-2 patch sites before emitting patches
    for va, exp in STOCK_BYTES.items():
        off = va - FLASH_BASE
        actual = payload[off : off + len(exp)]
        if actual != exp:
            raise RuntimeError(
                f"Stock mismatch @ 0x{va:08X}: expected {exp.hex()}, found {actual.hex()}"
            )

    # Code patch 1: startup deadzone offset at 0x0800ED08 (addeq.w r0, r1, #imm8)
    deadzone_bytes = enc_add_w_imm8(0, 1, startup_off_mv)
    if deadzone_bytes != STOCK_BYTES[0x0800ED08]:
        patches.append(
            {
                "addr": "0x0800ED08",
                "hex": deadzone_bytes.hex(),
                "note": f"torque_proc_tick_10ms startup deadzone offset: +245mV -> +{startup_off_mv}mV",
            }
        )

    # Code patch 2: dynamic re-zeroing in coasting (0x0800EC8A / 0x0800ECF0 / 0x0800ECF6)
    if not rezero_en:
        patches.append(
            {
                "addr": "0x0800EC8A",
                "hex": struct.pack("<H", 0xE011).hex(),  # b #0x800ecb0
                "note": "torque_proc_tick_10ms disable coasting dynamic re-zero (b #0x800ecb0)",
            }
        )
    else:
        cmp_bytes = enc_cmp_w(1, rezero_max_mv + 1)
        movw_max_bytes = enc_movw(0, rezero_max_mv)
        if cmp_bytes != STOCK_BYTES[0x0800ECF0]:
            patches.append(
                {
                    "addr": "0x0800ECF0",
                    "hex": cmp_bytes.hex(),
                    "note": f"torque_proc_tick_10ms dynamic re-zero upper bound cmp.w r1, #{rezero_max_mv+1}",
                }
            )
        if movw_max_bytes != STOCK_BYTES[0x0800ECF6]:
            patches.append(
                {
                    "addr": "0x0800ECF6",
                    "hex": movw_max_bytes.hex(),
                    "note": f"torque_proc_tick_10ms dynamic re-zero clamp movw r0, #{rezero_max_mv}",
                }
            )
        if zero_mv != 750:
            patches.append(
                {
                    "addr": "0x0800ECE8",
                    "hex": enc_movw(0, zero_mv).hex(),
                    "note": f"torque_proc_tick_10ms dynamic re-zero min floor movw r0, #{zero_mv}",
                }
            )
            patches.append(
                {
                    "addr": "0x0800EC0A",
                    "hex": enc_movw(7, zero_mv).hex(),
                    "note": f"torque_proc_tick_10ms fallback resting zero movw r7, #{zero_mv}",
                }
            )

    # Code patch 3 (v3): torque_proc_load_params IIR filter alpha @ 0x0800EB54
    if iir_alpha != 6176:
        patches.append(
            {
                "addr": "0x0800EB54",
                "hex": enc_movw(0, iir_alpha).hex(),
                "note": f"torque_proc_load_params IIR filter alpha: 6176 -> {iir_alpha} (shift=12)",
            }
        )

    # Code patch 4 (v3): pas_assist_load_params start_torque_override scale @ 0x0800D6A2
    if ovr_scale != 50:
        patches.append(
            {
                "addr": "0x0800D6A2",
                "hex": struct.pack("<H", 0x2300 | ovr_scale).hex(),
                "note": f"pas_assist_load_params override scale: 50 -> {ovr_scale} mV/unit",
            }
        )

    # Code patch 5 (v3): pas_assist_load_params min start edges clamp @ 0x0800D688
    if min_start_edges == 1:
        patches.append(
            {
                "addr": "0x0800D688",
                "hex": "012998bf0121",
                "note": "pas_assist_load_params min start edges clamp: 2 -> 1 (2.5 deg)",
            }
        )

    # Code patch 6 (v4 Fix A): pas_assist_tick_10ms startup_cad_eff_floor @ 0x0800D9B2
    if cad_eff_floor != 700:
        patches.append(
            {
                "addr": "0x0800D9B2",
                "hex": enc_movw(0, cad_eff_floor).hex(),
                "note": f"pas_assist_tick_10ms startup_cad_eff_floor (<=20 RPM): 700 -> {cad_eff_floor}",
            }
        )

    # Code patch 7 (4Beta Fix B): torque_proc_tick_10ms gate-only deadzone @ 0x0800ED24
    if gate_only_dz:
        patches.append(
            {
                "addr": "0x0800ED24",
                "hex": "e88bbeeb0000",
                "note": "torque_proc_tick_10ms gate-only deadzone: ldrh r0,[r5,#0x1e]; subs.w r0,lr,r0",
            }
        )

    # Code patch 8 (v4.1): pas_assist_tick_10ms zero_cadence_decay_k @ 0x0800D916
    if k_zero != 40:
        patches.append(
            {
                "addr": "0x0800D916",
                "hex": struct.pack("<H", 0x2200 | k_zero).hex(),
                "note": f"pas_assist_tick_10ms zero-cadence held_torque decay k: 40 -> {k_zero}",
            }
        )

    return patches, summary_rows


def verify_packed_binary(cfg: dict, bin_bytes: bytes, stock_len: int) -> None:
    if len(bin_bytes) != stock_len:
        raise RuntimeError(f"Unexpected output length {len(bin_bytes)} != stock {stock_len}")
    stored_crc = struct.unpack(">H", bin_bytes[0x10:0x12])[0]
    calc_crc = crc16_xmodem(bin_bytes[HEADER_SIZE:])
    if stored_crc != calc_crc:
        raise RuntimeError(f"CRC mismatch: stored=0x{stored_crc:04X}, calc=0x{calc_crc:04X}")

    payload = bin_bytes[HEADER_SIZE:]
    md = Cs(CS_ARCH_ARM, CS_MODE_THUMB)

    def dis1(va: int, sz: int) -> list[tuple[int, str, str]]:
        off = va - FLASH_BASE
        return [(i.address, i.mnemonic, i.op_str) for i in md.disasm(payload[off : off + sz], va)]

    def fmt_imm(v: int) -> str:
        return f"#{v}" if v < 10 else f"#0x{v:x}"

    # Verify 0x0800ED06..0x0800ED0B (it eq + addeq.w)
    insns = dis1(0x0800ED06, 6)
    expected_off = int(cfg["torque_sensor"]["startup_deadzone_offset_mv"])
    if len(insns) != 2 or insns[1][1] != "addeq.w" or insns[1][2] != f"r0, r1, {fmt_imm(expected_off)}":
        raise RuntimeError(f"Disassembly check failed at 0x0800ED06: {insns}")

    rezero_en = bool(cfg["torque_sensor"]["dynamic_rezero_enabled"])
    rezero_max = int(cfg["torque_sensor"]["dynamic_rezero_max_mv"])
    if not rezero_en:
        b_ins = dis1(0x0800EC8A, 2)
        if b_ins != [(0x0800EC8A, "b", "#0x800ecb0")]:
            raise RuntimeError(f"Disassembly check failed at 0x0800EC8A: {b_ins}")
    else:
        cmp_ins = dis1(0x0800ECF0, 4)
        mov_ins = dis1(0x0800ECF6, 4)
        if cmp_ins[0][1] != "cmp.w" or cmp_ins[0][2] != f"r1, {fmt_imm(rezero_max + 1)}":
            raise RuntimeError(f"Disassembly check failed at 0x0800ECF0: {cmp_ins}")
        if mov_ins[0][1] != "movw" or mov_ins[0][2] != f"r0, {fmt_imm(rezero_max)}":
            raise RuntimeError(f"Disassembly check failed at 0x0800ECF6: {mov_ins}")

    # Verify v3 patch sites (0x0800EB54, 0x0800D6A2, 0x0800D688) & packed descriptor bounds
    iir_alpha = int(cfg["torque_sensor"].get("iir_alpha", 6176))
    iir_ins = dis1(0x0800EB54, 4)
    if len(iir_ins) != 1 or iir_ins[0][1] != "movw" or iir_ins[0][2] != f"r0, {fmt_imm(iir_alpha)}":
        raise RuntimeError(f"Disassembly check failed at 0x0800EB54: {iir_ins}")

    ovr_scale = int(cfg["pas_start"].get("start_torque_override_scale_mv", 50))
    ovr_ins = dis1(0x0800D6A2, 2)
    if len(ovr_ins) != 1 or ovr_ins[0][1] != "movs" or ovr_ins[0][2] != f"r3, {fmt_imm(ovr_scale)}":
        raise RuntimeError(f"Disassembly check failed at 0x0800D6A2: {ovr_ins}")

    min_edges = int(cfg["pas_start"].get("min_start_edges", 2))
    edge_ins = dis1(0x0800D688, 6)
    if (
        len(edge_ins) != 3
        or edge_ins[0][1:] != ("cmp", f"r1, #{min_edges}")
        or edge_ins[1][1:] != ("it", "ls")
        or edge_ins[2][1:] != ("movls", f"r1, #{min_edges}")
    ):
        raise RuntimeError(f"Disassembly check failed at 0x0800D688: {edge_ins}")

    # Verify v4 (Fix A @ 0x0800D9B2) & 4Beta (Fix B @ 0x0800ED24)
    cad_eff_floor = int(cfg["pas_start"].get("startup_cad_eff_floor", 700))
    cad_ins = dis1(0x0800D9B2, 4)
    if cad_eff_floor == 700:
        if len(cad_ins) != 1 or cad_ins[0][1:] != ("mov.w", "r0, #0x2bc"):
            raise RuntimeError(f"Disassembly check failed at 0x0800D9B2: {cad_ins}")
    else:
        if len(cad_ins) != 1 or cad_ins[0][1:] != ("movw", f"r0, {fmt_imm(cad_eff_floor)}"):
            raise RuntimeError(f"Disassembly check failed at 0x0800D9B2: {cad_ins}")

    gate_only_dz = bool(cfg["torque_sensor"].get("gate_only_deadzone", False))
    sub_ins = dis1(0x0800ED24, 6)
    if gate_only_dz:
        if len(sub_ins) != 2 or sub_ins[0][1:] != ("ldrh", "r0, [r5, #0x1e]") or sub_ins[1][1:] != ("subs.w", "r0, lr, r0"):
            raise RuntimeError(f"Disassembly check failed at 0x0800ED24: {sub_ins}")
    else:
        if len(sub_ins) != 2 or sub_ins[0][1:] != ("sub.w", "r0, lr, r0") or sub_ins[1][1:] != ("lsls", "r1, r0, #0x10"):
            raise RuntimeError(f"Disassembly check failed at 0x0800ED24: {sub_ins}")

    # Verify v4.1 (zero_cadence_decay_k @ 0x0800D914..0x0800D917)
    k_zero = int(cfg["pas_start"].get("zero_cadence_decay_k", 40))
    kz_ins = dis1(0x0800D914, 4)
    if len(kz_ins) != 2 or kz_ins[0][1:] != ("it", "eq") or kz_ins[1][1:] != ("moveq", f"r2, {fmt_imm(k_zero)}"):
        raise RuntimeError(f"Disassembly check failed at 0x0800D914: {kz_ins}")

    packed_pids = scan_descriptors(payload)
    check_pids = [0x0163, 0x0164, 0x0166, 0x0083, 0x0167, 0x0168, 0x0169, 0x013E, *range(0x0084, 0x008D)]
    thr = cfg.get("throttle")
    if thr is not None:
        check_pids.append(0x00BE)
        if "low_fault_voltage_dv" in thr:
            check_pids.append(0x02B5)
        if "start_voltage_dv" in thr:
            check_pids.append(0x00CD)
        if "full_voltage_dv" in thr:
            check_pids.append(0x00CE)
        if "high_fault_voltage_dv" in thr:
            check_pids.append(0x02B6)
        if "min_start_speed_raw" in thr:
            check_pids.append(0x0059)
        if "speed_limit_enabled" in thr:
            check_pids.append(0x00CF)
        if "max_speed_raw" in thr:
            check_pids.append(0x005A)
        if "voltage_mode_enabled" in thr:
            check_pids.append(0x0183)
        if "ramp_sensitivity_by_level" in thr:
            check_pids.extend(range(0x005B, 0x0064))
        if "current_pct_by_level" in thr:
            check_pids.extend(range(0x0047, 0x0050))
        if "speed_pct_by_level" in thr:
            check_pids.extend(range(0x0050, 0x0059))

    for pid in check_pids:
        for r in packed_pids.get(pid, []):
            if not (r["min"] <= r["default"] <= r["max"]):
                raise RuntimeError(
                    f"Packed descriptor out of bounds for 0x{pid:04X} ({r['table']}): "
                    f"default={r['default']} not in [{r['min']}..{r['max']}]"
                )

    if thr is not None:
        assist_mode = int(thr.get("assist_mode", 0))
        if assist_mode in (2, 3, 4):
            for r in packed_pids.get(0x00BE, []):
                if r["default"] != assist_mode:
                    raise RuntimeError(
                        f"Packed pid=0x00BE ({r['table']}) expected {assist_mode}, got {r['default']}"
                    )
            min_r = {r["table"]: r["default"] for r in packed_pids.get(0x0167, [])}
            max_r = {r["table"]: r["default"] for r in packed_pids.get(0x0168, [])}
            for tbl_name, mx_v in max_r.items():
                mn_v = min_r[tbl_name]
                if mx_v <= mn_v:
                    raise RuntimeError(
                        f"Packed {tbl_name} max_ramp ({mx_v}) <= min_ramp ({mn_v}) violates throttle_load_params"
                    )
        expected_thr_scalars = []
        if "speed_limit_enabled" in thr:
            expected_thr_scalars.append((0x00CF, int(bool(thr["speed_limit_enabled"]))))
        if "voltage_mode_enabled" in thr:
            expected_thr_scalars.append((0x0183, int(bool(thr["voltage_mode_enabled"]))))
        if "full_voltage_dv" in thr:
            expected_thr_scalars.append((0x00CE, int(thr["full_voltage_dv"])))
        for exp_pid, exp_val in expected_thr_scalars:
            for r in packed_pids.get(exp_pid, []):
                if r["default"] != exp_val:
                    raise RuntimeError(
                        f"Packed pid=0x{exp_pid:04X} ({r['table']}) expected {exp_val}, got {r['default']}"
                    )

    # Verify golden stock binary untouched
    with open(DEFAULT_BIN, "rb") as f:
        stock = f.read()
        sha = hashlib.sha256(stock).hexdigest()
    if sha != STOCK_SHA256:
        raise RuntimeError(f"Golden binary SHA-256 changed! {sha}")

    # Reconstruct independently of the on-disk manifest, including EEPROM flags.
    expected = bytearray(stock)
    patches, _ = build_patches(cfg, stock[HEADER_SIZE:])
    for patch in patches:
        offset = HEADER_SIZE + int(patch["addr"], 16) - FLASH_BASE
        if "hex" in patch:
            data = bytes.fromhex(patch["hex"])
        elif "u16" in patch:
            data = struct.pack("<H", patch["u16"])
        else:
            data = bytes([patch["u8"]])
        expected[offset:offset + len(data)] = data
    struct.pack_into(">H", expected, 0x10, calc_crc)
    if expected != bin_bytes:
        mismatch = next(i for i, (a, b) in enumerate(zip(expected, bin_bytes)) if a != b)
        raise RuntimeError(f"Unexpected firmware byte at file offset {mismatch:#x}")



def main() -> None:
    parser = argparse.ArgumentParser(description="Apply parameterized pedal tuning to M510RS firmware.")
    parser.add_argument("--config", default=DEFAULT_CONFIG, help="Input tuning JSON config")
    parser.add_argument("--out", default=DEFAULT_OUT, help="Output tuned firmware .bin")
    parser.add_argument("--manifest", default=DEFAULT_MANIFEST, help="Output pack.py patch manifest JSON")
    args = parser.parse_args()

    header_path = os.path.join(EXTRACTED_DIR, "header.bin")
    payload_path = os.path.join(EXTRACTED_DIR, "payload.bin")
    if not (os.path.exists(header_path) and os.path.exists(payload_path)):
        print("Extracted artifacts missing; running unpack.main() first...")
        sys.argv = [sys.argv[0], DEFAULT_BIN]
        unpack_main()

    with open(args.config, "r", encoding="utf-8") as f:
        cfg = json.load(f)
    with open(payload_path, "rb") as f:
        payload = f.read()

    if hashlib.sha256(Path(header_path).read_bytes() + payload).hexdigest() != STOCK_SHA256:
        raise ValueError("Extracted firmware differs from expected stock image")
    paths = [Path(x).resolve() for x in (args.out, args.manifest, args.config, header_path, payload_path, DEFAULT_BIN)]
    if any(path in paths[i+1:] for i, path in enumerate(paths[:2])):
        raise ValueError("Output and manifest must be distinct from each other and inputs")
    stock_len = HEADER_SIZE + len(payload)
    patches, summary_rows = build_patches(cfg, payload)

    os.makedirs(os.path.dirname(os.path.abspath(args.manifest)), exist_ok=True)
    with open(args.manifest, "w", encoding="utf-8") as f:
        json.dump({"profile_name": cfg.get("profile_name"), "patches": patches}, f, indent=2)
        f.write("\n")

    print(f"Applying tuning '{cfg.get('profile_name')}' -> {len(patches)} patch entries:")
    print(f"  {'Parameter':40s} {'ID':6s} {'Stock':>6s} -> {'New':>6s}  {'Flags':>11s}  {'Tables'}")
    for key_name, pid, s_val, n_val, s_flg, n_flg, cnt in summary_rows:
        f_str = f"0x{s_flg:02X}->0x{n_flg:02X}" if s_flg != n_flg else f"0x{s_flg:02X}      "
        print(f"  {key_name:40s} 0x{pid:04X} {s_val:6d} -> {n_val:6d}  {f_str}  {cnt}")

    print("\nCode patches in torque/pas control functions:")
    for p in patches:
        if "hex" in p:
            print(f"  {p['addr']}: {p['hex']:10s} ({p['note']})")

    output = Path(args.out)
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as tmp:
        staged = Path(tmp) / output.name
        out_bytes = repack(header_path, payload_path, str(staged), patch_json_path=args.manifest)
        verify_packed_binary(cfg, out_bytes, stock_len)
        os.replace(staged, output)
    print(f"Published {output}")
    out_sha = hashlib.sha256(out_bytes).hexdigest()
    print(f"Verified disassembly, descriptor bounds, CRC16-XMODEM, and golden stock backup.")
    print(f"Output SHA-256: {out_sha}")


if __name__ == "__main__":
    main()
