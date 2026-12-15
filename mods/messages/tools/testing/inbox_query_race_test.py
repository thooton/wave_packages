#!/usr/bin/env python3
"""Run the actual early inbox query helper with a controllable provider and main queue."""
from pathlib import Path
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parents[2] / 'apps/BMms/java/com/android/mms/ui/WaveInboxQuery.java'
STUBS = {
    'android/net/Uri.java': 'package android.net; public class Uri {}',
    'android/database/Cursor.java': '''package android.database;
        public interface Cursor {
            int getCount(); int getColumnIndex(String name); boolean moveToPosition(int pos);
            String getString(int col); void close();
        }''',
    'android/content/Context.java': '''package android.content;
        public class Context {
            public Context getApplicationContext() { return this; }
            public ContentResolver getContentResolver() { return new ContentResolver(); }
        }''',
    'android/content/ContentResolver.java': '''package android.content;
        public class ContentResolver {
            public static java.util.function.Supplier<android.database.Cursor> next;
            public android.database.Cursor query(android.net.Uri u, String[] p, String s, String[] a, String o) {
                return next.get();
            }
        }''',
    'android/content/AsyncQueryHandler.java': 'package android.content; public class AsyncQueryHandler {}',
    'android/content/SharedPreferences.java': '''package android.content;
        public interface SharedPreferences { boolean getBoolean(String key, boolean defaultValue); }''',
    'android/preference/PreferenceManager.java': '''package android.preference;
        public class PreferenceManager {
            public static android.content.SharedPreferences getDefaultSharedPreferences(android.content.Context c) {
                return (k,d) -> d;
            }
        }''',
    'android/os/Looper.java': '''package android.os;
        public class Looper { public static Looper getMainLooper() { return new Looper(); } }''',
    'android/os/Message.java': '''package android.os;
        public class Message {
            Runnable run;
            public static Message obtain(Handler h, Runnable r) { Message m = new Message(); m.run = r; return m; }
            public void setAsynchronous(boolean b) {}
        }''',
    'android/os/Handler.java': '''package android.os;
        public class Handler {
            public static final java.util.concurrent.BlockingQueue<Runnable> queue = new java.util.concurrent.LinkedBlockingQueue<>();
            public Handler(Looper l) {}
            public boolean sendMessage(Message m) { queue.add(m.run); return true; }
        }''',
    'android/os/Process.java': '''package android.os;
        public class Process { public static final int THREAD_PRIORITY_MORE_FAVORABLE = -1;
            public static void setThreadPriority(int p) {} }''',
    'android/util/Log.java': '''package android.util;
        public class Log { public static int w(String t, String s, Throwable e) { return 0; } }''',
    'com/android/mms/data/Conversation.java': '''package com.android.mms.data;
        public class Conversation {
            public static final android.net.Uri sAllThreadsUri = new android.net.Uri();
            public static final String[] ALL_THREADS_PROJECTION = {};
            public static final String DEFAULT_SORT_ORDER = "date";
            public static void startQuery(android.content.AsyncQueryHandler h, int token, String s) {}
        }''',
    'com/android/mms/data/RecipientIdCache.java': '''package com.android.mms.data;
        public class RecipientIdCache { public static void getAddresses(String ids) {} }''',
    'com/android/mms/ui/ConversationList.java': '''package com.android.mms.ui;
        public class ConversationList extends android.content.Context {
            int restarts, delivered;
            public boolean isFinishing() { return false; }
            public boolean isDestroyed() { return false; }
            public void startAsyncQuery() { if (!WaveInboxQuery.consumeEarly(this)) restarts++; }
            public void waveDeliverInboxQuery(int token, Object cookie, android.database.Cursor c) { delivered++; }
        }''',
    'com/android/mms/ui/CheckQuery.java': '''package com.android.mms.ui;
        import android.content.ContentResolver;
        import android.database.Cursor;
        import android.os.Handler;
        import java.util.concurrent.TimeUnit;
        public class CheckQuery {
            static class Row implements Cursor {
                int closed;
                public int getCount() { return 0; }
                public int getColumnIndex(String n) { return -1; }
                public boolean moveToPosition(int p) { return false; }
                public String getString(int col) { return null; }
                public void close() { closed++; }
            }
            static Runnable callback() throws InterruptedException {
                Runnable r = Handler.queue.poll(3, TimeUnit.SECONDS);
                if (r == null) throw new AssertionError("early query didn't finish");
                return r;
            }
            public static void main(String[] args) throws Exception {
                ConversationList inbox = new ConversationList();
                ContentResolver.next = () -> null;
                WaveInboxQuery.startEarly(inbox);
                inbox.startAsyncQuery();
                assert inbox.restarts == 0;
                callback().run();
                assert inbox.restarts == 1 && inbox.delivered == 0 : "null is not an empty inbox";

                Row old = new Row();
                ContentResolver.next = () -> old;
                WaveInboxQuery.startEarly(inbox);
                inbox.startAsyncQuery();
                Runnable deliverOld = callback();
                inbox.startAsyncQuery(); // A newer provider refresh arrives before the callback.
                deliverOld.run();
                assert inbox.restarts == 2 && inbox.delivered == 0;
                assert old.closed == 1 : "superseded cursor must close exactly once";

                Row good = new Row();
                ContentResolver.next = () -> good;
                WaveInboxQuery.startEarly(inbox);
                inbox.startAsyncQuery();
                WaveInboxQuery.harvest(inbox);
                callback().run();
                assert inbox.delivered == 1 && good.closed == 0;
            }
        }''',
}

with tempfile.TemporaryDirectory(prefix='inbox-query-') as temp:
    root = Path(temp)
    for name, content in STUBS.items():
        f = root / name
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(content)
    subprocess.run(['javac', '-d', temp, *map(str, root.rglob('*.java')), str(SOURCE)], check=True)
    subprocess.run(['java', '-ea', '-cp', temp, 'com.android.mms.ui.CheckQuery'], check=True)
print('PASS: early inbox query falls back on failure and cannot overwrite a newer refresh')
