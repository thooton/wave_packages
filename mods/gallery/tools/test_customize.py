import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
PIN = TOOLS.parent.parent / 'firmware/gallery/stock.sha256'
APK = '/system/priv-app/BorqsGallery/BorqsGallery.apk'
MODULES = '/data/adb/modules'
BASELINE = 'Sonim/XP3832/XP3800:8.1.0/3A.0.1-02-8.1.0-11.20.00/22:user/release-keys'

HELPERS = '''
getprop() {
    case "$1" in
        ro.product.device) echo "$TEST_DEVICE" ;;
        ro.build.version.sdk) echo "$TEST_SDK" ;;
        ro.build.fingerprint) echo "$TEST_FINGERPRINT" ;;
    esac
}
pm() {
    [ "$*" = 'path com.android.gallery3d' ] || return 1
    printf '%s\\n' "$TEST_PM_PATH"
}
magisk() {
    [ "$1" = '--path' ] && [ "$TEST_MAGISK" = yes ] || return 1
    echo "$TEST_ROOT/magisk"
}
sha256sum() {
    [ "$TEST_HASH" = yes ] && command sha256sum "$@"
}
abort() { echo "$1"; exit 41; }
set_perm_recursive() { echo configured-system; }
set_perm() { echo configured-service; }
'''


class CustomizeTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.installer = subprocess.check_output([sys.executable, TOOLS / 'customize.py', PIN], text=True)

    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.live = self.root / APK.lstrip('/')
        self.mirror = self.root / ('magisk/.magisk/mirror' + APK)
        self.previous = self.root / (MODULES.lstrip('/') + '/gallery_improved' + APK)
        self.stock = PIN.with_name('BorqsGallery.apk').read_bytes()
        self.write_apk(self.live, self.stock)

    def write_apk(self, path, data):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)

    def check_installer(self, error=None, **overrides):
        # Redirect the two fixed device paths to the disposable filesystem.
        script = self.installer.replace('live=/$apk', 'live="$TEST_ROOT"/$apk')
        script = script.replace(MODULES, '$TEST_ROOT' + MODULES)
        env = dict(os.environ, TEST_ROOT=str(self.root), BOOTMODE='true', TEST_DEVICE='XP3800',
                   TEST_SDK='27', TEST_FINGERPRINT=BASELINE, TEST_PM_PATH=f'package:{self.live}',
                   TEST_MAGISK='yes', TEST_HASH='yes')
        result = subprocess.run(['sh', '-c', HELPERS + script], env={**env, **overrides},
                                capture_output=True, text=True)
        if error:
            self.assertEqual(41, result.returncode, result.stdout + result.stderr)
            self.assertIn(error, result.stdout)
            self.assertNotIn('configured-', result.stdout)
        else:
            self.assertEqual(0, result.returncode, result.stdout + result.stderr)
            self.assertEqual('configured-system\nconfigured-service\n', result.stdout)

    def test_matching_apk_on_baseline_and_unlisted_firmware(self):
        for fingerprint in (BASELINE, BASELINE + '-other'):
            with self.subTest(fingerprint=fingerprint):
                self.check_installer(TEST_FINGERPRINT=fingerprint)
        self.check_installer(TEST_MAGISK='no')

    def test_wrong_device_sdk_or_recovery(self):
        self.check_installer('requires a Sonim XP3800', TEST_DEVICE='XP3900')
        self.check_installer('running Android 8.1', TEST_SDK='28')
        self.check_installer('while Android is running', BOOTMODE='false')

    def test_package_moved_updated_split_or_missing(self):
        for path in ('package:/system/app/Other/Gallery.apk', 'package:/data/app/gallery/base.apk',
                     f'package:{self.live}\npackage:{self.live.parent}/split.apk', ''):
            with self.subTest(path=path):
                self.check_installer('at its stock path', TEST_PM_PATH=path)

    def test_reject_mismatched_missing_or_unreadable_stock(self):
        self.check_installer('Stock Gallery does not match', TEST_HASH='no')
        self.write_apk(self.live, b'not stock')
        self.check_installer('Stock Gallery does not match')
        self.live.unlink()
        self.check_installer('Stock Gallery does not match')

    def test_bad_stock_mirror_never_falls_back_to_live_copy(self):
        self.write_apk(self.mirror, b'different stock')
        self.check_installer('Stock Gallery does not match')

    def test_existing_module_update_needs_matching_underlying_stock(self):
        self.write_apk(self.mirror, self.stock)
        self.write_apk(self.previous, b'previous Gallery module APK')
        self.live.unlink()
        self.live.hardlink_to(self.previous)
        self.check_installer()
        self.check_installer('Stock Gallery does not match', TEST_MAGISK='no')
        self.write_apk(self.mirror, b'different stock')
        self.check_installer('Stock Gallery does not match')

    def test_unrelated_overlay_is_rejected_even_with_matching_mirror(self):
        self.write_apk(self.mirror, self.stock)
        self.write_apk(self.live, b'another module APK')
        self.check_installer('Another mod has replaced Gallery')

    def test_invalid_pin_refuses_to_generate_an_installer(self):
        invalid = self.root / 'invalid.sha256'
        invalid.write_text('not a valid checksum\n')
        result = subprocess.run([sys.executable, TOOLS / 'customize.py', invalid], capture_output=True)
        self.assertNotEqual(0, result.returncode)
        self.assertEqual(b'', result.stdout)
