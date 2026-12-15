#!/usr/bin/env python3
"""A formatter started under the old environment must not poison the fresh cache."""
from pathlib import Path
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parents[2] / 'apps/BMms/java/com/android/mms/ui/WaveTimeFormat.java'
SOURCES = {
    'android/content/Context.java': '''package android.content;
public final class Context {
    public android.content.res.Resources getResources() { return new android.content.res.Resources(); }
    public String getString(int id, Object... args) { return "stub"; }
}''',
    'android/content/res/Resources.java': '''package android.content.res;
public final class Resources {
    public String getString(int id) { return "now"; }
    public String getQuantityString(int id, int quantity) { return "%d min"; }
}''',
    'android/os/SystemClock.java': '''package android.os;
public final class SystemClock {
    public static volatile long time = 1;
    public static long uptimeMillis() { return time; }
}''',
    'android/text/format/DateFormat.java': '''package android.text.format;
public final class DateFormat {
    public static boolean is24HourFormat(android.content.Context context) { return false; }
}''',
    'android/text/format/DateUtils.java': '''package android.text.format;
import java.util.TimeZone;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
public final class DateUtils {
    public static final CountDownLatch entered = new CountDownLatch(1);
    public static final CountDownLatch reply = new CountDownLatch(1);
    public static String formatDateTime(android.content.Context context, long when, int flags) {
        String zone = TimeZone.getDefault().getID();
        if (Thread.currentThread().getName().equals("old-format")) {
            entered.countDown();
            try {
                if (!reply.await(3, TimeUnit.SECONDS)) throw new AssertionError("no reply");
            } catch (InterruptedException e) { throw new AssertionError(e); }
        }
        return zone;
    }
}''',
    'android/util/LruCache.java': '''package android.util;
import java.util.HashMap;
public final class LruCache<K,V> {
    private final HashMap<K,V> map = new HashMap<>();
    public LruCache(int size) {}
    public V get(K key) { return map.get(key); }
    public V put(K key, V value) { return map.put(key, value); }
    public void evictAll() { map.clear(); }
}''',
    'TestTimeFormat.java': '''import android.content.Context;
import android.os.SystemClock;
import android.text.format.DateUtils;
import java.util.TimeZone;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import com.android.mms.ui.WaveTimeFormat;
public final class TestTimeFormat {
    static void eq(String expect, String value) {
        if (!expect.equals(value)) throw new AssertionError("expected " + expect + ", got " + value);
    }
    public static void main(String[] args) throws Exception {
        Context ctx = new Context();
        long when = System.currentTimeMillis() - 7_200_000L;
        TimeZone.setDefault(TimeZone.getTimeZone("UTC"));
        FutureTask<String> inflight = new FutureTask<>(() -> WaveTimeFormat.format(ctx, when, true));
        new Thread(inflight, "old-format").start();
        if (!DateUtils.entered.await(3, TimeUnit.SECONDS)) throw new AssertionError("no call");
        try {
            TimeZone.setDefault(TimeZone.getTimeZone("America/Phoenix"));
            SystemClock.time += 5_001L;
            eq("America/Phoenix", WaveTimeFormat.format(ctx, when, true));
        } finally {
            DateUtils.reply.countDown();
        }
        eq("UTC", inflight.get(3, TimeUnit.SECONDS));
        eq("America/Phoenix", WaveTimeFormat.format(ctx, when, true));
    }
}''',
}
with tempfile.TemporaryDirectory(prefix='wave-time-format-') as tmp:
    files = []
    for name, code in SOURCES.items():
        f = Path(tmp) / name
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(code)
        files.append(str(f))
    subprocess.run(['javac', '-d', tmp, str(SOURCE), *files], check=True)
    subprocess.run(['java', '-cp', tmp, 'TestTimeFormat'], check=True)
print('PASS: old timezone formatter cannot repopulate an invalidated cache')
