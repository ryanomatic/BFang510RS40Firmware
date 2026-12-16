#!/usr/bin/env python3
"""Unpack Bafang M510RS firmware binary into extracted components and decompressed .data."""

import hashlib
import json
import os
import re
import struct
import sys

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_BIN = os.path.join(ROOT_DIR, "M510RSC4814F804002.4_G522_250W.bin")
EXTRACTED_DIR = os.path.join(ROOT_DIR, "extracted")

FLASH_BASE = 0x0800A800
SRAM_BASE = 0x20000000
HEADER_SIZE = 0x20
REGION_TABLE_VA = 0x08030370
REGION_TABLE_COUNT = 2


def crc16_xmodem(data: bytes) -> int:
    crc = 0x0000
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ 0x1021) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc


def decompress_keil_lz77(src: bytes, expected_size: int) -> tuple[bytes, int]:
    """Exact Python implementation of Keil __decompress1 at 0x0800A96C."""
    out = bytearray()
    pos = 0
    while len(out) < expected_size:
        if pos >= len(src):
            raise ValueError(
                f"Unexpected end of compressed stream at src+{pos}, out={len(out)}/{expected_size}"
            )
        tag = src[pos]
        pos += 1

        lit_len = tag & 0x07
        if lit_len == 0:
            lit_len = src[pos]
            pos += 1

        match_len = tag >> 4
        if match_len == 0:
            match_len = src[pos]
            pos += 1

        lit_count = lit_len - 1
        if lit_count > 0:
            out.extend(src[pos : pos + lit_count])
            pos += lit_count

        if tag & 0x08:
            dist = src[pos]
            pos += 1
            copy_len = match_len + 2
            copy_pos = len(out) - dist
            if copy_pos < 0:
                raise ValueError(
                    f"Invalid back-reference dist={dist} at out={len(out)}, src_pos={pos}"
                )
            for _ in range(copy_len):
                out.append(out[copy_pos])
                copy_pos += 1
        else:
            out.extend(b"\x00" * match_len)

    return bytes(out), pos


