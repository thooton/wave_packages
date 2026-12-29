package com.dreamingspanish.xp3;

import android.content.Context;
import android.content.Intent;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Fixture;
import com.dreamingspanish.xp3.catalog.Video;

/**
 * The one catalog the screens share: Dreaming Spanish's free videos, or with
 * `am start ... --es fixture stream|page|unavailable|offline` made-up ones
 * (stream: public sample; page: sign-in with no web viewer; unavailable:
 * no media; offline: every request fails).
 */
final class Source {

    static final String EXTRA_FIXTURE = "fixture";
    /** A short public test stream the fixture plays: Apple's basic bipbop HLS (TS, H.264 and AAC). */
    static final String SAMPLE_STREAM =
        "https://devstreaming-cdn.apple.com/videos/streaming/examples/bipbop_4x3/bipbop_4x3_variant.m3u8";

    private static Catalog live;
    private static Fixture fixture;
    private static String fixtureMode;

    private Source() {}

    /** The catalog for this launch; a fixture launch stays a fixture until the app is started again plainly. */
    static synchronized Catalog get(Context context, Intent intent) {
        String mode = intent == null ? null : intent.getStringExtra(EXTRA_FIXTURE);
        if (mode != null) {
            if (fixture == null || !mode.equals(fixtureMode)) {
                boolean signIn = "page".equals(mode);
                fixture = new Fixture(signIn || "unavailable".equals(mode) ? null : SAMPLE_STREAM, signIn);
                fixture.offline = "offline".equals(mode);
                fixtureMode = mode;
            }
            return fixture;
        }
        if (fixtureMode != null) return fixture;
        if (live == null) live = Catalog.live(context.getApplicationContext().getNoBackupFilesDir(), BuildConfig.PLAYBACK_TRIAL);
        return live;
    }

    /**
     * The video being opened. The catalog only plays the very videos it
     * listed, so the player is handed the object rather than a copy.
     */
    private static Video opened;

    static synchronized void open(Video video) {
        opened = video;
    }

    static synchronized Video opened() {
        return opened;
    }

    /** Whether the screens are showing made-up videos (passed on to the player). */
    static synchronized String fixtureMode() {
        return fixtureMode;
    }
}
