package com.android.mms.ui;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import android.widget.CursorAdapter;

import com.android.mms.data.Conversation;
import com.android.mms.transaction.WaveIMessageStore;
import com.android.mms.wave.WaveIMessageDb;
import com.android.mms.wave.imsg.Body;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/** Inbox-only previews; nothing is inserted into the SMS/MMS thread or its snippet column. */
public final class WaveInboxReactions {
    private static final String TAG = "WaveInboxReactions";
    private static final int ID_BATCH = 200;
    // Let the first inbox frame and keypad focus prefetch go first, and collapse cursor bursts.
    private static final long QUIET_MS = 450;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ThreadPoolExecutor IO = new ThreadPoolExecutor(1, 1, 10,
            TimeUnit.SECONDS, new LinkedBlockingQueue<>(), task -> new Thread(() -> {
                Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
                task.run();
            }, "Wave inbox reactions"));

    static { IO.allowCoreThreadTimeOut(true); }

    // The DB source changes independently of the stock inbox cursor (e.g. marking read).
    private static final AtomicInteger DATA_REVISION = new AtomicInteger();
    private static volatile long generation;
    // Main thread only, except focused (a hint used by the DB writer to avoid posting offscreen).
    private static volatile boolean focused;
    private static WeakReference<CursorAdapter> owner = new WeakReference<>(null);
    private static WeakReference<Cursor> requested = new WeakReference<>(null);
    private static Context app;
    private static int requestedRevision = -1;
    private static int noHeartRevision = -1;
    private static boolean running, scheduled;
    private static final Runnable REFRESH = WaveInboxReactions::start;
    private static Map<Long, Preview> latest = Collections.emptyMap();
    // Worker only. Don't join/sort the reaction DB for every stock cursor.
    private static int eventsRevision = -1;
    private static List<Event> cachedEvents;

    private WaveInboxReactions() {}

    private static final class Preview {
        final long time;
        final String text;

        Preview(long time, String text) {
            this.time = time;
            this.text = text;
        }

        @Override public boolean equals(Object o) {
            return o instanceof Preview && ((Preview) o).time == time && ((Preview) o).text.equals(text);
        }

        @Override public int hashCode() {
            return 31 * Long.hashCode(time) + text.hashCode();
        }
    }

    private static final class Event {
        final String uri, sender, text;
        final int kind;
        final long time;
        final boolean group;

        Event(Cursor c) {
            uri = c.getString(0);
            sender = c.getString(1);
            kind = c.getInt(2);
            time = c.getLong(3);
            text = c.getString(4);
            group = c.getInt(5) > 0;
        }
    }

    /** Called by the iMessage DB after writes that can change inbox previews. */
    public static void dataChanged() {
        DATA_REVISION.incrementAndGet();
        if (focused) MAIN.post(WaveInboxReactions::request);
    }

    /** Only the focused inbox may start a refresh; leaving invalidates queued/in-flight work. */
    public static void windowFocus(CursorAdapter adapter, boolean hasFocus) {
        if (adapter == null) return;
        if (hasFocus) {
            owner = new WeakReference<>(adapter);
            focused = true;
            request();
        } else if (owner.get() == adapter) {
            focused = false;
            owner.clear();
            // Keep a completed snapshot, but arrange to retry interrupted work on return.
            if (running || scheduled) requested.clear();
            generation++;
            MAIN.removeCallbacks(REFRESH);
            scheduled = false;
        }
    }

    /** Called after stock binds the row so the fallback is already in place. */
    public static void bind(CursorAdapter adapter, Cursor cursor, ConversationListItem row, Conversation conv) {
        if (app == null) app = row.getContext().getApplicationContext();
        if (owner.get() == adapter) request(cursor);
        Preview preview = latest.get(conv.getThreadId());
        if (preview != null && preview.time >= conv.getDate() && !conv.hasDraft()) {
            WaveInboxUi.applyReaction(row, preview.text, conv.hasUnreadMessages());
        }
    }

    private static void request() {
        CursorAdapter adapter = owner.get();
        if (adapter != null) request(adapter.getCursor());
    }

    private static void request(Cursor cursor) {
        if (app == null) return;
        int revision = DATA_REVISION.get();
        if (cursor == null || revision == noHeartRevision
                || (cursor == requested.get() && revision == requestedRevision)) return;
        requested = new WeakReference<>(cursor);
        requestedRevision = revision;
        generation++;
        schedule();
    }

    private static void schedule() {
        if (scheduled) MAIN.removeCallbacks(REFRESH);
        scheduled = true;
        MAIN.postDelayed(REFRESH, QUIET_MS);
    }

