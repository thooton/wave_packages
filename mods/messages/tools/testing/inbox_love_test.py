#!/usr/bin/env python3
"""Exercise the inbox preview worker with fake Android cursors and an inbox adapter."""
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2] / 'apps/BMms/java/com/android/mms'

STUBS = {
    'android.database.Cursor': '''public class Cursor implements AutoCloseable {
        private final Object[][] rows;
        private int index = -1;
        public Cursor(Object[]... rows) { this.rows = rows; }
        public boolean moveToNext() { return ++index < rows.length; }
        public String getString(int i) { return (String) rows[index][i]; }
        public int getInt(int i) { return ((Number) rows[index][i]).intValue(); }
        public long getLong(int i) { return ((Number) rows[index][i]).longValue(); }
        public void close() {}
    }''',
    'android.content.Context': '''import android.database.Cursor;
    import android.net.Uri;
    import java.util.*;
    public class Context {
        public final Map<String, Long> threads = new HashMap<>();
        public Context getApplicationContext() { return this; }
        public Context getContentResolver() { return this; }
        public Cursor query(Uri uri, String[] columns, String where, String[] args, String sort) {
            List<Object[]> rows = new ArrayList<>();
            for (String id : args) {
                Long thread = threads.get(uri.value + "/" + id);
                if (thread != null) rows.add(new Object[]{Long.valueOf(id), thread});
            }
            return new Cursor(rows.toArray(new Object[0][]));
        }
    }''',
    'android.net.Uri': '''public class Uri {
        public String value;
        public static Uri parse(String value) { Uri u = new Uri(); u.value = value; return u; }
    }''',
    'android.os.Looper': '''public class Looper {
        public static Looper getMainLooper() { return new Looper(); }
    }''',
    'android.os.Handler': '''import java.util.concurrent.*;
    public class Handler {
        public static final BlockingQueue<Runnable> tasks = new LinkedBlockingQueue<>();
        public Handler(Looper l) {}
        public void post(Runnable r) { tasks.add(r); }
        public static void runNext() throws Exception {
            Runnable task = tasks.poll(5, TimeUnit.SECONDS);
            if (task == null) throw new AssertionError("preview not posted");
            task.run();
        }
    }''',
    'android.text.TextUtils': '''public class TextUtils {
        public static String join(String sep, Iterable<? extends CharSequence> values) {
            return String.join(sep, values);
        }
    }''',
    'android.util.Log': '''public class Log {
        public static void w(String tag, String msg, Throwable t) { throw new AssertionError(msg, t); }
    }''',
    'android.widget.CursorAdapter': '''import android.database.Cursor;
    public class CursorAdapter {
        public Cursor cursor;
        public int rebinds;
        public Cursor getCursor() { return cursor; }
        public void notifyDataSetChanged() { rebinds++; }
    }''',
    'com.android.mms.data.Conversation': '''public class Conversation {
        public final long threadId, date;
        public boolean draft;
        public Conversation(long threadId, long date) { this.threadId = threadId; this.date = date; }
        public long getThreadId() { return threadId; }
        public long getDate() { return date; }
        public boolean hasDraft() { return draft; }
        public boolean hasUnreadMessages() { return false; }
    }''',
    'com.android.mms.transaction.WaveIMessageStore': '''import android.content.Context;
    public class WaveIMessageStore {
        public static String displayName(Context c, String who) { return "Alex"; }
        public static String snippet(String s, int max) { return s.replace('\\n', ' ').trim(); }
    }''',
    'com.android.mms.wave.WaveIMessageDb': '''import android.content.Context;
    import android.database.Cursor;
    public class WaveIMessageDb {
        public static final String ME = "me";
        public static Object[][] rows;
        public static WaveIMessageDb get(Context c) { return new WaveIMessageDb(); }
        public Cursor inboxReactions() { return new Cursor(rows); }
    }''',
    'com.android.mms.wave.imsg.Body': '''public class Body {
        public static final int REACT_HEART = 0;
    }''',
    'com.android.mms.ui.ConversationListItem': '''import android.content.Context;
    public class ConversationListItem {
        public final Context context = new Context();
        public String preview;
        public Context getContext() { return context; }
    }''',
    'com.android.mms.ui.WaveInboxUi': '''public class WaveInboxUi {
        static void applyReaction(ConversationListItem row, String text, boolean unread) { row.preview = text; }
    }''',
    'com.android.mms.ui.InboxReactionsTest': r'''import android.database.Cursor;
    import android.os.Handler;
    import android.widget.CursorAdapter;
    import com.android.mms.data.Conversation;
    import com.android.mms.wave.WaveIMessageDb;
    import java.util.Objects;
    public class InboxReactionsTest {
        static final CursorAdapter adapter = new CursorAdapter();
        static final ConversationListItem row = new ConversationListItem();
        static void preview(long threadId, long date, boolean draft, String expected) {
            row.preview = null;  // Stock binds its own snippet before the reaction hook.
            Conversation conv = new Conversation(threadId, date);
            conv.draft = draft;
            WaveInboxReactions.bind(adapter, adapter.cursor, row, conv);
            if (!Objects.equals(expected, row.preview)) throw new AssertionError(expected + " != " + row.preview);
        }
        public static void main(String[] args) throws Exception {
            try {
                for (int i = 1; i <= 6; i++) {
                    row.context.threads.put("content://sms/" + i, (long) i);
                }
                row.context.threads.put("content://mms/1", 2L);  // ID collides with an SMS in a different thread.
                WaveIMessageDb.rows = new Object[][]{
                    {"content://sms/404", "someone", 0, 500L, "deleted", 0},
                    {"content://mms/1", "someone", 0, 420L, "The message", 4},
                    {"content://sms/1", "someone", 0, 410L, "The message", 0},
                    {"content://sms/3", "me", 0, 400L, "The message", 4},
                    {"content://sms/4", "someone", 1, 390L, "not a love", 0},
                    {"content://sms/4", "me", 0, 380L, "older love", 0},
                    {"content://sms/5", "me", 0, 370L, null, 0},
                };
                adapter.cursor = new Cursor();
                preview(1, 100, false, null);  // worker hasn't finished
                Handler.runNext();
                if (adapter.rebinds != 1) throw new AssertionError("inbox didn't rebind");
                preview(1, 100, false, "Loved \"The message\"");
                preview(2, 200, false, "Alex loved \"The message\"");
                preview(3, 100, false, "You loved \"The message\"");
                preview(4, 100, false, null);
                preview(5, 100, false, "You loved a message");
                preview(1, 411, false, null); // newer message
                preview(1, 100, true, null);  // draft preserved
                preview(404, 100, false, null);
                // Back from a conversation: the inbox requeries, and the new cursor shows the
                // loves at once instead of the stock summary until its worker finishes.
                adapter.cursor = new Cursor();
                preview(1, 100, false, "Loved \"The message\"");
                preview(3, 100, false, "You loved \"The message\"");
                Handler.runNext();
                if (adapter.rebinds != 1) throw new AssertionError("unchanged reload rebound the inbox");
                preview(1, 100, false, "Loved \"The message\"");
                // The other way around: a newer reaction replaces the love once the reload lands.
                WaveIMessageDb.rows[2] = new Object[]{"content://sms/1", "someone", 1, 510L, "replacement", 0};
                adapter.cursor = new Cursor();
                preview(1, 100, false, "Loved \"The message\"");  // previous load until the new one finishes
                Handler.runNext();
                if (adapter.rebinds != 2) throw new AssertionError("changed reload didn't rebind");
                preview(1, 100, false, null);  // replacement reaction, not a stale love
                preview(3, 100, false, "You loved \"The message\"");
                // Removing every love still clears the previews.
                WaveIMessageDb.rows = new Object[0][];
                adapter.cursor = new Cursor();
                preview(3, 100, false, "You loved \"The message\"");
                Handler.runNext();
                if (adapter.rebinds != 3) throw new AssertionError("emptied reload didn't rebind");
                preview(3, 100, false, null);
                adapter.cursor = new Cursor();
                preview(3, 100, false, null);
                Handler.runNext();
                if (adapter.rebinds != 3) throw new AssertionError("empty reload rebound the inbox");
                System.out.println("PASS: inbox love previews select and quote the latest live reaction");
            } catch (Throwable t) {
                t.printStackTrace();
                System.exit(1);
            }
            System.exit(0); // The Android worker executor stays alive until process exit.
        }
    }''',
}

with tempfile.TemporaryDirectory() as work:
    sources = [ROOT / 'ui/WaveInboxReactions.java']
    for name, stub in STUBS.items():
        package, cls = name.rsplit('.', 1)
        path = Path(work) / f'{cls}.java'
        path.write_text(f'package {package};\n{stub}')
        sources.append(path)
    subprocess.run(['javac', '--release', '8', '-d', work, *sources], check=True)
    subprocess.run(['java', '-cp', work, 'com.android.mms.ui.InboxReactionsTest'], check=True, timeout=15)
