import json
import os
import subprocess
import sys
import unittest
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
METADATA = TOOLS.parent / 'wave/package.json'


class CustomizeTest(unittest.TestCase):
    def test_catalog_and_magisk_require_the_same_firmware(self):
        (expected,) = json.loads(METADATA.read_text())['requires']['firmware']
        installer = subprocess.check_output([sys.executable, TOOLS / 'customize.py', METADATA], text=True)
        helpers = '''getprop() { printf '%s\\n' "$TEST_FINGERPRINT"; }
abort() { exit 41; }
set_perm_recursive() { :; }
set_perm() { :; }
'''
        for fp, code in ((expected, 0), (expected + '-other', 41), ('', 41)):
            with self.subTest(fingerprint=fp):
                result = subprocess.run(['sh', '-c', helpers + installer],
                                        env={**os.environ, 'TEST_FINGERPRINT': fp})
                self.assertEqual(code, result.returncode)
