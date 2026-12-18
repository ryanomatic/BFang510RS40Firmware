#!/usr/bin/env python3
"""Repack extracted/modified Bafang M510RS firmware components into a CRC-valid .bin.

Supports:
  - Byte-for-byte roundtrip verification against original firmware
  - Recompressing modified extracted/sram_data_init.bin via Keil __decompress1 format
  - Applying raw hex/u16/u32/string patches from a JSON patch manifest
  - Automatically updating header[0x10:0x12] big-endian CRC16-XMODEM
"""

import argparse
from pathlib import Path
import hashlib
import json
import os
import struct
import sys

from unpack import (
    DEFAULT_BIN,
    EXTRACTED_DIR,
    FLASH_BASE,
    HEADER_SIZE,
    crc16_xmodem,
    decompress_keil_lz77,
)

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_OUT = os.path.join(ROOT_DIR, "build", "M510RS_custom.bin")

DATA_SRC_VA = 0x08030390
DATA_END_VA = 0x080304F8
DATA_ORIG_SLOT_SIZE = DATA_END_VA - DATA_SRC_VA  # 360 bytes
REGION_TABLE_VA = 0x08030370


def compress_keil_lz77(raw: bytes) -> bytes:
    """Compress raw .data bytes into Keil __decompress1 format.

    Each token encodes:
      - lit_count literals (lit_len = lit_count + 1; stored in tag[2:0] if 1..7 else 0 + ext byte)
      - followed by either:
          * zero-run of match_len bytes (tag bit 3 = 0; match_len in tag[7:4] if 1..15 else 0 + ext byte)
          * back-reference of copy_len = match_len + 2 bytes at dist 1..255 (tag bit 3 = 1; dist byte after literals)
    Note: if we reach the end with trailing literals and no match/zero-run, we emit a final
    tag with match_len=1? Wait: __decompress1 ALWAYS executes either zero-fill (if match_len >= 1)
    or back-ref (copy_len >= 3) after literals, EXCEPT if we want 0 zeros: wait! Look at 0x0800a9a8:
      subs r5, r5, #1; it pl; strbpl ip, [r1], #1; bpl loop
    If match_len == 0 (encoded via ext byte 0), subs r5, #1 -> -1 (N=1 -> not pl!), so 0 zero bytes are written!
    """
    out = bytearray()
    n = len(raw)
    i = 0

    def emit_token(lits: bytes, is_back: bool, match_val: int, dist: int = 0) -> None:
        # match_val is zero_len (0..255) when is_back=False, or (copy_len - 2) (1..255) when is_back=True
        lit_len = len(lits) + 1
        ext = bytearray()
        if 1 <= lit_len <= 7:
            tag_lit = lit_len
        else:
            tag_lit = 0
            ext.append(lit_len)

        if 1 <= match_val <= 15:
            tag_match = match_val
        else:
            tag_match = 0
            ext.append(match_val)

        tag = (tag_match << 4) | (0x08 if is_back else 0x00) | tag_lit
        out.append(tag)
        out.extend(ext)
        out.extend(lits)
        if is_back:
            out.append(dist)

    lit_buf = bytearray()
    while i < n:
        # Find best zero-run starting at i
        zlen = 0
        while i + zlen < n and raw[i + zlen] == 0 and zlen < 255:
            zlen += 1

        # Find best back-reference starting at i (min copy_len = 3, max = 257, dist 1..255)
        best_blen = 0
        best_dist = 0
        max_dist = min(255, i)
        for d in range(1, max_dist + 1):
            clen = 0
            max_c = min(257, n - i)
            while clen < max_c and raw[i + clen] == raw[i - d + clen]:
                clen += 1
            if clen > best_blen:
                best_blen = clen
                best_dist = d

        # Decide whether to emit a match at i
        # A 1-byte zero after existing literals is free in the upper nibble if zlen <= 15 and len(lit_buf) <= 6,
        # otherwise zero-runs >= 2 or back-refs >= 3 save bytes.
        use_zero = (zlen >= 2 and zlen >= best_blen - 1) or (zlen == 1 and len(lit_buf) >= 1 and best_blen < 3)
        use_back = best_blen >= 3 and not use_zero

        if use_zero or use_back:
            # Flush lit_buf in chunks of up to 254 bytes if needed
            while len(lit_buf) > 254:
                chunk = bytes(lit_buf[:254])
                del lit_buf[:254]
                emit_token(chunk, False, 0)
            if use_zero:
                emit_token(bytes(lit_buf), False, zlen)
                lit_buf.clear()
                i += zlen
            else:
                emit_token(bytes(lit_buf), True, best_blen - 2, best_dist)
                lit_buf.clear()
                i += best_blen
        else:
            lit_buf.append(raw[i])
            i += 1
            if len(lit_buf) == 254:
                emit_token(bytes(lit_buf), False, 0)
                lit_buf.clear()

    if lit_buf:
        emit_token(bytes(lit_buf), False, 0)

    return bytes(out)


