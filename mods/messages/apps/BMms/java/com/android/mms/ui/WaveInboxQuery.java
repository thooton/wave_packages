package com.android.mms.ui;

import android.content.AsyncQueryHandler;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.preference.PreferenceManager;
import android.util.Log;

import com.android.mms.data.Conversation;
import com.android.mms.data.RecipientIdCache;

import java.util.WeakHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/**
 * Starts the main inbox thread-list query (token 0x6a5) at the top of ConversationList.onCreate()
 * before setContentView(), and harvests the completed cursor synchronously at the end of
 * ConversationList.onResume() before WindowManager.addView() schedules an empty first frame.
 */
public final class WaveInboxQuery {
    private static final String TAG = "WaveInboxQuery";
    private static final int TOKEN_MAIN_INBOX = 0x6a5;
    private static final int TOKEN_UNREAD_COUNT = 0x6a6;
    private static final int TOKEN_NOTIFICATION_THREADS = 0x6a7;
    private static final long HARVEST_WAIT_MS = 50L;
    /** About 6-7 rows are visible on 240x320; 8 covers the first frame with minimal work. */
    private static final int PREFETCH_ROWS = 8;

    private static final String SEL_NON_EMPTY =
            "(EXISTS (SELECT 1 FROM sms WHERE sms.thread_id=threads._id)"
            + " OR _id IN (SELECT DISTINCT thread_id FROM pdu WHERE thread_id NOT NULL))";
    private static final String SEL_SPLIT = "notification=0 and " + SEL_NON_EMPTY;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService EXEC = Executors.newSingleThreadExecutor(
            new ThreadFactory() {
                @Override
                public Thread newThread(final Runnable r) {
                    Thread t = new Thread(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                android.os.Process.setThreadPriority(
                                        android.os.Process.THREAD_PRIORITY_MORE_FAVORABLE);
                            } catch (Throwable ignored) {}
                            r.run();
                        }
                    }, "wave-inbox-query");
                    t.setDaemon(true);
                    t.setPriority(Thread.MAX_PRIORITY - 1);
                    return t;
                }
            });

    private static final class Pending {
        Future<Cursor> future;
        boolean consumedByStartAsync;
        boolean skipFirstInvalidate = true;
        boolean delivered;
        volatile boolean cancelled;
    }

    private static final WeakHashMap<ConversationList, Pending> PENDING = new WeakHashMap<>();
    private static final WeakHashMap<ConversationList, Boolean> DEFERRED = new WeakHashMap<>();

    private WaveInboxQuery() {}

    /** Launch the 0x6a5 inbox query right inside ConversationList.onCreate() before setContentView(). */
    public static void startEarly(final ConversationList act) {
        if (act == null || !"com.android.mms.ui.ConversationList".equals(act.getClass().getName())) {
            return;
        }
        cancelExisting(act);
        final Context app = act.getApplicationContext();
        SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(app);
        boolean split = sp.getBoolean("pref_key_seperate_notification_msg", true);
        final String selection = split ? SEL_SPLIT : SEL_NON_EMPTY;

        final Pending p = new Pending();
        PENDING.put(act, p);
        // Resolve Conversation static fields on the main thread so Conversation.<clinit>
        // (which constructs a Handler) always runs on a Looper thread.
        final android.net.Uri queryUri = Conversation.sAllThreadsUri;
        final String[] projection = Conversation.ALL_THREADS_PROJECTION;
        final String sortOrder = Conversation.DEFAULT_SORT_ORDER;
        p.future = EXEC.submit(new Callable<Cursor>() {
            @Override
            public Cursor call() {
                if (p.cancelled) return null;
                Cursor c = null;
                try {
                    c = app.getContentResolver().query(
                            queryUri,
                            projection,
                            selection,
                            null,
                            sortOrder);
                    if (c != null) {
                        c.getCount(); // force CursorWindow fill off-main
                        prefetchVisibleRecipients(c);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "early inbox query failed", t);
                    if (c != null) {
                        try { c.close(); } catch (Throwable ignored) {}
                        c = null;
                    }
                }
                if (p.cancelled) {
                    if (c != null) {
                        try { c.close(); } catch (Throwable ignored) {}
                    }
                    return null;
                }
                final Cursor ready = c;
                Message msg = Message.obtain(MAIN, new Runnable() {
                    @Override
                    public void run() {
                        deliverOnMain(act, p, ready);
                    }
                });
                msg.setAsynchronous(true);
                MAIN.sendMessage(msg);
                return ready;
            }
        });
    }

    /** On initial cold ConversationList.onStart(), keep the fresh Contact cache just warmed. */
    public static boolean consumeFirstStartSkipInvalidate(ConversationList act) {
        if (act == null) return false;
        Pending p = PENDING.get(act);
        if (p != null && p.skipFirstInvalidate) {
            p.skipFirstInvalidate = false;
            return true;
        }
        return false;
    }

    /** Called in startAsyncQuery(): returns true once so onStart() skips duplicating the 0x6a5 query. */
    public static boolean consumeEarly(ConversationList act) {
        if (act == null) return false;
        Pending p = PENDING.get(act);
        if (p == null || p.cancelled) return false;
        if (p.consumedByStartAsync) {
            // A refresh came in after the early query had been adopted. Do not let the
            // older snapshot overwrite the fresh query (or run its secondary queries twice).
            cancelExisting(act);
            DEFERRED.remove(act);
            return false;
        }
        p.consumedByStartAsync = true;
        return true;
    }

    /** Called at the very end of ConversationList.onResume() before WindowManager.addView(). */
    public static void harvest(ConversationList act) {
        if (act == null) return;
        Pending p = PENDING.get(act);
        if (p == null || p.delivered || p.cancelled || p.future == null) return;
        try {
            Cursor c = p.future.get(HARVEST_WAIT_MS, TimeUnit.MILLISECONDS);
            deliverOnMain(act, p, c);
        } catch (TimeoutException ignored) {
            // Async main message will deliver immediately on completion (even across VSync barrier).
        } catch (Throwable t) {
            Log.w(TAG, "harvest failed", t);
        }
    }

    /**
     * Resolve the first visible rows' canonical recipient addresses in one batched indexed query
     * so main-thread binds don't issue one provider IPC per row. Kept tight (no ICU time format
     * here — WaveTimeFormat is warmed in parallel on the WavePhoneSnapshot worker) so cursor
     * handoff stays inside harvest()'s window before frame 1.
     */
    private static void prefetchVisibleRecipients(Cursor c) {
        try {
            int rows = Math.min(c.getCount(), PREFETCH_ROWS);
            if (rows <= 0) return;
            int recipCol = c.getColumnIndex("recipient_ids");
            if (recipCol < 0) return;
            StringBuilder ids = null;
            for (int i = 0; i < rows && c.moveToPosition(i); i++) {
                String r = c.getString(recipCol);
                if (r != null && !r.isEmpty()) {
                    if (ids == null) ids = new StringBuilder(rows * 4);
                    else ids.append(' ');
                    ids.append(r);
                }
            }
            if (ids != null) {
                // One indexed IN(...) query for cache misses only; a warm cache costs no IPC.
                RecipientIdCache.getAddresses(ids.toString());
            }
        } catch (Throwable ignored) {
            // e.g. RecipientIdCache not initialised yet: binds take the stock path.
        } finally {
            try { c.moveToPosition(-1); } catch (Throwable ignored) {}
        }
    }

    /**
     * Called from startAsyncQuery() when the early 0x6a5 query is in flight: the notification
     * thread list (0x6a7) and unread count (0x6a6) queries wait for the inbox cursor instead of
     * competing with it in the provider.
     */
    public static void deferSecondary(ConversationList act) {
        if (act == null) return;
        DEFERRED.put(act, Boolean.TRUE);
    }

    /** Called from the 0x6a5 onQueryComplete after changeCursor(). */
    public static void runDeferredSecondary(ConversationList act, AsyncQueryHandler handler) {
        if (act == null || handler == null || DEFERRED.remove(act) == null) return;
        try {
            SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(act);
            if (sp.getBoolean("pref_key_seperate_notification_msg", true)) {
                Conversation.startQuery(handler, TOKEN_NOTIFICATION_THREADS, "notification=1 and " + SEL_NON_EMPTY);
            }
            Conversation.startQuery(handler, TOKEN_UNREAD_COUNT, "read=0 and " + SEL_NON_EMPTY);
        } catch (Throwable t) {
            Log.w(TAG, "deferred inbox queries failed", t);
        }
    }

    private static void deliverOnMain(ConversationList act, Pending p, Cursor c) {
        if (p.delivered) return;
        p.delivered = true;
        if (PENDING.get(act) == p) PENDING.remove(act);
        if (p.cancelled || act.isFinishing() || act.isDestroyed()) {
            if (c != null) {
                try { c.close(); } catch (Throwable ignored) {}
            }
            return;
        }
        if (c == null) {
            // A failed speculative query is not an empty inbox. Retry through the regular
            // query handler if onStart had skipped that query in favor of this one.
            DEFERRED.remove(act);
            if (p.consumedByStartAsync) act.startAsyncQuery();
            return;
        }
        act.waveDeliverInboxQuery(TOKEN_MAIN_INBOX, null, c);
    }

    private static void cancelExisting(ConversationList act) {
        Pending old = PENDING.remove(act);
        if (old != null) {
            old.cancelled = true;
            if (!old.delivered && old.future != null && old.future.isDone()) {
                old.delivered = true;
                try {
                    Cursor c = old.future.get();
                    if (c != null) c.close();
                } catch (Throwable ignored) {}
            }
        }
    }
}
