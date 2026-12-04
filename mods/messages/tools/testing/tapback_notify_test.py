#!/usr/bin/env python3
"""Reactions to my iMessages join the stock text message notification (no own smiley notification)."""
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "apps/BMms/java/com/android/mms"
SOURCE = JAVA / "transaction/WaveTapbackNotify.java"
SMALI = ROOT / "apps/BMms/apktool/smali/com/android/mms"

STUBS = {
    "android/content/Context.java": """
package android.content;
public class Context {
    public static final String NOTIFICATION_SERVICE = "notification";
    public static final int MODE_PRIVATE = 0;
    public final SharedPreferences prefs = new SharedPreferences();
    public final ContentResolver resolver = new ContentResolver();
    public final android.app.NotificationManager nm = new android.app.NotificationManager();
    public Context getApplicationContext() { return this; }
    public SharedPreferences getSharedPreferences(String name, int mode) { return prefs; }
    public ContentResolver getContentResolver() { return resolver; }
    public Object getSystemService(String name) { return nm; }
}
""",
    "android/content/SharedPreferences.java": """
package android.content;
import java.util.HashMap;
import java.util.Map;
public class SharedPreferences {
    public final Map<String, String> values = new HashMap<>();
    public Thread readOn;
    public String getString(String k, String d) { readOn = Thread.currentThread(); return values.getOrDefault(k, d); }
    public Editor edit() { return new Editor(); }
    public class Editor {
        public Editor putString(String k, String v) { values.put(k, v); return this; }
        public Editor remove(String k) { values.remove(k); return this; }
        public void apply() {}
    }
}
""",
    "android/content/ContentResolver.java": """
package android.content;
import android.database.Cursor;
import android.net.Uri;
public class ContentResolver {
    public long threadId = 7;
    public Cursor query(Uri u, String[] p, String s, String[] a, String o) { return new Cursor(threadId); }
}
""",
    "android/database/Cursor.java": """
package android.database;
public class Cursor {
    private final long v;
    public Cursor(long v) { this.v = v; }
    public boolean moveToFirst() { return true; }
    public long getLong(int i) { return v; }
    public void close() {}
}
""",
    "android/net/Uri.java": """
package android.net;
public class Uri {
    private final String s;
    private Uri(String s) { this.s = s; }
    public static Uri parse(String s) { return new Uri(s); }
    public String toString() { return s; }
}
""",
    "android/os/Process.java": """
package android.os;
public class Process {
    public static final int THREAD_PRIORITY_BACKGROUND = 10;
    public static Thread background;
    public static void setThreadPriority(int priority) {
        if (priority != THREAD_PRIORITY_BACKGROUND) throw new AssertionError("not background priority");
        background = Thread.currentThread();
    }
}
""",
    "android/app/NotificationManager.java": """
package android.app;
import android.service.notification.StatusBarNotification;
import java.util.ArrayList;
import java.util.List;
public class NotificationManager {
    public final List<StatusBarNotification> active = new ArrayList<>();
    public StatusBarNotification[] getActiveNotifications() { return active.toArray(new StatusBarNotification[0]); }
    public void cancel(String tag, int id) {
        for (int i = active.size() - 1; i >= 0; i--) {
            StatusBarNotification n = active.get(i);
            if (n.getId() == id && tag.equals(n.getTag())) active.remove(i);
        }
    }
}
""",
    "android/service/notification/StatusBarNotification.java": """
package android.service.notification;
public class StatusBarNotification {
    private final String tag; private final int id;
    public StatusBarNotification(String tag, int id) { this.tag = tag; this.id = id; }
    public String getTag() { return tag; }
    public int getId() { return id; }
}
""",
    "android/telephony/SubscriptionManager.java": """
package android.telephony;
public class SubscriptionManager {
    public static int getDefaultSmsSubscriptionId() { return 1; }
}
""",
    "android/text/TextUtils.java": """
package android.text;
public class TextUtils {
    public static boolean isEmpty(CharSequence s) { return s == null || s.length() == 0; }
}
""",
    "android/util/Log.java": """
package android.util;
public class Log {
    public static int i(String t, String m) { return 0; }
    public static int w(String t, String m, Throwable e) { throw new AssertionError(m, e); }
}
""",
    "com/android/mms/MmsApp.java": """
package com.android.mms;
public class MmsApp extends android.content.Context {
    public static MmsApp app;
    public static MmsApp getApplication() { return app; }
}
""",
    "com/android/mms/wave/WaveIMessageConfig.java": """
package com.android.mms.wave;
public class WaveIMessageConfig {
    public static String stripHandlePrefix(String h) {
        if (h == null) return null;
        String s = h.trim();
        int i = s.indexOf(':');
        return i >= 0 ? s.substring(i + 1) : s;
    }
}
""",
    "com/android/mms/wave/WaveIMessageDb.java": """
package com.android.mms.wave;
public class WaveIMessageDb {
    public static final String ME = "me";
    public static class Msg {
        public String appleId; public android.net.Uri uri; public String sender; public String text;
    }
}
""",
    "com/android/mms/wave/imsg/Body.java": """
package com.android.mms.wave.imsg;
public class Body {
    public static final int REACT_HEART = 0, REACT_LIKE = 1, REACT_DISLIKE = 2, REACT_LAUGH = 3,
            REACT_EMPHASIZE = 4, REACT_QUESTION = 5, REACT_EMOJI = 6, REACT_STICKER = 7;
    public String sender; public int reaction; public String emoji; public boolean enable;
}
""",
    "com/android/mms/transaction/WaveIMessageStore.java": """
package com.android.mms.transaction;
class WaveIMessageStore {
    static String snippet(String s, int max) {
        String one = s.replace('\\n', ' ').trim();
        return one.length() <= max ? one : one.substring(0, max - 1).trim() + "\\u2026";
    }
}
""",
    # The stock notification: rebuilt from the unseen set on every update.
    "com/android/mms/transaction/MessagingNotification.java": """
package com.android.mms.transaction;
import android.content.Context;
import java.util.*;
public class MessagingNotification {
    static final class Info {
        final String address, text; final long threadId, when;
        Info(String a, String t, long tid, long w) { address = a; text = t; threadId = tid; when = w; }
    }
    static long displayed = -2;
    static List<Info> shown = new ArrayList<>();   // what the stock notification lists
    static List<Long> updates = new ArrayList<>(); // newMsgThreadId of each update
    static boolean inConversationSound;
    public static long getCurrentlyDisplayedThreadId() { return displayed; }
    static Object wave_reactionInfo(Context c, String a, String t, long tid, int sub, long when) {
        if (sub != 1) throw new AssertionError("subscription");
        return new Info(a, t, tid, when);
    }
    public static void setCurrentlyDisplayedThreadId(long tid) {
        displayed = tid;
        WaveTapbackNotify.threadShown(tid);
    }
    public static void blockingUpdateNewMessageIndicator(Context c, long tid, boolean z) {
        updates.add(tid);
        TreeSet<Object> set = new TreeSet<>(new Comparator<Object>() {
            public int compare(Object a, Object b) { return Long.signum(((Info) b).when - ((Info) a).when); }
        });
        Set<Long> threads = new HashSet<>();
        WaveTapbackNotify.addNotificationInfos(c, threads, set);
        inConversationSound = tid > 0 && tid == displayed && threads.contains(tid);
        if (inConversationSound) return;
        shown = new ArrayList<>();
        for (Object o : set) shown.add((Info) o);
    }
}
""",
    "com/android/mms/transaction/TapbackNotifyTest.java": """
package com.android.mms.transaction;
import android.content.Context;
import android.net.Uri;
import android.service.notification.StatusBarNotification;
import com.android.mms.MmsApp;
import com.android.mms.wave.WaveIMessageDb;
import com.android.mms.wave.imsg.Body;
import java.lang.reflect.Field;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
public class TapbackNotifyTest {
    static void check(boolean c, String label) { if (!c) throw new AssertionError(label); }

    static WaveIMessageDb.Msg mine(String id, String text) {
        WaveIMessageDb.Msg m = new WaveIMessageDb.Msg();
        m.appleId = id; m.uri = Uri.parse("content://sms/1"); m.sender = WaveIMessageDb.ME; m.text = text;
        return m;
    }

    static Body love(String sender, boolean enable) {
        Body b = new Body();
        b.sender = sender; b.reaction = Body.REACT_HEART; b.enable = enable;
        return b;
    }

    static void restart() throws Exception {
        Field f = WaveTapbackNotify.class.getDeclaredField("sPending");
        f.setAccessible(true);
        f.set(null, null);
    }

    static ThreadPoolExecutor seenWorker() throws Exception {
        Field f = WaveTapbackNotify.class.getDeclaredField("SEEN");
        f.setAccessible(true);
        return (ThreadPoolExecutor) f.get(null);
    }

    static void waitForSeen(ThreadPoolExecutor worker) throws Exception {
        // The one-worker queue is FIFO, so this also publishes the results of threadShown.
        worker.submit(() -> {}).get(3, TimeUnit.SECONDS);
    }

    public static void main(String[] args) throws Exception {
        ThreadPoolExecutor worker = seenWorker();
        try {
            exercise(worker);
        } finally {
            worker.shutdownNow();
        }
    }

    static void exercise(ThreadPoolExecutor worker) throws Exception {
        MmsApp c = new MmsApp();
        MmsApp.app = c;

        // From the inbox, pending state is already loaded. Opening an ordinary conversation
        // should do no reaction work at all, not even queue a background task that finds nothing.
        WaveTapbackNotify.markAllSeen(c);
        long tasks = worker.getTaskCount();
        MessagingNotification.setCurrentlyDisplayedThreadId(7);
        check(worker.getTaskCount() == tasks, "no cleanup worker when there are no pending reactions");
        check(MessagingNotification.updates.isEmpty(), "no notification rebuild on ordinary open");
        MessagingNotification.setCurrentlyDisplayedThreadId(-2);

        // A love on my message is one more entry in the stock notification, with sound.
        WaveTapbackNotify.reaction(c, mine("g1", "see you at 5"), love("tel:+12025550123", true));
        check(MessagingNotification.updates.equals(java.util.Arrays.asList(7L)), "stock update for the thread");
        check(MessagingNotification.shown.size() == 1, "one notification entry");
        MessagingNotification.Info i = MessagingNotification.shown.get(0);
        check("+12025550123".equals(i.address), "sender is the reactor: " + i.address);
        check("Loved \\u201Csee you at 5\\u201D".equals(i.text), "text: " + i.text);
        check(i.threadId == 7, "thread");

        // Kept across a process restart; a second reaction at the same moment is not dropped.
        restart();
        c.resolver.threadId = 8;
        Body like = love("mailto:alex@example.test", true);
        like.reaction = Body.REACT_LIKE;
        WaveTapbackNotify.reaction(c, mine("g2", ""), like);
        check(MessagingNotification.shown.size() == 2, "both reactions listed after restart");
        check("Liked your message".equals(MessagingNotification.shown.get(0).text), "empty text");
        check("alex@example.test".equals(MessagingNotification.shown.get(0).address), "email reactor");

        // Taking a reaction back removes it, silently.
        MessagingNotification.updates.clear();
        Body unlike = love("mailto:alex@example.test", false);
        unlike.reaction = Body.REACT_LIKE;
        WaveTapbackNotify.reaction(c, mine("g2", ""), unlike);
        check(MessagingNotification.updates.equals(java.util.Arrays.asList(-2L)), "silent refresh");
        check(MessagingNotification.shown.size() == 1, "taken back");

        // A pending reaction in another thread does not trigger cleanup on open either.
        tasks = worker.getTaskCount();
        MessagingNotification.setCurrentlyDisplayedThreadId(8);
        check(worker.getTaskCount() == tasks, "no cleanup worker for a different thread");
        check(MessagingNotification.shown.size() == 1, "other thread still unseen");

        // Opening straight from a notification in a cold process still clears persisted entries.
        restart();
        c.prefs.readOn = null;
        MessagingNotification.setCurrentlyDisplayedThreadId(7);
        waitForSeen(worker);
        check(c.prefs.readOn != null && c.prefs.readOn == android.os.Process.background,
                "cold preferences read only on the background-priority worker");
        check(MessagingNotification.shown.isEmpty(), "seen when the cold conversation opens");
        tasks = worker.getTaskCount();
        MessagingNotification.setCurrentlyDisplayedThreadId(7);
        check(worker.getTaskCount() == tasks, "no repeated cleanup once the thread is seen");

        // While reading the conversation: only the in-conversation sound, nothing left behind.
        c.resolver.threadId = 7;
        WaveTapbackNotify.reaction(c, mine("g3", "hi"), love("tel:+12025550123", true));
        check(MessagingNotification.inConversationSound, "in-conversation sound");
        MessagingNotification.setCurrentlyDisplayedThreadId(-2);
        MessagingNotification.blockingUpdateNewMessageIndicator(c, -2, false);
        check(MessagingNotification.shown.isEmpty(), "nothing pending after reading it");

        // Inbox opened / notification dismissed: all seen, and old own notifications go away.
        WaveTapbackNotify.reaction(c, mine("g4", "hi"), love("tel:+12025550123", true));
        c.nm.active.add(new StatusBarNotification("WaveIMsg", 0x57410000 + 0x1234));
        c.nm.active.add(new StatusBarNotification("WaveIMsg", 1));
        WaveTapbackNotify.markAllSeen(c);
        MessagingNotification.blockingUpdateNewMessageIndicator(c, -2, false);
        check(MessagingNotification.shown.isEmpty(), "all seen");
        check(c.nm.active.size() == 1 && c.nm.active.get(0).getId() == 1, "legacy reaction notification cancelled");
        restart();
        MessagingNotification.blockingUpdateNewMessageIndicator(c, -2, false);
        check(MessagingNotification.shown.isEmpty(), "cleared state persisted");
        System.out.println("PASS: tapbacks notify through the stock text message notification");
    }
}
""",
}