def prepare_data(path: str) -> bytes:
    raw = Path(path).read_bytes()
    if len(raw) != 0x10A8:
        raise ValueError("Expected 4264 bytes of initialized SRAM for the fixed BSS layout")
    comp = compress_keil_lz77(raw)
    if decompress_keil_lz77(comp, len(raw))[0] != raw:
        raise RuntimeError("Keil LZ77 round-trip verification failed")
    return comp + bytes(-len(comp) % 4)


def apply_patch_manifest(payload: bytearray, patch_json_path: str) -> None:
    with open(patch_json_path, "r", encoding="utf-8") as f:
        patches = json.load(f)
    for item in patches.get("patches", []):
        va = int(item["addr"], 16) if isinstance(item["addr"], str) else int(item["addr"])
        off = va - FLASH_BASE
        if off < 0:
            raise ValueError(f"Patch address 0x{va:08X} below FLASH_BASE 0x{FLASH_BASE:08X}")
        if "hex" in item:
            b = bytes.fromhex(item["hex"].replace(" ", ""))
        elif "u32" in item:
            b = struct.pack("<I", int(item["u32"], 0) if isinstance(item["u32"], str) else int(item["u32"]))
        elif "u16" in item:
            b = struct.pack("<H", int(item["u16"], 0) if isinstance(item["u16"], str) else int(item["u16"]))
        elif "u8" in item:
            b = bytes([int(item["u8"], 0) if isinstance(item["u8"], str) else int(item["u8"])])
        else:
            raise ValueError(f"Unsupported patch entry: {item}")
        if off + len(b) > len(payload):
            payload.extend(b"\xFF" * (off + len(b) - len(payload)))
        payload[off : off + len(b)] = b
        print(f"  Applied patch @ 0x{va:08X} ({len(b)} bytes)")


