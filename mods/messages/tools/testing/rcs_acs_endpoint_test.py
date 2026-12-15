#!/usr/bin/env python3
"""Test ACS destinations without opening sockets or exposing any real identifiers."""
from pathlib import Path
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parents[2] / 'apps/BMms/java/com/android/mms/wave/WaveRcsAcsEndpoint.java'
HARNESS = '''package com.android.mms.wave;
import java.io.IOException;
public final class EndpointTest {
    static void eq(String want, String got) {
        if (!want.equals(got)) throw new AssertionError(want + " != " + got);
    }
    static void reject(String value) throws Exception {
        try { WaveRcsAcsEndpoint.https(value); }
        catch (IOException e) { return; }
        throw new AssertionError("invalid endpoint accepted");
    }
    public static void main(String[] args) throws Exception {
        eq("https://acs.example.invalid:443/config?provider=1",
                WaveRcsAcsEndpoint.https("http://acs.example.invalid:443/config?provider=1"));
        eq("https://acs.example.invalid/config", WaveRcsAcsEndpoint.https("acs.example.invalid/config"));
        eq("acs.example.invalid", WaveRcsAcsEndpoint.hostForLog("https://acs.example.invalid?q=private"));
        eq("unknown", WaveRcsAcsEndpoint.hostForLog("https://username:private@acs.example.invalid/"));
        reject(null);
        reject("   ");
        reject("https://acs.example.invalid/#fragment");
        reject("https://username:private@acs.example.invalid/");
        reject("https://acs.example.invalid:65536/");
        reject("https://acs.example.invalid:0/");
        reject("ftp://acs.example.invalid/config");
    }
}'''
with tempfile.TemporaryDirectory(prefix='acs-endpoint-') as tmp:
    test = Path(tmp) / 'EndpointTest.java'
    test.write_text(HARNESS)
    subprocess.run(['javac', '-d', tmp, str(SOURCE), str(test)], check=True)
    subprocess.run(['java', '-cp', tmp, 'com.android.mms.wave.EndpointTest'], check=True)
print('PASS: ACS requires a known HTTPS endpoint, preserves carrier paths, and logs only the host')
