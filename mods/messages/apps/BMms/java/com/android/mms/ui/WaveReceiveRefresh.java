package com.android.mms.ui;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.database.DatabaseUtils;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import java.util.WeakHashMap;

/** Keeps provider invalidations from repeatedly rebuilding the visible list on receipt. */
public final class WaveReceiveRefresh {
    // The provider publishes overlapping notifications for one write. Batch a frame's worth
    // without pushing the deadline back on each callback (a burst must still refresh).
    private static final long BATCH_MS = 16;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final WeakHashMap<Activity, WaveReceiveRefresh> STARTED = new WeakHashMap<>();

    private Runnable pending;

    private WaveReceiveRefresh() {}

    // The activities also query directly on start, so changes while stopped need no replay.
    public static void start(Activity activity) {
        stop(activity);
        STARTED.put(activity, new WaveReceiveRefresh());
    }

    public static void stop(Activity activity) {
        WaveReceiveRefresh state = STARTED.remove(activity);
        if (state != null && state.pending != null) {
            MAIN.removeCallbacks(state.pending);
            state.pending = null;
        }
    }

    /** Called only by the main-thread cursor observers, not direct user/lifecycle queries. */
    public static void schedule(Activity activity, Runnable refresh) {
        WaveReceiveRefresh state = STARTED.get(activity);
        if (state == null || state.pending != null) return;
        state.pending = () -> {
            state.pending = null;
            if (!activity.isFinishing()) refresh.run();
        };
        MAIN.postDelayed(state.pending, BATCH_MS);
    }

    /** Update atomically only if the latest attachment label really changed. */
    public static void updateAttachmentInfo(ContentResolver resolver, Uri thread, ContentValues values) {
        String info = values.getAsString("attachment_info");
        // Stock's threads update respects the selection but ignores selectionArgs. Use the
        // platform's SQL literal quoting for labels that can include user-supplied MMS text.
        String selection = null;
        if (info == null) selection = "attachment_info IS NOT NULL";
        else if (info.indexOf('\0') < 0) {
            selection = "attachment_info IS NOT " + DatabaseUtils.sqlEscapeString(info);
        }
        // An embedded NUL cannot be represented as an SQL text literal. The bound value
        // can still be stored by SQLiteDatabase.update; keep the original write in that case.
        resolver.update(thread, values, selection, null);
    }
}
