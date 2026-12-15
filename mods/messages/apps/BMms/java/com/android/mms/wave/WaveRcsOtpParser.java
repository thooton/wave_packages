package com.android.mms.wave;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Finds the one-time password in a carrier RCS verification text (GSMA RCC.14). Pure Java so
 * it can be tested on the host.
 *
 * Order: the carrier's own pattern from Google's carrier settings (RcsFlags__otp_pattern),
 * then Google/Jibe's "G-123456" form, then any 4-8 digit run (or exactly the carrier's OTP
 * length) in a message that reads like a verification text.
 */
final class WaveRcsOtpParser {
    private static final Pattern GOOGLE_STYLE = Pattern.compile("\\bG-(\\d{4,10})\\b");
    private static final Pattern KEYWORDS = Pattern.compile(
            "(?i)(code|verif|one[- ]time|otp|passcode|password|\\bpin\\b)");

    private final Pattern carrierPattern;
    private final Pattern digits;

    WaveRcsOtpParser(String carrierOtpPattern, int otpLength) {
        Pattern p = null;
        if (carrierOtpPattern != null && !carrierOtpPattern.isEmpty()) {
            try { p = Pattern.compile(carrierOtpPattern); } catch (RuntimeException ignored) {}
        }
        carrierPattern = p;
        String len = otpLength >= 4 && otpLength <= 10 ? String.valueOf(otpLength) : "4,8";
        // Not part of a longer number, a phone number ("602-718-0316") or an amount ("$12.50").
        digits = Pattern.compile("(?<![0-9$.,-])([0-9]{" + len + "})(?![0-9]|[.,-][0-9])");
    }

    /** Returns the code (digits only), or null if the text is not a verification message. */
    String extract(String body) {
        if (body == null || body.isEmpty()) return null;
        if (carrierPattern != null) {
            Matcher m = carrierPattern.matcher(body);
            if (m.find()) {
                String g = m.groupCount() >= 1 && m.group(1) != null ? m.group(1) : m.group();
                String d = g.replaceAll("[^0-9]", "");
                if (d.length() >= 4) return d;
            }
        }
        Matcher g = GOOGLE_STYLE.matcher(body);
        if (g.find()) return g.group(1);
        if (!KEYWORDS.matcher(body).find()) return null;
        Matcher d = digits.matcher(body);
        return d.find() ? d.group(1) : null;
    }
}