def check_hooks():
    """The smali hooks that route reactions into the stock notification."""
    mn = (SMALI / "transaction/MessagingNotification.smali").read_text()
    t = "Lcom/android/mms/transaction/WaveTapbackNotify;"
    collect = re.search(r"addSmsNotificationInfos\(Landroid/content/Context;Ljava/util/Set;Ljava/util/SortedSet;\)V\n"
                        r"\n    # FIX\(tapback notify\)[^\n]*\n    invoke-static \{p0, v2, v1\}, "
                        + re.escape(t) + r"->addNotificationInfos", mn)
    assert collect, "addNotificationInfos hook after the unseen SMS collection"
    setter = mn.split(".method public static setCurrentlyDisplayedThreadId(J)V", 1)[1].split(".end method", 1)[0]
    assert re.search(r"monitor-exit v0\n\n    # PERF\(tapback notify\)[^\n]*\n"
                     r"    invoke-static \{p0, p1\}, " + re.escape(t) + r"->threadShown\(J\)V", setter), (
        "threadShown must run after the displayed thread is published and the monitor is released")
    assert ".method static wave_reactionInfo(" in mn, "NotificationInfo bridge"
    seen = (SMALI / "data/Conversation$5.smali").read_text()
    assert (t + "->markAllSeen(Landroid/content/Context;)V") in seen, "markAllConversationsAsSeen hook"
    src = SOURCE.read_text()
    for gone in ("getIdentifier(", "android.R.drawable", "Notification.Builder", ".notify("):
        assert gone not in src, "own notification still built: " + gone


if __name__ == "__main__":
    check_hooks()
    with tempfile.TemporaryDirectory() as work:
        tmp = Path(work)
        sources = [str(SOURCE)]
        for name, text in STUBS.items():
            file = tmp / "src" / name
            file.parent.mkdir(parents=True, exist_ok=True)
            file.write_text(text)
            sources.append(str(file))
        subprocess.run(["javac", "-nowarn", "--release", "8", "-d", work, *sources], check=True)
        subprocess.run(["java", "-cp", work, "com.android.mms.transaction.TapbackNotifyTest"], check=True)