def main() -> None:
    bin_path = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_BIN
    os.makedirs(EXTRACTED_DIR, exist_ok=True)

    with open(bin_path, "rb") as f:
        data = f.read()

    if len(data) <= HEADER_SIZE:
        raise SystemExit(f"Input binary too small: {len(data)} bytes")

    header = data[:HEADER_SIZE]
    payload = data[HEADER_SIZE:]

    with open(os.path.join(EXTRACTED_DIR, "header.bin"), "wb") as f:
        f.write(header)
    with open(os.path.join(EXTRACTED_DIR, "payload.bin"), "wb") as f:
        f.write(payload)

    stored_crc = struct.unpack_from(">H", header, 0x10)[0]
    computed_crc = crc16_xmodem(payload)

    header_words = struct.unpack("<8I", header)
    header_info = {
        "source_file": os.path.basename(bin_path),
        "total_size": len(data),
        "header_size": HEADER_SIZE,
        "payload_size": len(payload),
        "flash_base": f"0x{FLASH_BASE:08X}",
        "flash_end": f"0x{FLASH_BASE + len(payload):08X}",
        "sha256_original": hashlib.sha256(data).hexdigest(),
        "sha256_payload": hashlib.sha256(payload).hexdigest(),
        "crc16_xmodem_stored": f"0x{stored_crc:04X}",
        "crc16_xmodem_computed": f"0x{computed_crc:04X}",
        "crc_valid": stored_crc == computed_crc,
        "words_le": {f"0x{i*4:02X}": f"0x{w:08X}" for i, w in enumerate(header_words)},
        "fields": {
            "0x00_u32_le": f"0x{header_words[0]:08X}",
            "0x04_u32_le": f"0x{header_words[1]:08X}",
            "0x08_u32_le": f"0x{header_words[2]:08X}",
            "0x0C_u32_le": f"0x{header_words[3]:08X}",
            "0x10_crc16_be": f"0x{stored_crc:04X}",
            "0x12_u16_le": f"0x{struct.unpack_from('<H', header, 0x12)[0]:04X}",
            "0x14_u32_le": f"0x{header_words[5]:08X}",
            "0x18_u32_le": f"0x{header_words[6]:08X}",
            "0x1C_u32_le": f"0x{header_words[7]:08X}",
        },
    }
    with open(os.path.join(EXTRACTED_DIR, "header.json"), "w", encoding="utf-8") as f:
        json.dump(header_info, f, indent=2)

    # Parse Keil Region$$Table
    rt_off = REGION_TABLE_VA - FLASH_BASE
    regions = []
    for i in range(REGION_TABLE_COUNT):
        src_va, dst_va, size, handler_va = struct.unpack_from("<4I", payload, rt_off + i * 16)
        regions.append(
            {
                "index": i,
                "src_va": f"0x{src_va:08X}",
                "dst_va": f"0x{dst_va:08X}",
                "size": size,
                "size_hex": f"0x{size:X}",
                "handler_va": f"0x{handler_va:08X}",
                "kind": "decompress1" if handler_va == 0x0800A96C else (
                    "zeroinit" if handler_va == 0x0800A9C8 else "unknown"
                ),
            }
        )

    with open(os.path.join(EXTRACTED_DIR, "region_table.json"), "w", encoding="utf-8") as f:
        json.dump({"table_va": f"0x{REGION_TABLE_VA:08X}", "entries": regions}, f, indent=2)

    data_src_va = int(regions[0]["src_va"], 16)
    data_dst_va = int(regions[0]["dst_va"], 16)
    data_dst_size = regions[0]["size"]
    data_end_va = int(regions[1]["src_va"], 16)

    comp_off = data_src_va - FLASH_BASE
    comp_end_off = data_end_va - FLASH_BASE
    comp_bytes = payload[comp_off:comp_end_off]

    with open(os.path.join(EXTRACTED_DIR, "data_compressed.bin"), "wb") as f:
        f.write(comp_bytes)

    sram_data, consumed = decompress_keil_lz77(comp_bytes, data_dst_size)
    if len(sram_data) != data_dst_size:
        raise SystemExit(
            f"Decompressed size mismatch: got {len(sram_data)}, expected {data_dst_size}"
        )

    with open(os.path.join(EXTRACTED_DIR, "sram_data_init.bin"), "wb") as f:
        f.write(sram_data)

    # Generate sram_data_map.txt
    lines = [
        f"SRAM .data Init Map (0x{data_dst_va:08X} .. 0x{data_dst_va + len(sram_data):08X}, {len(sram_data)} / 0x{len(sram_data):X} bytes)",
        f"Compressed source: 0x{data_src_va:08X} .. 0x{data_end_va:08X} ({len(comp_bytes)} bytes, consumed {consumed}/{len(comp_bytes)} bytes)",
        "",
        "=== ASCII Strings (>= 4 chars) ===",
    ]
    for m in re.finditer(rb"[\x20-\x7e]{4,}", sram_data):
        off = m.start()
        s = m.group().decode("ascii")
        lines.append(f"  0x{data_dst_va + off:08X} (+0x{off:04X}): {s!r}")

    lines.append("")
    lines.append("=== Flash Pointers (0x0800A800 .. 0x08030500) ===")
    for off in range(0, len(sram_data) - 3, 4):
        w = struct.unpack_from("<I", sram_data, off)[0]
        if 0x0800A800 <= w <= 0x08030500:
            lines.append(f"  0x{data_dst_va + off:08X} (+0x{off:04X}): 0x{w:08X}")

    lines.append("")
    lines.append("=== SRAM Pointers (0x20000000 .. 0x2000C000) ===")
    for off in range(0, len(sram_data) - 3, 4):
        w = struct.unpack_from("<I", sram_data, off)[0]
        if 0x20000000 <= w <= 0x2000C000:
            lines.append(f"  0x{data_dst_va + off:08X} (+0x{off:04X}): 0x{w:08X}")

    lines.append("")
    lines.append("=== Non-Zero Byte Spans ===")
    i = 0
    while i < len(sram_data):
        if sram_data[i] != 0:
            j = i
            while j < len(sram_data) and (
                sram_data[j] != 0 or any(sram_data[j : min(j + 4, len(sram_data))])
            ):
                j += 1
            while j > i and sram_data[j - 1] == 0:
                j -= 1
            chunk = sram_data[i:j]
            asc = "".join(chr(b) if 32 <= b < 127 else "." for b in chunk)
            lines.append(
                f"  0x{data_dst_va + i:08X}..0x{data_dst_va + j:08X} (+0x{i:04X}, {j-i:3d}B): {chunk.hex()}  |{asc}|"
            )
            i = j
        else:
            i += 1

    with open(os.path.join(EXTRACTED_DIR, "sram_data_map.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")

    print(f"Unpacked {os.path.basename(bin_path)} -> {EXTRACTED_DIR}")
    print(f"  Payload: {len(payload)} bytes (0x{FLASH_BASE:08X}..0x{FLASH_BASE+len(payload):08X})")
    print(f"  CRC16-XMODEM: stored=0x{stored_crc:04X}, computed=0x{computed_crc:04X}, valid={stored_crc == computed_crc}")
    print(f"  Decompressed .data: {len(sram_data)} bytes (0x{len(sram_data):X}), consumed {consumed}/{len(comp_bytes)} compressed bytes")


if __name__ == "__main__":
    main()
