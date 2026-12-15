package com.android.mms.wave;

import android.telephony.PhoneNumberUtils;

import java.util.Locale;

/** Converts a carrier-provided line number without assuming a US numbering plan. */
final class WaveRcsPhoneNumber {
    private WaveRcsPhoneNumber() {}

    static String toE164(String raw, String simCountry) {
        if (raw == null) return "";
        String number = raw.trim();
        if (number.regionMatches(true, 0, "tel:", 0, 4)) {
            number = number.substring(4);
        } else if (number.regionMatches(true, 0, "sip:", 0, 4)
                || number.regionMatches(true, 0, "sips:", 0, 5)) {
            int at = number.indexOf('@');
            int user = number.indexOf(':') + 1;
            if (at <= user || at == number.length() - 1) return "";
            number = number.substring(user, at);
        }
        // Never append extension or IMS URI parameter digits to the phone number.
        int parameter = number.indexOf(';');
        if (parameter >= 0) number = number.substring(0, parameter);
        number = number.trim();
        StringBuilder clean = new StringBuilder(number.length());
        for (int i = 0; i < number.length(); i++) {
            char c = number.charAt(i);
            if ((c == '+' && i == 0) || (c >= '0' && c <= '9')) {
                clean.append(c);
            } else if (!Character.isWhitespace(c) && c != '-' && c != '.' && c != '(' && c != ')') {
                return "";
            }
        }
        if (clean.length() == 0) return "";
        String digits = clean.toString();
        if (digits.charAt(0) == '+') return isE164(digits) ? digits : "";
        if (simCountry == null || simCountry.trim().length() != 2) return "";
        String formatted = PhoneNumberUtils.formatNumberToE164(digits, simCountry.trim().toUpperCase(Locale.ROOT));
        return isE164(formatted) ? formatted : "";
    }

    private static boolean isE164(String value) {
        // E.164 allows up to 15 digits. Require a country code and a subscriber number.
        if (value == null || value.length() < 4 || value.length() > 16 || value.charAt(0) != '+'
                || value.charAt(1) == '0') return false;
        for (int i = 1; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c < '0' || c > '9') return false;
        }
        return true;
    }
}
