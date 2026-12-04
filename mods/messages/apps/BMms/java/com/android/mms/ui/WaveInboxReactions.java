package com.android.mms.ui;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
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
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Inbox-only previews; nothing is inserted into the SMS/MMS thread or its snippet column. */
public final class WaveInboxReactions {
    private static final String TAG = "WaveInboxReactions";
    private static final int ID_BATCH = 200;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();
    // Main thread only. A new inbox cursor gets a fresh snapshot after any provider change,
    // including the notifyChange from WaveTapbacks.changed for incoming and local tapbacks.
    private static final Map<Cursor, Snapshot> SNAPSHOTS = new WeakHashMap<>();
    // Main thread only. The newest finished load. A new cursor (e.g. the requery when the inbox
    // returns from a conversation) shows these until its own load finishes, so loved rows don't
    // drop back to the stock summary for a moment and then flip to the love again.
    private static Map<Long, Preview> latest = Collections.emptyMap();

    private WaveInboxReactions() {}

    private static final class Snapshot {
        Map<Long, Preview> previews = Collections.emptyMap();
    }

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

    /** Called after stock binds the row so the fallback is already in place. */
    public static void bind(CursorAdapter adapter, Cursor cursor, ConversationListItem row, Conversation conv) {
        Snapshot snapshot = SNAPSHOTS.get(cursor);
        if (snapshot == null) {
            final Snapshot pending = snapshot = new Snapshot();
            pending.previews = latest;
            SNAPSHOTS.put(cursor, pending);
            Context app = row.getContext().getApplicationContext();
            WeakReference<CursorAdapter> owner = new WeakReference<>(adapter);
            WeakReference<Cursor> source = new WeakReference<>(cursor);
            IO.execute(() -> {
                Map<Long, Preview> previews;
                try {
                    previews = load(app);
                } catch (RuntimeException e) {
                    Log.w(TAG, "Couldn't load inbox reactions", e);
                    return;
                }
                MAIN.post(() -> {
                    latest = previews;
                    if (previews.equals(pending.previews)) return; // already on screen
                    pending.previews = previews;
                    CursorAdapter current = owner.get();
                    Cursor expected = source.get();
                    if (current != null && expected != null && current.getCursor() == expected) {
                        current.notifyDataSetChanged();
                    }
                });
            });
        }
        Preview preview = snapshot.previews.get(conv.getThreadId());
        if (preview != null && preview.time >= conv.getDate() && !conv.hasDraft()) {
            WaveInboxUi.applyReaction(row, preview.text, conv.hasUnreadMessages());
        }
    }

    private static Map<Long, Preview> load(Context app) {
        List<Event> events = new ArrayList<>();
        Set<String> smsIds = new LinkedHashSet<>(), mmsIds = new LinkedHashSet<>();
        try (Cursor c = WaveIMessageDb.get(app).inboxReactions()) {
            while (c.moveToNext()) {
                Event event = new Event(c);
                events.add(event);
                if (event.uri.startsWith("content://sms/")) smsIds.add(event.uri.substring(14));
                if (event.uri.startsWith("content://mms/")) mmsIds.add(event.uri.substring(14));
            }
        }
        // Read the live provider so a deleted target can't leave a phantom preview. Batch by
        // transport rather than hitting SQLite and the provider separately for every bound row.
        Map<String, Long> threads = new HashMap<>();
        resolveThreads(app, "content://sms", new ArrayList<>(smsIds), threads);
        resolveThreads(app, "content://mms", new ArrayList<>(mmsIds), threads);
        Set<Long> seenThreads = new LinkedHashSet<>();
        Map<Long, Preview> out = new HashMap<>();
        for (Event event : events) {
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

    private static void resolveThreads(Context app, String base, List<String> ids, Map<String, Long> threads) {
        for (int start = 0; start < ids.size(); start += ID_BATCH) {
            List<String> batch = ids.subList(start, Math.min(ids.size(), start + ID_BATCH));
            String slots = TextUtils.join(",", Collections.nCopies(batch.size(), "?"));
            try (Cursor c = app.getContentResolver().query(Uri.parse(base), new String[]{"_id", "thread_id"},
                    "_id IN (" + slots + ")", batch.toArray(new String[0]), null)) {
                while (c != null && c.moveToNext()) {
                    long thread = c.getLong(1);
                    if (thread > 0) threads.put(base + '/' + c.getLong(0), thread);
                }
            }
        }
    }
}
