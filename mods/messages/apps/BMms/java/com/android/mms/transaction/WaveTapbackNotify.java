package com.android.mms.transaction;

import android.app.NotificationManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Process;
import android.service.notification.StatusBarNotification;
import android.telephony.SubscriptionManager;
import android.text.TextUtils;
import android.util.Log;

import com.android.mms.MmsApp;
import com.android.mms.wave.WaveMmConfig;
import com.android.mms.wave.WaveMmDb;
import com.android.mms.wave.mm.Body;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.SortedSet;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/**
 * FEAT(imessage), FIX(tapback notify): "Loved “see you at 5”" from Alex, as iPhones notify when
 * someone reacts to one of your messages, shown as a normal text message notification.
 *
 * Before 1.9.7 this posted its own notification with the stock {@code stat_notify_sms} icon, which on
 * the XP3800 is a smiley in a speech bubble, and without what the stock notification has (popup alert,
 * avatar, ringtone, reply, external display). Now an unseen reaction is one more entry in the stock
 * notification: {@code MessagingNotification.blockingUpdateNewMessageIndicator} calls
 * {@link #addNotificationInfos} next to its unseen SMS and MMS, so the stock code builds, sounds and
 * clears it like an incoming text from that person in that conversation.
 *
 * An entry stays until its conversation is opened ({@code setCurrentlyDisplayedThreadId} hook),
 * everything is marked seen ({@code Conversation.markAllConversationsAsSeen}: the inbox is opened or
 * the notification dismissed), or the reaction is taken back. Entries are kept in shared preferences
 * so a later refresh in a new process still shows them.
 */
public final class WaveTapbackNotify {
    private static final String TAG = "WaveMm";
    /** The tag reaction notifications were posted with before 1.9.7. */
    private static final String LEGACY_TAG = "WaveIMsg";
    private static final String PREFS = "wave_tapback_notify";
    private static final String KEY = "pending";
    private static final int MAX = 20;
    private static final int LEGACY_ID_BASE = 0x57410000;
    /** setCurrentlyDisplayedThreadId's "no conversation" values are 0 and below. */
    private static final long THREAD_NONE = -2L;

    private static final class Pending {
        String key;      // apple message id | reactor | kind
        long threadId;
        String address;  // the reactor, as the notification's sender
        String text;     // Loved “see you at 5”
        long when;
    }

    // Publish a new list on mutation. A null snapshot means the persisted entries have not
    // been loaded; the display hook must not load them (or take the writer's lock) on main.
    private static volatile List<Pending> sPending;
    private static final ThreadPoolExecutor SEEN = new ThreadPoolExecutor(1, 1, 10,
            TimeUnit.SECONDS, new LinkedBlockingQueue<>(), task -> new Thread(() -> {
                Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
                task.run();
            }, "Wave tapback seen"));

    static { SEEN.allowCoreThreadTimeOut(true); }

    private WaveTapbackNotify() {}

    /** Someone else reacted to one of my messages ({@code enable == true}) or took a reaction back. */
    static void reaction(Context c, WaveMmDb.Msg msg, Body body) {
        try {
            String key = key(msg.appleId, body);
            if (!body.enable) {
                long tid = remove(c, key);
                if (tid != 0) MessagingNotification.blockingUpdateNewMessageIndicator(c, THREAD_NONE, false);
                return;
            }
            long tid = threadId(c, msg.uri);
            if (tid <= 0) return;
            Pending p = new Pending();
            p.key = key;
            p.threadId = tid;
            p.address = WaveMmConfig.stripHandlePrefix(body.sender);
            if (TextUtils.isEmpty(p.address)) p.address = body.sender == null ? "" : body.sender;
            p.text = text(body.reaction, body.emoji, msg.text);
            p.when = System.currentTimeMillis();
            add(c, p);
            Log.i(TAG, "tapback notification for thread " + tid);
            MessagingNotification.blockingUpdateNewMessageIndicator(c, tid, false);
            // Already reading that conversation: the stock code only played the in-conversation
            // sound, as for a text, and there is nothing left to notify.
            if (tid == MessagingNotification.getCurrentlyDisplayedThreadId()) remove(c, key);
        } catch (Throwable t) {
            Log.w(TAG, "tapback notification", t);
        }
    }

    /** Hook at the end of MessagingNotification's unseen SMS/MMS collection. */
    static void addNotificationInfos(Context c, Set<Long> threads, SortedSet<Object> infos) {
        try {
            List<Pending> list = load(c);
            if (list.isEmpty()) return;
            int sub = SubscriptionManager.getDefaultSmsSubscriptionId();
            for (Pending p : list) {
                long when = p.when;
                // The stock set is ordered by time and drops equal times.
                for (int i = 0; i < 8; i++, when--) {
                    Object info = MessagingNotification.wave_reactionInfo(c, p.address, p.text, p.threadId, sub, when);
                    if (info == null || infos.add(info)) break;
                }
                threads.add(p.threadId);
            }
        } catch (Throwable t) {
            Log.w(TAG, "tapback notification infos", t);
        }
    }

    /** Hook in MessagingNotification.setCurrentlyDisplayedThreadId: the conversation is on screen. */
    static void threadShown(long threadId) {
        if (threadId <= 0) return;
        List<Pending> list = sPending;
        if (list != null && !hasThread(list, threadId)) return;
        Context c = MmsApp.getApplication();
        if (c == null) return;
        SEEN.execute(() -> {
            try {
                if (removeThread(c, threadId)) {
                    MessagingNotification.blockingUpdateNewMessageIndicator(c, THREAD_NONE, false);
                }
            } catch (Throwable t) {
                Log.w(TAG, "tapback notification seen", t);
            }
        });
    }

