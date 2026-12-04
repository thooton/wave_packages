#!/usr/bin/env python3
"""Exercise the inbox preview worker with fake Android cursors and an inbox adapter."""
import argparse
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
    import java.util.concurrent.CountDownLatch;
    import java.util.concurrent.TimeUnit;
    public class Context {
        public volatile CountDownLatch entered, release;
        public int queries;
        public final Map<String, Long> threads = new HashMap<>();
        public Context getApplicationContext() { return this; }
        public Context getContentResolver() { return this; }
        public Cursor query(Uri uri, String[] columns, String where, String[] args, String sort) {
            queries++;
            if (entered != null) {
                entered.countDown();
                try {
                    if (!release.await(5, TimeUnit.SECONDS)) throw new AssertionError("query not released");
                } catch (InterruptedException e) { throw new AssertionError(e); }
            }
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
    'android.os.Process': '''public class Process {
        public static final int THREAD_PRIORITY_BACKGROUND = 10;
        public static void setThreadPriority(int priority) {}
    }''',
    'android.os.Handler': '''import java.util.*;
    import java.util.concurrent.*;
    public class Handler {
        public static final BlockingQueue<Runnable> tasks = new LinkedBlockingQueue<>();
        public static final Queue<Runnable> delayed = new ArrayDeque<>();
        public Handler(Looper l) {}
        public void post(Runnable r) { tasks.add(r); }
        public void postDelayed(Runnable r, long ms) {
            if (ms <= 0) throw new AssertionError("no quiet period");
            delayed.add(r);
        }
        public void removeCallbacks(Runnable r) { delayed.remove(r); }
        public static void runDelayed() {
            if (delayed.size() != 1) throw new AssertionError("expected one delayed refresh: " + delayed.size());
            delayed.remove().run();
        }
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
        public static int reads;
        public static WaveIMessageDb get(Context c) { return new WaveIMessageDb(); }
        public Cursor inboxReactions() { reads++; return new Cursor(rows); }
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
    import java.util.concurrent.CountDownLatch;
    import java.util.concurrent.TimeUnit;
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
        static void focus(boolean focused) throws Exception {
            // The comparison mode can run the unmodified 1.9.11 implementation too.
            try {
                WaveInboxReactions.class.getMethod("windowFocus", CursorAdapter.class, boolean.class)
                        .invoke(null, adapter, focused);
            } catch (NoSuchMethodException ignored) {}
        }
        static void changed() throws Exception {
            WaveInboxReactions.class.getMethod("dataChanged").invoke(null);
        }
        static void refresh() throws Exception {
            Handler.runDelayed();
            Handler.runNext();
        }
        static void count(int db, int provider) {
            if (db != WaveIMessageDb.reads || provider != row.context.queries) {
                throw new AssertionError("expected " + db + "/" + provider + ", got "
                        + WaveIMessageDb.reads + "/" + row.context.queries + " DB/provider reads");
            }
        }
        static void assertNoWork() {
            if (!Handler.delayed.isEmpty() || !Handler.tasks.isEmpty()) {
                throw new AssertionError("unexpected preview work scheduled");
            }
        }
        static void benchmark(boolean reference) throws Exception {
            // Twelve quick inbox-to-chat opens/backs, including the first cold inbox cursor.
            // On the reference, a newly bound cursor unconditionally submits its worker.
            // Drain the reference after simulating each focus loss to count that work deterministically.
            for (int n = 0; n < 12; n++) {
                adapter.cursor = new Cursor();
                focus(true);
                preview(1, 100, false, (reference && n > 0) ? "Loved \"The message\"" : null);
                focus(false);
                if (reference) Handler.runNext();
                else assertNoWork();
            }
            count(reference ? 12 : 0, reference ? 24 : 0);
            System.out.println("12 quick inbox-to-chat opens: " + WaveIMessageDb.reads + " reaction DB scans / "
                    + row.context.queries + " provider queries (host fixtures, not device latency)");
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
                if (args.length > 0) {
                    benchmark(args[0].equals("reference"));
                    System.exit(0);
                }
                adapter.cursor = new Cursor();
                preview(1, 100, false, null);
                assertNoWork(); // No focus yet.
                focus(true);
                for (int i = 0; i < 20; i++) {
                    adapter.cursor = new Cursor();
                    preview(1, 100, false, null);
                }
                count(0, 0);
                refresh(); // many cursor swaps collapse into one load
                count(1, 2);
                if (adapter.rebinds != 1) throw new AssertionError("inbox didn't rebind");
                preview(1, 100, false, "Loved \"The message\"");
                preview(2, 200, false, "Alex loved \"The message\"");
                preview(3, 100, false, "You loved \"The message\"");
                preview(4, 100, false, null);
                preview(5, 100, false, "You loved a message");
                preview(1, 411, false, null); // newer message
                preview(1, 100, true, null);  // draft preserved
                preview(404, 100, false, null);
                // Back to the inbox: cache is painted immediately and no SQLite rescan is needed.
                focus(false);
                adapter.cursor = new Cursor();
                focus(true);
                preview(1, 100, false, "Loved \"The message\"");
                refresh();
                count(1, 4);
                if (adapter.rebinds != 1) throw new AssertionError("unchanged refresh rebound the inbox");
                // Start validation then leave while the first provider query is in progress.
                row.context.entered = new CountDownLatch(1);
                row.context.release = new CountDownLatch(1);
                adapter.cursor = new Cursor();
                preview(1, 100, false, "Loved \"The message\"");
                Handler.runDelayed();
                if (!row.context.entered.await(5, TimeUnit.SECONDS)) throw new AssertionError("no query");
                focus(false);
                row.context.release.countDown();
                Handler.runNext();
                assertNoWork();
                count(1, 5); // no second batch can run offscreen
                if (adapter.rebinds != 1) throw new AssertionError("rebound offscreen");
                row.context.entered = null;
                // A removed message must not leave a phantom love, even if the DB didn't change.
                row.context.threads.remove("content://mms/1");
                focus(true);
                refresh();
                count(1, 7);
                preview(2, 200, false, null);
                // Writes invalidate even if the stock cursor wasn't replaced yet.
                WaveIMessageDb.rows[2] = new Object[]{"content://sms/1", "someone", 1, 510L, "replacement", 0};
                changed();
                Handler.runNext();
                refresh();
                count(2, 9);
                preview(1, 100, false, null);
                preview(3, 100, false, "You loved \"The message\"");
                // Cached emptiness means no work at all on subsequent read-only inbox changes.
                focus(false);
                WaveIMessageDb.rows = new Object[0][];
                changed();
                assertNoWork();
                focus(true);
                refresh();
                count(3, 9);
                preview(3, 100, false, null);
                adapter.cursor = new Cursor();
                preview(3, 100, false, null);
                assertNoWork();
                System.out.println("PASS: inbox loves coalesce refreshes without losing preview, deletion or replacement behavior");
            } catch (Throwable t) {
                t.printStackTrace();
                System.exit(1);
            }
            System.exit(0); // The Android worker executor stays alive until process exit.
        }
    }''',
}

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--benchmark', action='store_true', help='count queries in a quick-open fixture')
parser.add_argument('--reference-source', type=Path, help='run benchmark against the 1.9.11 Java source')
args = parser.parse_args()
with tempfile.TemporaryDirectory() as work:
    sources = [args.reference_source or ROOT / 'ui/WaveInboxReactions.java']
    for name, stub in STUBS.items():
        package, cls = name.rsplit('.', 1)
        path = Path(work) / f'{cls}.java'
        path.write_text(f'package {package};\n{stub}')
        sources.append(path)
    subprocess.run(['javac', '--release', '8', '-d', work, *sources], check=True)
    mode = ['reference'] if args.reference_source else ['candidate'] if args.benchmark else []
    subprocess.run(['java', '-cp', work, 'com.android.mms.ui.InboxReactionsTest', *mode], check=True, timeout=15)
