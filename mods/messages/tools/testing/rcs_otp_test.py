#!/usr/bin/env python3
"""Run the real carrier OTP parser (WaveRcsOtpParser) on the host against verification texts
in the forms carriers' RCS servers send (GSMA RCC.14 one-time passwords), and check that
ordinary texts arriving during setup are not mistaken for codes."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'apps/BMms/java/com/android/mms/wave/WaveRcsOtpParser.java'

CHECK = r'''package com.android.mms.wave;
public class CheckOtp {
    static int fails;
    static void eq(String want, String got, String what) {
        if (want == null ? got != null : !want.equals(got)) {
            System.out.println("FAIL " + what + ": want " + want + " got " + got); fails++;
        }
    }
    public static void main(String[] a) {
        WaveRcsOtpParser any = new WaveRcsOtpParser("", 0);
        // T-Mobile US (Jibe-hosted ACS), captured on a real line.
        eq("185376", any.extract("Your Messenger verification code is G-185376"), "tmo");
        // Generic carrier forms.
        eq("482913", any.extract("Your RCS verification code is 482913"), "plain");
        eq("4829", any.extract("RCS: 4829 is your one-time passcode"), "4-digit");
        eq("12345678", any.extract("Chat features code: 12345678. Do not share it."), "8-digit");
        eq("771204", any.extract("RCS : Votre code de vérification est 771204"), "french");
        eq("551023", any.extract("Your RCS OTP is 551023 (valid 10 min). Call 602-718-0316 for help."), "otp before phone");
        // Ignore generic authentication codes, even if they have the Jibe prefix, and ambiguity.
        eq(null, any.extract("Your bank verification code is 123456"), "bank code");
        eq(null, any.extract("Your Google verification code is G-123456"), "Google login code");
        eq(null, any.extract("RCS code: 123456 or 654321"), "ambiguous");
        WaveRcsOtpParser alternatives = new WaveRcsOtpParser("Alpha (\\d{6})|Beta (\\d{6})", 6);
        eq("771204", alternatives.extract("Beta 771204"), "later capture group");
        eq(null, alternatives.extract("Unrelated Alpha 771204"), "carrier template must match entire body");
        // Not codes.
        eq(null, any.extract("Your bill of $45.00 is due 12/20. Reply STOP to opt out"), "bill");
        eq(null, any.extract("Call me at 6027180316 when you can"), "no keyword");
        eq(null, any.extract("Your verification is complete, call 602-718-0316"), "phone only");
        eq(null, any.extract("Your code word is banana"), "no digits");
        eq(null, any.extract(""), "empty");
        eq(null, any.extract(null), "null");
        // Carrier-provided pattern and length from Google's carrier settings win.
        WaveRcsOtpParser pat = new WaveRcsOtpParser("Promo 123456 code! PIN:\\s*(\\d+)", 0);
        eq("9911", pat.extract("Promo 123456 code! PIN: 9911"), "carrier pattern group");
        WaveRcsOtpParser bad = new WaveRcsOtpParser("([", 6);
        eq("123456", bad.extract("RCS code 12 then 123456"), "invalid pattern falls back, length 6");
        WaveRcsOtpParser six = new WaveRcsOtpParser("", 6);
        eq(null, six.extract("Your RCS code is 1234"), "length mismatch");
        if (fails > 0) System.exit(1);
        System.out.println("OK");
    }
}
'''

with tempfile.TemporaryDirectory() as d:
    d = Path(d)
    pkg = d / 'src/com/android/mms/wave'
    pkg.mkdir(parents=True)
    (pkg / 'WaveRcsOtpParser.java').write_text(SRC.read_text())
    (pkg / 'CheckOtp.java').write_text(CHECK)
    out = d / 'out'
    subprocess.run(['javac', '-encoding', 'UTF-8', '-d', str(out)] + [str(p) for p in pkg.glob('*.java')], check=True)
    r = subprocess.run(['java', '-cp', str(out), 'com.android.mms.wave.CheckOtp'], capture_output=True, text=True)
    print(r.stdout.strip())
    if r.returncode != 0:
        raise SystemExit('rcs_otp_test: FAILED')
print('PASS: carrier OTP texts parsed, ordinary texts ignored')