    private static boolean hasThread(List<Pending> list, long threadId) {
        for (int i = 0, n = list.size(); i < n; i++) {
            if (list.get(i).threadId == threadId) return true;
        }
        return false;
    }

    /** Hook in Conversation.markAllConversationsAsSeen (inbox opened, notification dismissed). */
    public static void markAllSeen(Context c) {
        try {
            clear(c);
            // Reaction notifications posted before 1.9.7 (tag WaveIMsg, ids 0x5741xxxx).
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            for (StatusBarNotification n : nm.getActiveNotifications()) {
                if (LEGACY_TAG.equals(n.getTag()) && (n.getId() & 0xFFFF0000) == LEGACY_ID_BASE) {
                    nm.cancel(LEGACY_TAG, n.getId());
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "tapback notification clear", t);
        }
    }

    // -----------------------------------------------------------------------------------------

    static String text(int kind, String emoji, String target) {
        String quoted = target == null || target.trim().isEmpty() ? "your message"
                : "\u201C" + WaveMmStore.snippet(target, 60) + "\u201D";
        return verb(kind, emoji) + " " + quoted;
    }

    private static String verb(int kind, String emoji) {
        switch (kind) {
            case Body.REACT_HEART: return "Loved";
            case Body.REACT_LIKE: return "Liked";
            case Body.REACT_DISLIKE: return "Disliked";
            case Body.REACT_LAUGH: return "Laughed at";
            case Body.REACT_EMPHASIZE: return "Emphasized";
            case Body.REACT_QUESTION: return "Questioned";
            case Body.REACT_STICKER: return "Put a sticker on";
            default: return "Reacted " + (emoji == null ? "" : emoji + " ") + "to";
        }
    }

    private static String key(String appleId, Body body) {
        return field(appleId + "|" + (body.sender == null ? "" : body.sender.toLowerCase()) + "|" + body.reaction
                + (body.reaction == Body.REACT_EMOJI && body.emoji != null ? body.emoji : ""));
    }

    /** Entries are stored one per line: key, thread, address, time, text, separated by tabs. */
    private static synchronized List<Pending> load(Context c) {
        if (sPending != null) return sPending;
        List<Pending> list = new ArrayList<>();
        try {
            String s = prefs(c).getString(KEY, null);
            if (s != null) {
                for (String line : s.split("\n")) {
                    String[] f = line.split("\t", 5);
                    if (f.length < 5) continue;
                    Pending p = new Pending();
                    p.key = f[0];
                    p.threadId = Long.parseLong(f[1]);
                    p.address = f[2];
                    p.when = Long.parseLong(f[3]);
                    p.text = f[4];
                    list.add(p);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "tapback notification load", t);
        }
        sPending = list;
        return list;
    }

    // Called with the class monitor held. Never mutate a published list or its entries.
    private static void save(Context c, List<Pending> list) {
        sPending = list;
        try {
            StringBuilder sb = new StringBuilder();
            for (Pending p : list) {
                if (sb.length() > 0) sb.append('\n');
                sb.append(field(p.key)).append('\t').append(p.threadId).append('\t').append(field(p.address))
                        .append('\t').append(p.when).append('\t').append(field(p.text));
            }
            SharedPreferences.Editor e = prefs(c).edit();
            if (sb.length() == 0) e.remove(KEY); else e.putString(KEY, sb.toString());
            e.apply();
        } catch (Throwable t) {
            Log.w(TAG, "tapback notification save", t);
        }
    }

    private static String field(String s) {
        return s == null ? "" : s.replace('\t', ' ').replace('\n', ' ').replace('\r', ' ');
    }

    private static synchronized void add(Context c, Pending p) {
        List<Pending> list = new ArrayList<>(load(c));
        removeKey(list, p.key);
        list.add(p);
        while (list.size() > MAX) list.remove(0);
        save(c, list);
    }

    /** Returns the removed entry's thread, or 0. */
    private static synchronized long remove(Context c, String key) {
        List<Pending> list = new ArrayList<>(load(c));
        long tid = removeKey(list, key);
        if (tid != 0) save(c, list);
        return tid;
    }

    private static long removeKey(List<Pending> list, String key) {
        long tid = 0;
        for (Iterator<Pending> it = list.iterator(); it.hasNext(); ) {
            Pending p = it.next();
            if (p.key.equals(key)) {
                tid = p.threadId;
                it.remove();
            }
        }
        return tid;
    }

    private static synchronized boolean removeThread(Context c, long tid) {
        List<Pending> list = load(c);
        if (!hasThread(list, tid)) return false;
        list = new ArrayList<>(list);
        for (Iterator<Pending> it = list.iterator(); it.hasNext(); ) {
            if (it.next().threadId == tid) it.remove();
        }
        save(c, list);
        return true;
    }

    private static synchronized void clear(Context c) {
        if (!load(c).isEmpty()) save(c, Collections.emptyList());
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static long threadId(Context c, Uri uri) {
        try {
            Cursor cur = c.getContentResolver().query(uri, new String[]{"thread_id"}, null, null, null);
            if (cur == null) return -1;
            try {
                return cur.moveToFirst() ? cur.getLong(0) : -1;
            } finally {
                cur.close();
            }
        } catch (Throwable t) {
            return -1;
        }
    }
}
