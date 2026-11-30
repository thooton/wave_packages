"""Exercise the Android root script on the host with fake init and firewall tools."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

SCRIPT = Path(__file__).resolve().parents[1] / 'android/app/src/main/assets/wifi-adb.sh'
TOOLS = '''
log() { echo "$*" >> "$BOX/log"; }
id() { echo 0; }
settings() { echo 1; }
sleep() { :; }
getprop() {
    case "$1" in
        ro.adb.secure) echo "$SECURE" ;;
        service.adb.tcp.port) cat "$BOX/port" ;;
        persist.adb.tcp.port) echo "$PERSIST" ;;
        sys.usb.config) echo mtp,adb ;;
        init.svc.adbd) cat "$BOX/state" ;;
    esac
}
setprop() {
    log "setprop $*"
    case "$1:$2" in
        service.adb.tcp.port:*) echo "$2" > "$BOX/port" ;;
        ctl.stop:adbd) echo stopped > "$BOX/state"; : > "$BOX/tcp6" ;;
        ctl.start:adbd)
            echo running > "$BOX/state"
            if [ "$(cat "$BOX/port")" = 5555 ] && [ "$NO_LISTENER" != yes ]; then
                echo '0: 00000000000000000000000000000000:15B3 00000000:0000 0A' > "$BOX/tcp6"
            fi ;;
    esac
}
iptables() { log "v4 $*"; }
ip6tables() { log "v6 $*"; [ "$NO_IPV6" != yes ]; }
iface=${TEST_IFACE:-wlan0} ip=${TEST_IP:-192.168.0.3} prefix=24 port=5555
'''


class SessionTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.box = Path(temp.name)
        for name, data in {'tcp': '', 'tcp6': '', 'port': '0\n', 'ep0': '', 'log': '', 'state': 'running\n'}.items():
            (self.box / name).write_text(data)
        self.script = TOOLS + (SCRIPT.read_text().replace('/system/bin/', '')
                               .replace('/proc/net/', '"$BOX"/')
                               .replace('/dev/usb-ffs/adb/ep0', '"$BOX/ep0"'))

    def run_session(self, command='enable\n', **env):
        return subprocess.run(['sh', '-c', self.script], input=command, text=True, capture_output=True,
                              env={**os.environ, 'BOX': str(self.box), 'SECURE': '1', **env}, timeout=5)

    def log(self):
        return (self.box / 'log').read_text()

    def test_enable_then_eof_disables_and_restores_usb(self):
        result = self.run_session()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('WIFI_ADB:ready', result.stdout)
        log = self.log()
        self.assertIn('-i wlan0 -s 192.168.0.3/24 -d 192.168.0.3 -j RETURN', log)
        for family in ('v4', 'v6'):
            self.assertLess(log.index(f'{family} -w 2 -I INPUT'), log.index('tcp.port 5555'))
            self.assertGreater(log.index(f'{family} -w 2 -D INPUT'), log.index('tcp.port 0'))
        self.assertIn('v4 -w 2 -I WAVE_WIFI_ADB 1 -j DROP', log)
        self.assertEqual((self.box / 'state').read_text().strip(), 'running')
        self.assertEqual((self.box / 'port').read_text().strip(), '0')
        self.assertEqual((self.box / 'tcp6').read_text(), '')

    def test_hotspot_guard_permits_only_the_downstream_subnet(self):
        result = self.run_session(TEST_IFACE='softap0', TEST_IP='192.168.43.1')
        self.assertEqual(result.returncode, 0, result.stderr)
        permits = [line for line in self.log().splitlines() if line.endswith('-j RETURN')]
        self.assertEqual(permits, ['v4 -w 2 -A WAVE_WIFI_ADB -i softap0 -s 192.168.43.1/24 -d 192.168.43.1 -j RETURN'])

    def test_cancel_before_enable_does_nothing(self):
        self.assertEqual(self.run_session(command='').returncode, 0)
        self.assertEqual(self.log(), '')

    def test_existing_tcp_debugging_is_untouched(self):
        result = self.run_session(PERSIST='7777')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('existing TCP debugging', result.stdout)
        self.assertEqual(self.log(), '')

    def test_no_ipv6_guard_never_starts_adbd(self):
        result = self.run_session(NO_IPV6='yes')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('IPv6 firewall guard', result.stdout)
        self.assertNotIn('setprop', self.log())
        self.assertIn('-X WAVE_WIFI_ADB', self.log())

    def test_failed_listener_start_restores_original_state(self):
        result = self.run_session(NO_LISTENER='yes')
        self.assertNotEqual(result.returncode, 0)
        self.assertNotIn('WIFI_ADB:ready', result.stdout)
        self.assertEqual((self.box / 'port').read_text().strip(), '0')
        self.assertIn('-D INPUT', self.log())

    def test_requires_computer_authorization(self):
        result = self.run_session(SECURE='0')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('computer authorization', result.stdout)
        self.assertEqual(self.log(), '')
