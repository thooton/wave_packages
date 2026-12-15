#!/usr/bin/env python3
"""Host regression tests for respectful iMessage target filtering and capability cache TTLs."""
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
BMMS_JAVA = ROOT / "apps" / "BMms" / "java"

STUBS = {
    "android.content.Context": """package android.content;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
public class Context {
    public static final int MODE_PRIVATE = 0;
    private final Map<String, SharedPreferences> prefs = new HashMap<>();
    private final File filesDir;
    public Context(File filesDir) { this.filesDir = filesDir; }
    public Context getApplicationContext() { return this; }
    public SharedPreferences getSharedPreferences(String name, int mode) {
        return prefs.computeIfAbsent(name, k -> new SharedPreferences());
    }
    public File getFilesDir() { return filesDir; }
    public Object getSystemService(String name) { return null; }
    public static final String TELEPHONY_SERVICE = "phone";
}
""",
    "android.content.SharedPreferences": """package android.content;
import java.util.HashMap;
import java.util.Map;
public class SharedPreferences {
    public final Map<String, Object> data = new HashMap<>();
    public String getString(String k, String def) {
        Object v = data.get(k);
        return v instanceof String ? (String) v : def;
    }
    public boolean getBoolean(String k, boolean def) {
        Object v = data.get(k);
        return v instanceof Boolean ? (Boolean) v : def;
    }
    public int getInt(String k, int def) {
        Object v = data.get(k);
        return v instanceof Integer ? (Integer) v : def;
    }
    public Map<String, ?> getAll() { return data; }
    public boolean contains(String k) { return data.containsKey(k); }
    public Editor edit() { return new Editor(data); }
    public static class Editor {
        private final Map<String, Object> data;
        Editor(Map<String, Object> data) { this.data = data; }
        public Editor putString(String k, String v) { data.put(k, v); return this; }
        public Editor putBoolean(String k, boolean v) { data.put(k, v); return this; }
        public Editor putInt(String k, int v) { data.put(k, v); return this; }
        public Editor remove(String k) { data.remove(k); return this; }
        public Editor clear() { data.clear(); return this; }
        public void apply() {}
        public boolean commit() { return true; }
    }
}
""",
    "android.net.Uri": """package android.net;
public class Uri {
    private final String s;
    private Uri(String s) { this.s = s; }
    public static Uri parse(String s) { return new Uri(s); }
    public String getAuthority() { return ""; }
    public String getLastPathSegment() { return s; }
    public String toString() { return s; }
}
""",
    "android.telephony.PhoneNumberUtils": """package android.telephony;
public class PhoneNumberUtils {
    public static String stripSeparators(String n) {
        if (n == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n.length(); i++) {
            char c = n.charAt(i);
            if ((c >= '0' && c <= '9') || (c == '+' && sb.length() == 0)) sb.append(c);
        }
        return sb.toString();
    }
    public static String formatNumberToE164(String s, String iso) { return null; }
    public static boolean compare(String a, String b) { return a != null && a.equals(b); }
}
""",
    "android.telephony.TelephonyManager": """package android.telephony;
public class TelephonyManager {
    public String getSimCountryIso() { return "US"; }
    public String getNetworkCountryIso() { return "US"; }
}
""",
    "android.text.TextUtils": """package android.text;
public class TextUtils {
    public static boolean isEmpty(CharSequence s) { return s == null || s.length() == 0; }
    public static boolean equals(CharSequence a, CharSequence b) {
        return a == b || (a != null && b != null && a.toString().equals(b.toString()));
    }
    public static boolean isDigitsOnly(CharSequence s) {
        if (s == null || s.length() == 0) return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') return false;
        }
        return true;
    }
}
""",
    "com.android.mms.wave.WaveRcsAcsClient": """package com.android.mms.wave;
import android.content.Context;
final class WaveRcsAcsClient {
    static boolean isEnabled(Context ctx) { return false; }
    static boolean isConfigured(Context ctx) { return false; }
}
""",
    "com.android.mms.wave.WaveMmFiles": """package com.android.mms.wave;
import java.io.File;
final class WaveMmFiles {
    static File get(File parent, String name, String legacy) { return new File(parent, name); }
}
""",
}

