"""Exercise hotspot discovery with the same tethering methods Android 8.1 exposes."""
from pathlib import Path
import subprocess
import tempfile
import unittest

SOURCE = Path(__file__).resolve().parents[1] / 'android/app/src/main/java/com/wifiadb/xp3/HotspotInterfaces.java'

FIXTURE = r'''
package com.wifiadb.xp3;

import java.util.Arrays;
import java.util.List;

public final class HotspotTest {
    public static final class Connectivity {
        private final String[] active, wifi;
        Connectivity(String[] active, String[] wifi) { this.active = active; this.wifi = wifi; }
        public String[] getTetheredIfaces() { return active; }
        public String[] getTetherableWifiRegexs() { return wifi; }
    }
    static void expect(Connectivity connectivity, String... expected) {
        List<String> matches = HotspotInterfaces.activeWifi(connectivity);
        if (!matches.equals(Arrays.asList(expected))) throw new AssertionError(matches);
    }
    public static void main(String[] args) {
        String[] downstreams = {"rndis0", "rmnet_data0", "bnep0", "wlan0", "softap0"};
        expect(new Connectivity(downstreams, new String[]{"wlan\\d+", "softap\\d+"}), "wlan0", "softap0");
        expect(new Connectivity(new String[]{"rndis0", "rmnet_data0"}, new String[]{"wlan\\d+"}));
        expect(new Connectivity(new String[0], new String[]{"wlan\\d+"}));
        expect(new Connectivity(new String[]{"foo bar", "foo'bar", "0123456789012345"}, new String[]{".*"}));
        if (!HotspotInterfaces.activeWifi(new Object()).isEmpty()) throw new AssertionError("No tether API");
    }
}
'''


class HotspotTests(unittest.TestCase):
    def test_select_active_wifi_tether_only(self):
        with tempfile.TemporaryDirectory() as temp:
            test = Path(temp) / 'HotspotTest.java'
            test.write_text(FIXTURE)
            subprocess.run(['javac', '-d', temp, str(SOURCE), str(test)], check=True, timeout=20)
            subprocess.run(['java', '-cp', temp, 'com.wifiadb.xp3.HotspotTest'], check=True, timeout=10)
