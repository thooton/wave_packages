package com.dreamingspanish.xp3.look;

/**
 * Difficulty as the time of evening: 0 is morning gold, the forties are
 * sunset, 100 is deep night. Every row, state and player bar takes its colour
 * here. Colours are 0xAARRGGBB.
 */
public final class Sky {
    /** Below this the sky is light and carries dark ink; from it on, white. */
    static final float DUSK = 41.5f;
    public static final int NIGHT_INK = 0xFFFFFFFF;
    public static final int DAY_INK = 0xFF2B0A1E;

    private static final int[] AT = {0, 12, 24, 34, 40, 43, 52, 60, 68, 76, 86, 100};
    private static final int[] COLOR = {
        0xFFFFE08A, 0xFFFFC765, 0xFFFFA257, 0xFFFB7F5A, 0xFFF0665E, 0xFFB62D69,
        0xFF92287E, 0xFF6D2A90, 0xFF4B2A8D, 0xFF312976, 0xFF1D1F57, 0xFF0D1033,
    };

    private Sky() {}

    public static int color(float difficulty) {
        float d = Math.max(0, Math.min(100, difficulty));
        int i = 1;
        while (d > AT[i]) i++;
        return mix(COLOR[i - 1], COLOR[i], (d - AT[i - 1]) / (AT[i] - AT[i - 1]));
    }

    public static boolean day(float difficulty) {
        return difficulty < DUSK;
    }

    public static int ink(float difficulty) {
        return day(difficulty) ? DAY_INK : NIGHT_INK;
    }

    /**
     * The sky behind a waiting row `steps` further off: paler by day and
     * deeper by night, so its text only gains contrast.
     */
    public static int far(float difficulty, float steps) {
        return day(difficulty)
            ? mix(color(difficulty), 0xFFFFF6E0, Math.min(.5f, .16f + .1f * steps))
            : mix(color(difficulty), 0xFF05061A, Math.min(.5f, .14f + .1f * steps));
    }

    /** From a to b, t from 0 to 1, opaque. */
    public static int mix(int a, int b, float t) {
        return 0xFF000000 | part(a, b, t, 16) | part(a, b, t, 8) | part(a, b, t, 0);
    }

    private static int part(int a, int b, float t, int shift) {
        int x = a >> shift & 0xFF, y = b >> shift & 0xFF;
        return Math.round(x + (y - x) * t) << shift;
    }

    /** WCAG contrast between two opaque colours. */
    static double contrast(int a, int b) {
        double x = luminance(a) + .05, y = luminance(b) + .05;
        return Math.max(x, y) / Math.min(x, y);
    }

    private static double luminance(int c) {
        return .2126 * linear(c >> 16 & 0xFF) + .7152 * linear(c >> 8 & 0xFF) + .0722 * linear(c & 0xFF);
    }

    private static double linear(int v) {
        double s = v / 255.0;
        return s <= .03928 ? s / 12.92 : Math.pow((s + .055) / 1.055, 2.4);
    }
}
