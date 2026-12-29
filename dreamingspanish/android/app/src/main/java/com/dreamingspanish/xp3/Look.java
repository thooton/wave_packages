package com.dreamingspanish.xp3;

import java.util.Locale;

/** Words the feed and the player share. */
final class Look {

    private Look() {}

    /** "9:44", or "1:02:05" for an hour or more. */
    static String time(int seconds) {
        if (seconds < 0) seconds = 0;
        int h = seconds / 3600;
        int m = seconds / 60 % 60;
        int s = seconds % 60;
        return h > 0 ? String.format(Locale.US, "%d:%02d:%02d", h, m, s)
            : String.format(Locale.US, "%d:%02d", m, s);
    }

    /** "Superbeginner" for "superbeginner"; null stays null. */
    static String level(String level) {
        if (level == null || level.isEmpty()) return null;
        return Character.toUpperCase(level.charAt(0)) + level.substring(1).toLowerCase(Locale.US);
    }
}
