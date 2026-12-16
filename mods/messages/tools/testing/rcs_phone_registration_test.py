#!/usr/bin/env python3
"""Compile WaveRcsPhoneProto.java on the host and test Lavbp decoding."""
import shutil, subprocess, tempfile, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "apps/BMms/java/com/android/mms/wave/WaveRcsPhoneProto.java"
HARNESS = r'''
package com.android.mms.wave;
import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;

public class PhoneProtoTest {
    static ByteArrayOutputStream out = new ByteArrayOutputStream();
    static void varint(long v) {
        while ((v & ~0x7fL) != 0) { out.write((int)((v & 0x7f) | 0x80)); v >>>= 7; }
        out.write((int)v);
    }
    static void tag(int f, int w) { varint(((long)f << 3) | w); }
    static void bytes(int f, byte[] b) {
        tag(f, 2); varint(b.length); out.write(b, 0, b.length);
    }
    static byte[] tok() { return "phone-token-xyz".getBytes(StandardCharsets.UTF_8); }
    static byte[] pub() { byte[] b = new byte[33]; b[0] = 5; for (int i=1;i<33;i++) b[i]=(byte)i; return b; }
    static byte[] priv() { byte[] b = new byte[32]; for (int i=0;i<32;i++) b[i]=(byte)(i+1); return b; }

    public static void main(String[] a) {
        out.reset();
        bytes(1, "server-id-1".getBytes(StandardCharsets.UTF_8));
        bytes(2, tok());
        tag(3, 0); varint(1799999999123L);
        bytes(4, pub());
        bytes(5, priv());
        bytes(16, "ignored".getBytes(StandardCharsets.UTF_8));
        tag(17, 0); varint(7);
        tag(19, 5); out.write(1); out.write(2); out.write(3); out.write(4);
        tag(20, 1); for (int i=0;i<8;i++) out.write(i);
        bytes(8, "sid-8".getBytes(StandardCharsets.UTF_8));
        WaveRcsPhoneProto.Info i = WaveRcsPhoneProto.parsePhoneData(out.toByteArray());
        if (i == null) throw new AssertionError("parse returned null");
        if (!java.util.Arrays.equals(i.token, tok())) throw new AssertionError("token");

        if (i.expiresAtMs != 1799999999123L) throw new AssertionError("expiry");
        if (!java.util.Arrays.equals(i.publicKey, pub())) throw new AssertionError("pub");
        if (!java.util.Arrays.equals(i.privateKey, priv())) throw new AssertionError("priv");
        if (!"server-id-1".equals(new String(i.serverRegistrationId, StandardCharsets.UTF_8)))
            throw new AssertionError("server id");
        System.out.println("PASS complete Lavbp parse");

        // Binary field 1 is ignored and field 8 supplies the server registration id.
        out.reset();
        bytes(1, new byte[]{0, 1, 2, (byte)0xff});
        bytes(2, tok());
        tag(3, 0); varint(42);
        bytes(8, "sid8".getBytes(StandardCharsets.UTF_8));
        i = WaveRcsPhoneProto.parsePhoneData(out.toByteArray());
        if (i == null || !java.util.Arrays.equals(i.token, tok()) || i.expiresAtMs != 42)
            throw new AssertionError("fallback parse");
        if (!"sid8".equals(new String(i.serverRegistrationId, StandardCharsets.UTF_8)))
            throw new AssertionError("field 8 server id");
        System.out.println("PASS binary field 1 skipped and field 8 decoded");

        // Malformed or truncated input returns null instead of throwing.
        if (WaveRcsPhoneProto.parsePhoneData(new byte[]{0x12, 0x40, 0x01}) != null)
            throw new AssertionError("truncated accepted");
        if (WaveRcsPhoneProto.parsePhoneData(null) != null) throw new AssertionError("null accepted");
        System.out.println("PASS malformed input rejected");
    }
}
'''

d = pathlib.Path(tempfile.mkdtemp(prefix="phone-proto-test-"))
try:
    shutil.copy(SRC, d / "WaveRcsPhoneProto.java")
    (d / "PhoneProtoTest.java").write_text(HARNESS)
    subprocess.run(["javac", "-d", ".", "WaveRcsPhoneProto.java", "PhoneProtoTest.java"], cwd=d, check=True)
    subprocess.run(["java", "-cp", ".", "com.android.mms.wave.PhoneProtoTest"], cwd=d, check=True)
finally:
    shutil.rmtree(d, ignore_errors=True)
