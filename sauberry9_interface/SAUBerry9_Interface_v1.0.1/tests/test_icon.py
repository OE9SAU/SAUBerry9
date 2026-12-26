"""Asset and build checks without Windows or optional GUI dependencies."""
import struct
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class IconTests(unittest.TestCase):
    def test_png_and_multisize_icon(self):
        png = (ROOT / "icon.png").read_bytes()
        self.assertEqual(png[:8], b"\x89PNG\r\n\x1a\n")
        self.assertEqual(struct.unpack_from(">II", png, 16), (256, 256))
        ico = (ROOT / "icon.ico").read_bytes()
        reserved, kind, count = struct.unpack_from("<HHH", ico)
        self.assertEqual((reserved, kind, count), (0, 1, 7))
        sizes = set()
        for i in range(count):
            w, h, _, _, _, _, length, pos = struct.unpack_from(
                "<BBBBHHII", ico, 6 + 16 * i)
            sizes.add((w or 256, h or 256))
            self.assertLessEqual(pos + length, len(ico))
            self.assertGreater(length, 0)
        self.assertEqual(sizes, {(n, n) for n in (16, 24, 32, 48, 64, 128, 256)})

    def test_build_scripts_include_icons(self):
        for name in ("build-exe.cmd", "build-debug.cmd"):
            commands = [s for s in (ROOT / name).read_text().splitlines()
                        if "-m PyInstaller" in s]
            self.assertEqual(len(commands), 2)
            for s in commands:
                self.assertIn('--icon="icon.ico"', s)
                self.assertIn('--add-data "icon.png;."', s)
                self.assertIn("SAUBerry9_Interface_v1.0.1", s)
