"""Run with python -m unittest discover -s tools after unpacking stock."""
import hashlib
import json
import struct
import apply_tuning as tuning
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

from pack import FLASH_BASE, EXTRACTED_DIR, prepare_data, repack

ROOT = Path(__file__).resolve().parents[1]


class BuildTests(unittest.TestCase):
    def test_releases(self):
        for line in (ROOT / "firmware/SHA256SUMS").read_text().splitlines():
            digest, name = line.split()
            suffix = Path(name).stem.removeprefix("M510RS").replace(".", "_")
            if suffix == "_v4_1_alpha":
                suffix = ""
            with self.subTest(name=name), tempfile.TemporaryDirectory() as tmp:
                out = Path(tmp) / name
                subprocess.run([sys.executable, "tools/apply_tuning.py", "--config",
                                f"tuning/pedal_response{suffix}.json", "--out", out,
                                "--manifest", Path(tmp) / "patch.json"], cwd=ROOT,
                               stdout=subprocess.DEVNULL, check=True)
                self.assertEqual(out.read_bytes(), (ROOT / "firmware" / name).read_bytes())
                self.assertEqual(hashlib.sha256(out.read_bytes()).hexdigest(), digest)

    def test_valid_crc_wrong_throttle_limit(self):
        cfg = json.loads((ROOT / "tuning/pedal_response_v4_1_alpha_throttle_v2.json").read_text())
        image = bytearray((ROOT / "firmware/M510RS_v4.1_alpha_throttle_v2.bin").read_bytes())
        header = tuning.HEADER_SIZE
        row = tuning.scan_descriptors(image[header:])[0x005A][0]
        self.assertEqual(row["default"], 6000)
        struct.pack_into("<H", image, header + row["rec_va"] - FLASH_BASE + 10, 2500)
        struct.pack_into(">H", image, 16, tuning.crc16_xmodem(image[header:]))
        with self.assertRaisesRegex(RuntimeError, "Unexpected firmware byte"):
            tuning.verify_packed_binary(cfg, bytes(image), len(image))

    def test_bad_layout(self):
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "bad.bin"
            out.write_bytes(b"short")
            with self.assertRaises(ValueError):
                prepare_data(out)
            base = Path(EXTRACTED_DIR)
            with self.assertRaisesRegex(ValueError, "Overlapping"):
                repack(base / "header.bin", base / "payload.bin", out,
                       extra_code_blobs=[(FLASH_BASE, b"1234"), (FLASH_BASE + 2, b"5678")])
            self.assertEqual(out.read_bytes(), b"short")
