#!/usr/bin/env python3
"""Verify RCS line parsing and delegation to Android's SIM-region numbering plan."""
from pathlib import Path
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parents[2] / 'apps/BMms/java/com/android/mms/wave/WaveRcsPhoneNumber.java'
ANDROID = '''package android.telephony;
public final class PhoneNumberUtils {
    public static String formatNumberToE164(String digits, String region) {
        switch (region + ":" + digits) {
            case "US:2025550123": return "+12025550123";
            case "GB:02079460958": return "+442079460958";
            case "FR:0612345678": return "+33612345678";
            case "DE:00442079460958": return "+442079460958";
            default: return null;
        }
    }
}
'''
TEST = '''package com.android.mms.wave;
public final class RcsPhoneNumberTest {
    static void check(String raw, String region, String want) {
        String actual = WaveRcsPhoneNumber.toE164(raw, region);
        if (!want.equals(actual)) throw new AssertionError(raw + " -> " + actual + ", expected " + want);
    }
    public static void main(String[] args) {
        check("(202) 555-0123", "us", "+12025550123");
        check("020 7946 0958", "GB", "+442079460958");
        check("06.12.34.56.78", " fr ", "+33612345678");
        check("0044 20 7946 0958", "de", "+442079460958");
        check("tel:+44 (20) 7946-0958;ext=20", "US", "+442079460958");
        check("sIp:+44-20-7946-0958@ims.mnc010.mcc234.example.invalid;user=phone", null, "+442079460958");
        check("020 7946 0958", null, "");
        check("sip:account1@example.invalid", "GB", "");
        check("+0442079460958", "GB", "");
        check("+1202555012345678", "GB", "");
        check("+1+2025550123", "US", "");
    }
}
'''
with tempfile.TemporaryDirectory(prefix='rcs-phone-number-') as tmp:
    stub = Path(tmp) / 'PhoneNumberUtils.java'
    test = Path(tmp) / 'RcsPhoneNumberTest.java'
    stub.write_text(ANDROID)
    test.write_text(TEST)
    subprocess.run(['javac', '-d', tmp, str(SOURCE), str(stub), str(test)], check=True)
    subprocess.run(['java', '-cp', tmp, 'com.android.mms.wave.RcsPhoneNumberTest'], check=True)
print('PASS: ACS line numbers use SIM country, accept global URIs and reject ambiguous local numbers')