def repack(
    header_path: str,
    payload_path: str,
    out_path: str,
    data_bin_path: str | None = None,
    patch_json_path: str | None = None,
    extra_code_blobs: list[tuple[int, bytes]] | None = None,
) -> bytes:
    with open(header_path, "rb") as f:
        header = bytearray(f.read())
    with open(payload_path, "rb") as f:
        payload = bytearray(f.read())

    if len(header) != HEADER_SIZE:
        raise ValueError(f"Expected {HEADER_SIZE}-byte header, got {len(header)}")

    # Optional: recompress modified sram_data_init.bin
    if data_bin_path:
        comp_padded = prepare_data(data_bin_path)
        slot_off = DATA_SRC_VA - FLASH_BASE
        rt_off = REGION_TABLE_VA - FLASH_BASE
        if len(comp_padded) <= DATA_ORIG_SLOT_SIZE:
            # Fits in original slot without moving anything
            payload[slot_off : slot_off + DATA_ORIG_SLOT_SIZE] = comp_padded + b"\x00" * (
                DATA_ORIG_SLOT_SIZE - len(comp_padded)
            )
            struct.pack_into("<I", payload, rt_off, DATA_SRC_VA)
            struct.pack_into("<I", payload, rt_off + 8, 0x10A8)
            print(
                f"  Recompressed .data into original slot: {len(comp_padded)}/{DATA_ORIG_SLOT_SIZE} bytes"
            )
        else:
            # Append new compressed .data at end of payload and point Region$$Table[0].src to it
            while len(payload) % 4 != 0:
                payload.append(0xFF)
            new_va = FLASH_BASE + len(payload)
            payload.extend(comp_padded)
            struct.pack_into("<I", payload, rt_off + 0, new_va)
            struct.pack_into("<I", payload, rt_off + 8, 0x10A8)
            print(
                f"  Recompressed .data ({len(comp_padded)}B > {DATA_ORIG_SLOT_SIZE}B) relocated to 0x{new_va:08X}"
            )

    if patch_json_path:
        apply_patch_manifest(payload, patch_json_path)

    used = []
    if data_bin_path:
        start = slot_off if len(comp_padded) <= DATA_ORIG_SLOT_SIZE else new_va - FLASH_BASE
        used.append((start, start + len(comp_padded)))
    if extra_code_blobs:
        for va, blob in extra_code_blobs:
            off = va - FLASH_BASE
            if off < 0:
                raise ValueError(f"Code blob VA 0x{va:08X} < FLASH_BASE")
            end = off + len(blob)
            if any(off < hi and end > lo for lo, hi in used):
                raise ValueError(f"Overlapping code or data at 0x{va:08X}")
            used.append((off, end))
            if off + len(blob) > len(payload):
                payload.extend(b"\xFF" * (off + len(blob) - len(payload)))
            payload[off : off + len(blob)] = blob

    # Recompute CRC16-XMODEM at header[0x10:0x12] big-endian
    crc = crc16_xmodem(bytes(payload))
    struct.pack_into(">H", header, 0x10, crc)

    final_bin = bytes(header) + bytes(payload)
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "wb") as f:
        f.write(final_bin)

    print(f"Packed {out_path} ({len(final_bin)} bytes, CRC16-XMODEM=0x{crc:04X})")
    return final_bin


def verify_roundtrip() -> None:
    with open(DEFAULT_BIN, "rb") as f:
        orig = f.read()
    orig_sha = hashlib.sha256(orig).hexdigest()

    tmp_out = os.path.join(ROOT_DIR, "build", "_verify_roundtrip.bin")
    repacked = repack(
        os.path.join(EXTRACTED_DIR, "header.bin"),
        os.path.join(EXTRACTED_DIR, "payload.bin"),
        tmp_out,
    )
    rep_sha = hashlib.sha256(repacked).hexdigest()
    os.remove(tmp_out)

    if orig_sha != rep_sha or orig != repacked:
        raise SystemExit(f"Round-trip MISMATCH! orig={orig_sha} repacked={rep_sha}")
    print(f"[PASS] Byte-for-byte round-trip match! SHA256={rep_sha}")

    # Also verify Keil LZ77 compress -> decompress roundtrip on sram_data_init.bin
    with open(os.path.join(EXTRACTED_DIR, "sram_data_init.bin"), "rb") as f:
        raw_data = f.read()
    comp = compress_keil_lz77(raw_data)
    dec, consumed = decompress_keil_lz77(comp, len(raw_data))
    if dec != raw_data:
        raise SystemExit("Keil LZ77 compression round-trip FAILED!")
    print(
        f"[PASS] Keil __decompress1 recompression round-trip exact ({len(raw_data)}B -> {len(comp)}B, orig slot {DATA_ORIG_SLOT_SIZE}B, consumed {consumed}B)"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description="Repack Bafang M510RS firmware binary.")
    parser.add_argument("--header", default=os.path.join(EXTRACTED_DIR, "header.bin"))
    parser.add_argument("--payload", default=os.path.join(EXTRACTED_DIR, "payload.bin"))
    parser.add_argument("--data-bin", default=None, help="Optional modified sram_data_init.bin to recompress")
    parser.add_argument("--patch-json", default=None, help="Optional JSON raw/table patches")
    parser.add_argument("-o", "--out", default=DEFAULT_OUT)
    parser.add_argument("--verify-roundtrip", action="store_true", help="Verify exact SHA256 round-trip and LZ77 codec")
    args = parser.parse_args()

    if args.verify_roundtrip:
        verify_roundtrip()
        return

    repack(args.header, args.payload, args.out, data_bin_path=args.data_bin, patch_json_path=args.patch_json)


if __name__ == "__main__":
    main()
