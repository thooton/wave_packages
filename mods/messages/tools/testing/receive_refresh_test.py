#!/usr/bin/env python3
"""Exercise the shipped refresh helper with a fake main queue and real SQLite."""
from pathlib import Path
import sqlite3
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
HELPER = ROOT / 'apps/BMms/java/com/android/mms/ui/WaveReceiveRefresh.java'

STUBS = {
    'android.app.Activity': 'public class Activity { public boolean isFinishing() { return false; } }',
    'android.net.Uri': 'public class Uri {}',
    'android.os.Looper': 'public class Looper { public static Looper getMainLooper() { return new Looper(); } }',
    'android.os.Handler': '''import java.util.ArrayDeque;
public class Handler {
    public static final ArrayDeque<Runnable> queue = new ArrayDeque<>();
    public Handler(Looper looper) {}
    public boolean postDelayed(Runnable run, long delay) {
        if (delay <= 0 || delay > 32) throw new AssertionError("refresh must not wait more than two frames");
        return queue.offer(run);
    }
    public void removeCallbacks(Runnable run) { queue.remove(run); }
}''',
    'android.content.ContentValues': '''public class ContentValues {
    private final String value;
    public ContentValues(String value) { this.value = value; }
    public String getAsString(String key) {
        if (!key.equals("attachment_info")) throw new AssertionError(key);
        return value;
    }
}''',
    'android.content.ContentResolver': '''import android.net.Uri;
public class ContentResolver {
    public int update(Uri uri, ContentValues values, String where, String[] args) {
        if (args != null) throw new AssertionError("stock provider ignores selectionArgs");
        System.out.println(where);
        return 0;
    }
}''',
    'android.database.DatabaseUtils': '''public class DatabaseUtils {
    public static String sqlEscapeString(String text) { return "'" + text.replace("'", "''") + "'"; }
}''',
}

TEST = '''import android.app.Activity;
import android.content.*;
import android.net.Uri;
import android.os.Handler;
import com.android.mms.ui.WaveReceiveRefresh;

public class CheckReceiveRefresh {
    private static void unexpected() { throw new AssertionError("unexpected refresh"); }
    public static void main(String[] args) {
        Activity inbox = new Activity(), chat = new Activity();
        WaveReceiveRefresh.schedule(inbox, CheckReceiveRefresh::unexpected);
        assert Handler.queue.isEmpty();
        WaveReceiveRefresh.start(inbox);
        WaveReceiveRefresh.start(chat);
        int[] calls = {0};
        WaveReceiveRefresh.schedule(inbox, () -> calls[0]++);
        for (int i = 0; i < 100; i++) WaveReceiveRefresh.schedule(inbox, CheckReceiveRefresh::unexpected);
        WaveReceiveRefresh.schedule(chat, CheckReceiveRefresh::unexpected);
        assert Handler.queue.size() == 2;
        WaveReceiveRefresh.stop(chat);
        assert Handler.queue.size() == 1 && calls[0] == 0;
        Handler.queue.remove().run();
        WaveReceiveRefresh.schedule(inbox, () -> calls[0]++);
        Handler.queue.remove().run();
        assert calls[0] == 2;
        WaveReceiveRefresh.start(chat);
        WaveReceiveRefresh.schedule(chat, () -> calls[0]++);
        Handler.queue.remove().run();
        assert calls[0] == 3 && Handler.queue.isEmpty();
        for (String component : new String[]{"SMS", "↩ That's a reply", "", null, "a\\0b"}) {
            WaveReceiveRefresh.updateAttachmentInfo(new ContentResolver(), new Uri(), new ContentValues(component));
        }
    }
}
'''


def main():
    with tempfile.TemporaryDirectory() as work:
        work = Path(work)
        for name, source in STUBS.items():
            path = work / (name.replace('.', '/') + '.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('package ' + name.rsplit('.', 1)[0] + ';\n' + source, encoding='utf-8')
        (work / 'CheckReceiveRefresh.java').write_text(TEST, encoding='utf-8')
        subprocess.run(['javac', '-encoding', 'UTF-8', '-d', str(work), str(HELPER),
                        *map(str, work.rglob('*.java'))], check=True)
        predicates = subprocess.check_output(['java', '-ea', '-cp', str(work),
                                              'CheckReceiveRefresh'], encoding='utf-8').splitlines()

    values = ('SMS', "↩ That's a reply", '', None)
    assert len(predicates) == len(values) + 1 and predicates[-1] == 'null'
    with sqlite3.connect(':memory:') as db:
        db.execute('CREATE TABLE threads (_id INTEGER PRIMARY KEY, attachment_info TEXT)')
        for new, predicate in zip(values, predicates):
            for old in values:
                db.execute('DELETE FROM threads')
                db.executemany('INSERT INTO threads VALUES (?, ?)', [(42, old), (43, old)])
                changed = db.execute('UPDATE threads SET attachment_info=? WHERE (' + predicate
                                     + ') AND _id=42', (new,)).rowcount
                assert changed == (new != old), (old, new, predicate)
                assert db.execute('SELECT attachment_info FROM threads ORDER BY _id').fetchall() == [(new,), (old,)]
    print('receive_refresh_test: OK')


if __name__ == '__main__':
    main()
