#!/usr/bin/env python3
"""Send with iMessage / Send with RCS: route per contact, and the RCS setup screens' icon path parser."""
import os
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "apps/BMms/java"
SDK = os.environ.get("ANDROID_SDK") or os.environ.get("ANDROID_HOME") or "/opt/android-sdk"
ANDROID_JAR = os.environ.get("ANDROID_JAR") or f"{SDK}/platforms/android-35/android.jar"

# android.jar's Path throws "Stub!": this one records the commands.
PATH_STUB = """
package android.graphics;
public class Path {
    public final StringBuilder log = new StringBuilder();
    private static String f(float v) {
        double r = Math.round(v * 100.0) / 100.0;
        return r == (long) r ? String.valueOf((long) r) : String.valueOf(r);
    }
    public void moveTo(float x, float y) { log.append("M").append(f(x)).append(",").append(f(y)).append(" "); }
    public void lineTo(float x, float y) { log.append("L").append(f(x)).append(",").append(f(y)).append(" "); }
    public void cubicTo(float a, float b, float c, float d, float x, float y) {
        log.append("C").append(f(a)).append(",").append(f(b)).append(",").append(f(c)).append(",").append(f(d))
           .append(",").append(f(x)).append(",").append(f(y)).append(" ");
    }
    public void close() { log.append("Z "); }
    public void transform(Matrix m, Path dst) {}
}
"""

ROUTE_TEST = """
package com.android.mms.wave;
public class RouteTest {
    static int R(int im, int rcs, boolean imDown) { return WaveIMessageConfig.decideRoute(im, rcs, imDown); }
    static void eq(String what, int got, int want) {
        if (got != want) throw new AssertionError(what + ": got " + got + ", want " + want);
    }
    public static void main(String[] a) {
        int U = WaveIMessageConfig.CAP_UNKNOWN, IM = WaveIMessageConfig.CAP_REGISTERED,
            NO = WaveIMessageConfig.CAP_UNREGISTERED, RCS = WaveIMessageConfig.CAP_RCS;
        int none = WaveIMessageConfig.ROUTE_NONE, im = WaveIMessageConfig.ROUTE_IMESSAGE,
            imTry = WaveIMessageConfig.ROUTE_IMESSAGE_TRY, rcs = WaveIMessageConfig.ROUTE_RCS,
            rcsTry = WaveIMessageConfig.ROUTE_RCS_TRY;
        // Both switches on, contact on both: iMessage first.
        eq("both, both up", R(IM, RCS, false), im);
        // ... RCS only while iMessage can't take it.
        eq("both, iMessage down", R(IM, RCS, true), rcs);
        // iMessage only.
        eq("iMessage only", R(IM, NO, true), im);
        eq("iMessage, RCS unknown", R(IM, U, false), im);
        // RCS only.
        eq("RCS only", R(NO, RCS, false), rcs);
        eq("RCS, iMessage unknown", R(U, RCS, false), rcs);
        // Neither known: try iMessage first, RCS when iMessage is down.
        eq("unknown", R(U, U, false), imTry);
        eq("unknown, iMessage down", R(U, U, true), rcsTry);
        eq("not on iMessage, RCS unknown", R(NO, U, false), rcsTry);
        eq("iMessage unknown, not on RCS", R(U, NO, true), imTry);
        // Neither: SMS/MMS.
        eq("neither", R(NO, NO, false), none);
        // A switch that is off counts as "not on it" (route() passes CAP_UNREGISTERED).
        eq("Send with iMessage off", R(NO, RCS, false), rcs);
        eq("Send with RCS off", R(IM, NO, true), im);
        eq("both off", R(NO, NO, true), none);
        System.out.println("routes OK");
    }
}
"""

PARSE_TEST = """
package com.android.mms.ui;
public class ParseTest {
    static void eq(String what, String got, String want) {
        if (!got.trim().equals(want)) throw new AssertionError(what + ": got [" + got.trim() + "], want [" + want + "]");
    }
    public static void main(String[] a) {
        eq("check", WaveSvgIcon.parse(WaveSvgIcon.CHECK).log.toString(),
           "M9,16.17 L4.83,12 L3.41,13.41 L9,19 L21,7 L19.59,5.59 Z");
        // "-1.99.9" is two numbers (-1.99, .9); "l4-4" after M.
        eq("chat", WaveSvgIcon.parse("M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4z").log.toString(),
           "M20,2 L4,2 C2.9,2,2.01,2.9,2.01,4 L2,22 L6,18 Z");
        // Pairs after m are relative line-tos; z returns to the subpath start; S reflects.
        eq("implicit", WaveSvgIcon.parse("m1 1 2 0 0 2zm1 1h1s1 1 2 2").log.toString(),
           "M1,1 L3,1 L3,3 Z M2,2 L3,2 C3,2,4,3,5,4");
        for (String p : new String[]{WaveSvgIcon.WARNING, WaveSvgIcon.CHAT, WaveSvgIcon.SYNC,
                WaveSvgIcon.CHECK_CIRCLE, WaveSvgIcon.CLOSE}) {
            WaveSvgIcon.parse(p); // every icon the screens use parses
        }
        System.out.println("icon paths OK");
    }
}
"""

