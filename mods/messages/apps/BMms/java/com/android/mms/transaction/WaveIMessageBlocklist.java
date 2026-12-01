package com.android.mms.transaction;

import android.content.Context;
import android.provider.BlockedNumberContract;
import android.util.Log;

import java.util.regex.Pattern;

/** Checks the same blocked numbers the user manages in the Phone app. */
final class WaveIMessageBlocklist {
    private static final Pattern PHONE_NUMBER = Pattern.compile("\\+?[0-9(). -]*[0-9][0-9(). -]*");

    private WaveIMessageBlocklist() {}

    /** Call on the inbox worker. Don't cache results: the list can change while Messages runs. */
    static boolean isBlocked(Context c, String sender) {
        if (sender == null) return false;
        String number = sender.trim();
        if (number.regionMatches(true, 0, "tel:", 0, 4)) number = number.substring(4).trim();
        if (!PHONE_NUMBER.matcher(number).matches()) return false; // Not an email or other handle.
        try {
            // Let Android match both the original number and its E.164 form.
            return BlockedNumberContract.isBlocked(c, number);
        } catch (RuntimeException e) {
            // On users/builds without provider access, don't break ordinary delivery.
            Log.w("WaveIMsg", "Couldn't check blocked numbers: " + e.getClass().getSimpleName());
            return false;
        }
    }
}