HARNESS = r"""package com.android.mms.wave;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;

public class IMessageLookupTest {
    static void check(boolean cond, String msg) {
        if (!cond) throw new AssertionError("FAIL: " + msg);
    }

    public static void main(String[] args) {
        Context ctx = new Context(new File(args[0]));

        // 1. Queryable target filter
        check("tel:+16025551234".equals(WaveMmConfig.toIMessageTarget(ctx, "(602) 555-1234")), "normal NANP");
        check("tel:+447911123456".equals(WaveMmConfig.toIMessageTarget(ctx, "+447911123456")), "international");
        check("mailto:alice@icloud.com".equals(WaveMmConfig.toIMessageTarget(ctx, "Alice@iCloud.com")), "email");
        check(WaveMmConfig.toIMessageTarget(ctx, "1-800-555-1234") == null, "reject 800");
        check(WaveMmConfig.toIMessageTarget(ctx, "+18334966381") == null, "reject 833");
        check(WaveMmConfig.toIMessageTarget(ctx, "+18449514714") == null, "reject 844");
        check(WaveMmConfig.toIMessageTarget(ctx, "+18885551234") == null, "reject 888");
        check(WaveMmConfig.toIMessageTarget(ctx, "1602555123") == null, "reject mid-keystroke +11...");
        check(WaveMmConfig.toIMessageTarget(ctx, "+10123456789") == null, "reject invalid NPA 0xx");
        check(WaveMmConfig.toIMessageTarget(ctx, "22000") == null, "reject short code");
        check(WaveMmConfig.toIMessageTarget(ctx, "mailto:bad@nodot") == null, "reject malformed email");

        // 2. Capability TTLs & everRegistered preservation
        WaveMmConfig cfg = new WaveMmConfig(ctx);
        SharedPreferences caps = ctx.getSharedPreferences("wave_imessage_caps", 0);
        long now = System.currentTimeMillis();
        long day = 24L * 60L * 60L * 1000L;

        // Legacy 2-part entry for registered contact: stays valid for 7 days.
        caps.edit().putString("tel:+16025550001", WaveMmConfig.CAP_REGISTERED + ":" + (now - 5 * day)).apply();
        check(cfg.getIMessageCapability("tel:+16025550001") == WaveMmConfig.CAP_REGISTERED, "registered valid at 5d");
        check(cfg.wasEverRegistered("tel:+16025550001"), "legacy registered sets everRegistered");

        // Legacy 2-part entry for never-registered contact: stays unregistered for 14 days.
        caps.edit().putString("tel:+16025550002", WaveMmConfig.CAP_UNREGISTERED + ":" + (now - 10 * day)).apply();
        check(cfg.getIMessageCapability("tel:+16025550002") == WaveMmConfig.CAP_UNREGISTERED, "unregistered valid at 10d");
        check(!cfg.wasEverRegistered("tel:+16025550002"), "never-registered has everRegistered=false");

        // Formerly-registered contact that fails later: shorter 12h negative TTL, keeps everRegistered.
        cfg.setCapability("tel:+16025550003", true);
        cfg.setCapability("tel:+16025550003", false);
        check(cfg.wasEverRegistered("tel:+16025550003"), "keeps everRegistered after negative");
        check(cfg.getIMessageCapability("tel:+16025550003") == WaveMmConfig.CAP_UNREGISTERED, "recent negative active");

        // Simulate 13 hours passing on a formerly-registered negative entry (reloaded fresh).
        caps.edit().putString("tel:+16025550004",
                WaveMmConfig.CAP_UNREGISTERED + ":" + (now - 13L * 3600_000L) + ":1").apply();
        WaveMmConfig cfg2 = new WaveMmConfig(ctx);
        check(cfg2.getIMessageCapability("tel:+16025550004") == WaveMmConfig.CAP_UNKNOWN,
                "formerly-registered negative expires after 12h");
        check(cfg2.wasEverRegistered("tel:+16025550004"),
                "everRegistered survives expiry");

        // Bridge pairing does not pick modes or authorize initial iMessage registration.
        WaveMmConfig settings = new WaveMmConfig(new Context(new File(args[0])));
        int off = WaveMmConfig.MODE_OFF, direct = WaveMmConfig.MODE_DIRECT, bridge = WaveMmConfig.MODE_SERVER;
        settings.setRcsMode(bridge);
        check(!settings.isRcsActive(), "bridge RCS waits for pairing");
        settings.savePairing("mm.example.com", 443, "phone", "aabb");
        check(settings.getIMessageMode() == off && settings.getRcsMode() == bridge, "pair preserves both modes");
        check(settings.isRcsActive() && !settings.isIMessageSetupRequested(), "RCS-only pairing");
        settings.setIMessageMode(bridge);
        check(!settings.isIMessageSetupRequested(), "bridge mode alone does not register iMessage");
        settings.requestIMessageSetup();
        check(settings.isIMessageSetupRequested(), "explicit bridge setup");
        settings.setIMessageMode(direct);
        check(!settings.isIMessageSetupRequested() && !settings.needsLocalCore(), "bridge setup does not authorize Direct");
        settings.requestIMessageSetup();
        check(settings.needsLocalCore(), "explicit Direct setup starts the local core");
        settings.setIMessageMode(bridge);
        settings.savePairing("mm.example.com", 443, "new-phone", "ccdd");
        check(settings.isIMessageSetupRequested(), "same bridge can keep renewing after pairing again");
        settings.setIMessageMode(bridge);
        settings.savePairing("other.example.com", 443, "phone", "eeff");
        check(!settings.isIMessageSetupRequested(), "a different bridge requires its own iMessage setup");
        settings.setIMessageMode(direct);
        check(settings.isIMessageSetupRequested(), "pairing did not revoke Direct setup");

        Context legacy = new Context(new File(args[0]));
        legacy.getSharedPreferences("wave_imessage", 0).edit().putBoolean("enabled", true)
                .putBoolean("configured", true).putString("host", "mm.example.com").putString("token_hex", "aabb")
                .putString("handles_csv", "tel:+12025550123").apply();
        WaveMmConfig migrated = new WaveMmConfig(legacy);
        check(migrated.isIMessageSetupRequested(), "existing iMessage registration can renew");
        migrated.setIMessageMode(direct);
        check(!migrated.isIMessageSetupRequested(), "legacy bridge registration does not authorize Direct");
        migrated.setIMessageMode(bridge);
        check(migrated.isIMessageSetupRequested(), "legacy permission survives switching back");

        System.out.println("PASS: iMessage target filtering, capability TTLs (7d/14d/12h), everRegistered tracking, and explicit iMessage setup");
    }
}
"""


def main():
    with tempfile.TemporaryDirectory() as td:
        tmp = pathlib.Path(td)
        src = tmp / "src"
        classes = tmp / "classes"
        classes.mkdir()
        sources = []
        for fqn, code in STUBS.items():
            p = src / (fqn.replace(".", "/") + ".java")
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(code, encoding="utf-8")
            sources.append(str(p))
        harness = src / "com/android/mms/wave/IMessageLookupTest.java"
        harness.parent.mkdir(parents=True, exist_ok=True)
        harness.write_text(HARNESS, encoding="utf-8")
        sources.append(str(harness))
        sources.append(str(BMMS_JAVA / "com/android/mms/wave/WaveMmConfig.java"))
        sources.append(str(BMMS_JAVA / "com/android/mms/wave/mm/ClientState.java"))
        subprocess.run(["javac", "-nowarn", "-d", str(classes)] + sources, check=True)
        subprocess.run(["java", "-cp", str(classes), "com.android.mms.wave.IMessageLookupTest", str(tmp)], check=True)


if __name__ == "__main__":
    main()
