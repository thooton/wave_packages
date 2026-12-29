package com.dreamingspanish.xp3.look;

/** Text stays readable on every sky, and the ends and joins are where the design put them. */
public final class SkyTest {
    private SkyTest() {}

    public static void run() {
        for (int d = 0; d <= 100; d++) {
            readable(d, Sky.color(d));
            for (int steps = 0; steps < 5; steps++) readable(d, Sky.far(d, steps));
        }
        check(Sky.color(0) == 0xFFFFE08A && Sky.color(100) == 0xFF0D1033, "ends");
        check(Sky.color(-5) == Sky.color(0) && Sky.color(140) == Sky.color(100), "clamped");
        check(Sky.color(52) == 0xFF92287E, "a stop is its own colour");
        check(Sky.day(41) && !Sky.day(42), "dusk");
        check(Sky.mix(0xFF000000, 0xFFFFFFFF, .5f) == 0xFF808080, "mix");
    }

    private static void readable(int d, int back) {
        double contrast = Sky.contrast(back, Sky.ink(d));
        check(contrast >= 4.5, "contrast " + contrast + " at " + d);
    }

    private static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError("Sky: " + what);
    }
}