    private static void start() {
        scheduled = false;
        CursorAdapter adapter = owner.get();
        Cursor cursor = requested.get();
        if (running || adapter == null || cursor == null || adapter.getCursor() != cursor) return;
        running = true;
        final long ticket = generation;
        final int revision = requestedRevision;
        final Context context = app;
        IO.execute(() -> {
            Map<Long, Preview> previews = null;
            try {
                if (ticket == generation) previews = load(context, revision, ticket);
            } catch (RuntimeException e) {
                Log.w(TAG, "Couldn't load inbox reactions", e);
            } finally {
                final Map<Long, Preview> result = previews;
                boolean noHearts = eventsRevision == revision && cachedEvents.isEmpty();
                MAIN.post(() -> finish(result, ticket, revision, noHearts));
            }
        });
    }

    private static void finish(Map<Long, Preview> result, long ticket, int revision, boolean noHearts) {
        running = false;
        CursorAdapter adapter = owner.get();
        if (adapter == null) return;
        if (ticket != generation || revision != DATA_REVISION.get()) {
            request();
            // The current request's delay might have elapsed while the previous worker ran.
            if (!scheduled) schedule();
            return;
        }
        Cursor cursor = requested.get();
        if (cursor == null || adapter.getCursor() != cursor) {
            request();
            return;
        }
        if (noHearts) noHeartRevision = revision;
        if (result != null && !result.equals(latest)) {
            latest = result;
            adapter.notifyDataSetChanged();
        }
    }

    private static Map<Long, Preview> load(Context app, int revision, long ticket) {
        if (eventsRevision != revision) {
            List<Event> events = new ArrayList<>();
            boolean hasHeart = false;
            try (Cursor c = WaveIMessageDb.get(app).inboxReactions()) {
                while (ticket == generation && c.moveToNext()) {
                    Event event = new Event(c);
                    events.add(event);
                    hasHeart |= event.kind == Body.REACT_HEART;
                }
            }
            if (ticket != generation) return null;
            cachedEvents = hasHeart ? events : Collections.emptyList();
            eventsRevision = revision;
        }
        // For users with no active love, even a new provider cursor needs no worker I/O.
        if (cachedEvents.isEmpty()) return Collections.emptyMap();
        Set<String> smsIds = new LinkedHashSet<>(), mmsIds = new LinkedHashSet<>();
        for (Event event : cachedEvents) {
            if (ticket != generation) return null;
            if (event.uri.startsWith("content://sms/")) smsIds.add(event.uri.substring(14));
            if (event.uri.startsWith("content://mms/")) mmsIds.add(event.uri.substring(14));
        }
        // Read the live provider so a deleted target can't leave a phantom preview. Batch by
        // transport rather than hitting SQLite and the provider separately for every bound row.
        Map<String, Long> threads = new HashMap<>();
        resolveThreads(app, "content://sms", new ArrayList<>(smsIds), threads, ticket);
        resolveThreads(app, "content://mms", new ArrayList<>(mmsIds), threads, ticket);
        Set<Long> seenThreads = new LinkedHashSet<>();
        Map<Long, Preview> out = new HashMap<>();
        for (Event event : cachedEvents) {
            if (ticket != generation) return null;
            Long thread = threads.get(event.uri);
            if (thread == null || !seenThreads.add(thread) || event.kind != Body.REACT_HEART) continue;
            String who = WaveIMessageDb.ME.equals(event.sender) ? "You"
                    : event.group ? WaveIMessageStore.displayName(app, event.sender) : null;
            String text = WaveIMessageStore.snippet(event.text == null ? "" : event.text.replace('\r', ' '), 60);
            String verb = who == null ? "Loved" : who + " loved";
            out.put(thread, new Preview(event.time, verb + (text.isEmpty() ? " a message" : " \"" + text + "\"")));
        }
        return out;
    }

    private static void resolveThreads(Context app, String base, List<String> ids, Map<String, Long> threads,
                                       long ticket) {
        for (int start = 0; start < ids.size(); start += ID_BATCH) {
            if (ticket != generation) return;
            List<String> batch = ids.subList(start, Math.min(ids.size(), start + ID_BATCH));
            String slots = TextUtils.join(",", Collections.nCopies(batch.size(), "?"));
            try (Cursor c = app.getContentResolver().query(Uri.parse(base), new String[]{"_id", "thread_id"},
                    "_id IN (" + slots + ")", batch.toArray(new String[0]), null)) {
                while (ticket == generation && c != null && c.moveToNext()) {
                    long thread = c.getLong(1);
                    if (thread > 0) threads.put(base + '/' + c.getLong(0), thread);
                }
            }
        }
    }
}
