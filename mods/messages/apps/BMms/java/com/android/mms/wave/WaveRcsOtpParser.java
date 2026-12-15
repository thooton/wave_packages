package com.android.mms.wave;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Finds the one-time password in a carrier RCS verification text (GSMA RCC.14). Pure Java so
 * it can be tested on the host.
 *
 * Only accept a full carrier template or an explicit RCS verification message. Never forward
 * an unrelated login, banking, or generic Google verification code to the ACS.
 */
final class WaveRcsOtpParser {
    private static final Pattern GOOGLE_STYLE = Pattern.compile(
            "Your\\s+(?:Messenger|Messages by Google)\\s+verification code is\\s+G-([0-9]{4,10})[.!]?");
    private static final Pattern RCS_CONTEXT = Pattern.compile("(?i)\\b(?:RCS|chat features)\\b");
    private static final Pattern KEYWORDS = Pattern.compile(
            "(?i)\\b(?:code|verification|one[- ]time|otp|passcode|pin)\\b");
    private final int otpLength;

    private final Pattern carrierPattern;
    private final Pattern digits;

    WaveRcsOtpParser(String carrierOtpPattern, int otpLength) {
        Pattern p = null;
        if (carrierOtpPattern != null && !carrierOtpPattern.isEmpty()) {
            try { p = Pattern.compile(carrierOtpPattern); } catch (RuntimeException ignored) {}
        }
        carrierPattern = p;
        this.otpLength = otpLength >= 4 && otpLength <= 10 ? otpLength : 0;
        String len = this.otpLength != 0 ? String.valueOf(this.otpLength) : "4,8";
        // Not part of a longer number, a phone number ("602-718-0316") or an amount ("$12.50").
        digits = Pattern.compile("(?<![0-9$.,-])([0-9]{" + len + "})(?![0-9]|[.,-][0-9])");
    }

    /** Returns the code (digits only), or null if the text is not a verification message. */
    String extract(String body) {
        if (body == null || body.length() > 1024) return null;
        body = body.trim();
        if (body.isEmpty()) return null;
        Matcher google = GOOGLE_STYLE.matcher(body);
        if (google.matches() && validCode(google.group(1))) return google.group(1);
        if (carrierPattern != null) {
            Matcher m = carrierPattern.matcher(body);
            if (m.matches()) {
                for (int i = 1; i <= m.groupCount(); i++) {
                    if (validCode(m.group(i))) return m.group(i);
                }
            }
        }
        if (!RCS_CONTEXT.matcher(body).find() || !KEYWORDS.matcher(body).find()) return null;
        Matcher d = digits.matcher(body);
        if (!d.find()) return null;
        String code = d.group(1);
        return d.find() ? null : code;
    }

    private boolean validCode(String s) {
        if (s == null || s.length() < 4 || s.length() > 10
                || (otpLength != 0 && s.length() != otpLength)) return false;
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) < '0' || s.charAt(i) > '9') return false;
        }
        return true;
    }
}