# Target checks ask only the services a send may use (CHECK_TARGETS_FOR), and only a side that
# advertised it in SERVER_FEATURES gets one. The bytes match imsg-core's body.rs.
PROTO_TEST = """
package com.android.mms.wave.imsg;
import java.util.Arrays;
public class ProtoTest {
    static String hex(byte[] b) {
        StringBuilder s = new StringBuilder();
        for (byte x : b) s.append(String.format("%02x", x & 0xff));
        return s.toString();
    }
    static void eq(String what, Object got, Object want) {
        if (!got.equals(want)) throw new AssertionError(what + ": got " + got + ", want " + want);
    }
    public static void main(String[] a) throws Exception {
        Body f = Body.checkTargetsFor("q", Arrays.asList("t"), Body.SERVICE_RCS);
        eq("CHECK_TARGETS_FOR bytes", hex(f.encode()), "1b00017100010001" + "7402");
        Body back = Body.decode(f.encode());
        eq("services", back.services, Body.SERVICE_RCS);
        eq("targets", back.targets, Arrays.asList("t"));
        eq("SERVER_FEATURES bytes", hex(Body.serverFeatures(Body.FEATURE_CHECK_SERVICES).encode()), "1a00000001");
        eq("features", Body.decode(Body.serverFeatures(1).encode()).features, Body.FEATURE_CHECK_SERVICES);
        // A server that never said it understands CHECK_TARGETS_FOR gets plain CHECK_TARGETS.
        eq("old server", Body.targetCheck("q", Arrays.asList("t"), Body.SERVICE_RCS, 0).kind, Body.KIND_CHECK_TARGETS);
        Body scoped = Body.targetCheck("q", Arrays.asList("t"), Body.SERVICE_RCS, Body.FEATURE_CHECK_SERVICES);
        eq("new server", scoped.kind, Body.KIND_CHECK_TARGETS_FOR);
        eq("new server services", scoped.services, Body.SERVICE_RCS);
        System.out.println("target check protocol OK");
    }
}
"""


def main():
    assert Path(ANDROID_JAR).exists(), f"no android.jar at {ANDROID_JAR} (set ANDROID_JAR)"
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        stub, classes, tests = tmp / "stub", tmp / "classes", tmp / "tests"
        for d in (stub, classes, tests):
            d.mkdir()
        (tests / "RouteTest.java").write_text(ROUTE_TEST)
        (tests / "ParseTest.java").write_text(PARSE_TEST)
        (tests / "ProtoTest.java").write_text(PROTO_TEST)
        (tmp / "Path.java").write_text(PATH_STUB)
        javac = ["javac", "-nowarn", "-encoding", "UTF-8", "-source", "8", "-target", "8", "-Xlint:-options"]
        subprocess.run(javac + ["-cp", ANDROID_JAR, "-d", str(stub), str(tmp / "Path.java")], check=True)
        cp = f"{stub}:{ANDROID_JAR}"
        subprocess.run(javac + ["-cp", cp, "-sourcepath", str(SRC), "-implicit:class", "-d", str(classes),
                                str(SRC / "com/android/mms/wave/WaveIMessageConfig.java"),
                                str(SRC / "com/android/mms/ui/WaveSvgIcon.java"),
                                str(SRC / "com/android/mms/wave/imsg/Body.java"),
                                str(tests / "RouteTest.java"), str(tests / "ParseTest.java"),
                                str(tests / "ProtoTest.java")], check=True)
        run_cp = f"{classes}:{stub}:{ANDROID_JAR}"
        subprocess.run(["java", "-cp", run_cp, "com.android.mms.wave.RouteTest"], check=True)
        subprocess.run(["java", "-cp", run_cp, "com.android.mms.ui.ParseTest"], check=True)
        subprocess.run(["java", "-cp", run_cp, "com.android.mms.wave.imsg.ProtoTest"], check=True)
    print("PASS: RCS routing (iMessage first, RCS fallback, SMS last), setup screen icons and "
          "service-scoped target checks")


if __name__ == "__main__":
    main()
