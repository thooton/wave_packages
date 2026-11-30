package com.wifiadb.xp3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** The Android 8.1 tethering lists include USB and Bluetooth as well as Wi-Fi. */
final class HotspotInterfaces {
    private HotspotInterfaces() { }

    // Both hidden Oreo methods only require ACCESS_NETWORK_STATE. If the API is
    // unavailable, do not guess from interface names, addresses, or the default route.
    static List<String> activeWifi(Object connectivity) {
        try {
            String[] active = (String[]) connectivity.getClass().getMethod("getTetheredIfaces").invoke(connectivity);
            String[] wifi = (String[]) connectivity.getClass().getMethod("getTetherableWifiRegexs").invoke(connectivity);
            List<String> matches = new ArrayList<>();
            if (active != null && wifi != null) {
                for (String iface : active) {
                    if (!validName(iface)) continue;
                    for (String pattern : wifi) {
                        if (pattern != null && iface.matches(pattern)) {
                            matches.add(iface);
                            break;
                        }
                    }
                }
            }
            return matches;
        } catch (ReflectiveOperationException | SecurityException | IllegalArgumentException | ClassCastException e) {
            return Collections.emptyList();
        }
    }

    static boolean validName(String iface) {
        return iface != null && iface.matches("[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}");
    }
}
