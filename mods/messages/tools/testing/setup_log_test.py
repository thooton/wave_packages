#!/usr/bin/env python3
"""Setup diagnostics stay bounded, timestamped, complete on exceptions, and free of extra inputs."""
import os
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "apps/BMms/java"
SDK = os.environ.get("ANDROID_SDK") or os.environ.get("ANDROID_HOME") or "/opt/android-sdk"
ANDROID_JAR = os.environ.get("ANDROID_JAR") or f"{SDK}/platforms/android-35/android.jar"

STUBS = {
    "android/content/Context.java": """package android.content;
public class Context {
    public String getPackageName() { return "com.android.mms"; }
    public android.content.pm.PackageManager getPackageManager() { return new android.content.pm.PackageManager(); }
}
""",
    "android/content/pm/PackageManager.java": """package android.content.pm;
public class PackageManager {
    public PackageInfo getPackageInfo(String pkg, int flags) {
        PackageInfo info = new PackageInfo();
        info.versionName = "1.11.6";
        return info;
    }
}
""",
    "android/content/pm/PackageInfo.java": """package android.content.pm;
public class PackageInfo { public String versionName; }
""",
    "android/os/Build.java": """package android.os;
public class Build {
    public static final String MANUFACTURER = "Sonim";
    public static final String MODEL = "XP3800";
    public static class VERSION {
        public static final String RELEASE = "8.1.0";
        public static final int SDK_INT = 27;
    }
}
""",
}

TEST = """
package com.android.mms.wave;
public class LogTest {
    public static void main(String[] args) {
        WaveSetupLog log = new WaveSetupLog();
        log.begin(WaveSetupLog.deviceHeader(new android.content.Context(), "iMessage setup")
                + "\\nMode: Via bridge server");
        log.add("Setup requested");
        log.add("Connection failed", new IllegalStateException("bad code"));
        String text = log.text();
        check(text.contains("Flow: iMessage setup"), "flow");
        check(text.contains("Device: Sonim XP3800"), "device");
        check(text.contains("Android: 8.1.0 (API 27)"), "android");
        check(text.contains("Messages: 1.11.6"), "app version");
        check(text.contains("Setup requested"), "event");
        check(text.contains("IllegalStateException: bad code"), "exception message");
        check(text.contains("at com.android.mms.wave.LogTest.main"), "full stack trace");
        check(text.matches("(?s).*\\\\d{4}-\\\\d{2}-\\\\d{2} \\\\d{2}:\\\\d{2}:\\\\d{2}\\\\.\\\\d{3} .*"), "timestamp");

        for (int i = 0; i < 1000; i++) log.add("entry-" + i + "-" + new String(new char[300]).replace('\\0', 'x'));
        String bounded = log.text();
        check(bounded.length() <= 80000, "bounded length: " + bounded.length());
        check(bounded.contains("entry-999-"), "latest entry kept");
        check(!bounded.contains("entry-0-"), "oldest entry evicted");
        log.add("after", new NullPointerException());
        check(log.text().contains("NullPointerException"), "null message stack trace kept");

        WaveSetupLog started = new WaveSetupLog();
        String last = null;
        for (int i = 0; i < 300; i++) { last = "attempt-" + i; started.add(last); }
        started.begin("fresh attempt");
        check(started.text().contains("fresh attempt") && !started.text().contains(last), "begin resets attempt");
        System.out.println("setup logs OK");
    }
    static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError(what);
    }
}
"""


def main():
    assert Path(ANDROID_JAR).exists(), f"no android.jar at {ANDROID_JAR} (set ANDROID_JAR)"
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        stubs, classes = tmp / "stub", tmp / "classes"
        stubs.mkdir()
        classes.mkdir()
        paths = [str(SRC / "com/android/mms/wave/WaveSetupLog.java")]
        for rel, source in STUBS.items():
            path = stubs / rel
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(source)
            paths.append(str(path))
        test = tmp / "LogTest.java"
        test.write_text(TEST)
        javac = ["javac", "-nowarn", "-encoding", "UTF-8", "--release", "8"]
        subprocess.run(javac + ["-cp", ANDROID_JAR, "-d", str(classes), *paths], check=True)
        subprocess.run(javac + ["-cp", f"{classes}:{ANDROID_JAR}", "-d", str(classes), str(test)], check=True)
        subprocess.run(["java", "-cp", f"{classes}:{ANDROID_JAR}", "com.android.mms.wave.LogTest"], check=True)
    print("PASS: setup logs are timestamped, complete, bounded and reset per attempt")


if __name__ == "__main__":
    main()
