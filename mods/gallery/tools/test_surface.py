import os
import tempfile
import unittest
from pathlib import Path
from shutil import copytree

from patch_surface import CONFIG, ROOT, UI, patch


class SurfaceTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.decoded = Path(temp.name)
        copytree(Path(os.environ['GALLERY_STOCK_SMALI']) / UI, self.decoded / UI)
        self.chooser = self.decoded / UI / CONFIG
        self.view = self.decoded / UI / ROOT

    def test_drawable_surface_and_egl_config_agree(self):
        patch(self.decoded)
        config = self.chooser.read_text()
        self.assertRegex(config, r'0x3024\s+0x8\s+0x3023\s+0x8\s+0x3022\s+0x8\s+0x3021\s+0x8\s+0x3038')
        self.assertIn('const/16 v7, 0x8\n\n    if-eq v6, v7, :cond_1', config)
        self.assertIn('0x3026', config)  # existing stencil search
        self.assertRegex(self.view.read_text(), r'const/4 v1, 0x1\s+invoke-interface .*SurfaceHolder;->setFormat')

    def test_refuses_unexpected_stock_holder_format_without_partial_patch(self):
        text = self.chooser.read_bytes()
        self.view.write_text(self.view.read_text().replace('->setFormat(I)V', '->changed(I)V'))
        with self.assertRaises(ValueError):
            patch(self.decoded)
        self.assertEqual(text, self.chooser.read_bytes())
