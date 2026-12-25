package com.dreamingspanish.xp3;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * What has been watched, how far into each video, and where the feed was
 * left, kept in the `history` preferences.
 */
final class History {

    private static final String PREFS = "history";
    private static final String WATCHED = "watched:";
    private static final String AT = "at:";
    private static final String FEED = "feed";

    private final SharedPreferences prefs;

    History(Context context) {
        prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    boolean watched(String id) {
        return prefs.getBoolean(WATCHED + id, false);
    }

    /** Seconds into the video where it was left, or 0. */
    int position(String id) {
        return prefs.getInt(AT + id, 0);
    }

    /** Where the video was left; near enough the end, it counts as watched. */
    void left(String id, int seconds, int duration) {
        SharedPreferences.Editor edit = prefs.edit();
        if (duration > 0 && seconds >= duration * 0.9) {
            edit.putBoolean(WATCHED + id, true).remove(AT + id);
        } else if (seconds >= 10) {
            edit.putInt(AT + id, seconds);
        } else {
            edit.remove(AT + id);
        }
        edit.apply();
    }

    void finished(String id) {
        prefs.edit().putBoolean(WATCHED + id, true).remove(AT + id).apply();
    }

    /** The difficulty the feed was on when last left, or -1. */
    int feed() {
        return prefs.getInt(FEED, -1);
    }

    void feed(int difficulty) {
        prefs.edit().putInt(FEED, difficulty).apply();
    }
}
