#!/usr/bin/env python3
"""Run the real inbox warm-up helper (WaveInboxWarm) on the host with fake Android classes:
own-number reuse for isLocalNumber (TTL, invalidation, no stale store after invalidation during
a lookup) and that the start-up warm-up runs once, off the calling thread, and calls the stock
formatter for each date style."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PKG = 'com/android/mms/ui/'
MOCKS = {
    'android/content/Context.java': """package android.content;
        public class Context { public Context getApplicationContext() { return this; } }""",
    'android/os/SystemClock.java': """package android.os;
        public class SystemClock { public static volatile long now = 1000;
            public static long uptimeMillis() { return now; } }""",
    'android/provider/Telephony.java': """package android.provider;
        public final class Telephony { public static final class Mms {
            public static volatile int emailChecks;
            public static boolean isEmailAddress(String s) { emailChecks++; return s.indexOf('@') > 0; } } }""",
    PKG + 'MessageUtils.java': """package com.android.mms.ui;
        public class MessageUtils { public static volatile int lookups; public static volatile String number = "+15550001";
            public static volatile Runnable during;
            public static String getLocalNumber() { lookups++; Runnable r = during; if (r != null) r.run(); return number; } }""",
    PKG + 'WaveTimeFormat.java': """package com.android.mms.ui;
        public class WaveTimeFormat { public static final java.util.List<Long> calls = new java.util.concurrent.CopyOnWriteArrayList<>();
            public static volatile Thread thread;
            public static String format(android.content.Context c, long when, boolean full) {
                assert !full; thread = Thread.currentThread(); calls.add(when); return ""; } }""",
    PKG + 'WaveMmsReplyText.java': """package com.android.mms.ui;
        public class WaveMmsReplyText { public static volatile Thread initThread;
            static { initThread = Thread.currentThread(); } }""",
    PKG + 'CheckInboxWarm.java': """package com.android.mms.ui;
import android.os.SystemClock;

public class CheckInboxWarm {
    public static void main(String[] a) throws Exception {
        // Reuse within the TTL, look up again after it.
        assert "+15550001".equals(WaveInboxWarm.localNumberForCompare()) && MessageUtils.lookups == 1;
        SystemClock.now += WaveInboxWarm.LOCAL_NUMBER_TTL_MS - 1;
        MessageUtils.number = "+15550002";
        assert "+15550001".equals(WaveInboxWarm.localNumberForCompare()) && MessageUtils.lookups == 1;
        SystemClock.now += 1;
        assert "+15550002".equals(WaveInboxWarm.localNumberForCompare()) && MessageUtils.lookups == 2;
        // A learned number invalidates at once.
        MessageUtils.number = "+15550003";
        WaveInboxWarm.invalidateLocalNumber();
        assert "+15550003".equals(WaveInboxWarm.localNumberForCompare()) && MessageUtils.lookups == 3;
        // Invalidated while a lookup is in flight: that (possibly stale) result isn't kept.
        WaveInboxWarm.invalidateLocalNumber();
        MessageUtils.during = WaveInboxWarm::invalidateLocalNumber;
        WaveInboxWarm.localNumberForCompare();
        MessageUtils.during = null;
        WaveInboxWarm.localNumberForCompare();
        assert MessageUtils.lookups == 5 : MessageUtils.lookups;
        WaveInboxWarm.localNumberForCompare();
        assert MessageUtils.lookups == 5;
        // Start-up warm-up: once, on other threads, every date style, e-mail check, reply regexes.
        SystemClock.now += 10_000;
        int before = MessageUtils.lookups;
        // The recipient worker is slow on a busy phone (telephony Binder calls); make it the last
        // to finish every run, the order that used to make this test flaky under CPU load.
        MessageUtils.during = () -> { try { Thread.sleep(200); } catch (InterruptedException e) {} };
        WaveInboxWarm.start(new android.content.Context());
        WaveInboxWarm.start(new android.content.Context());
        // Wait for the workers themselves, never by reading WaveMmsReplyText: a static read here
        // before the worker reached it would run its class initialization on this thread.
        // A worker that isn't listed any more has ended; what it wrote is in volatile fields.
        for (Thread t : Thread.getAllStackTraces().keySet()) {
            if (!t.getName().startsWith("wave-") || !t.getName().endsWith("-warm")) continue;
            t.join(60_000);
            assert !t.isAlive() : t + " still running after 60 s";
        }
        MessageUtils.during = null;
        assert WaveTimeFormat.calls.size() == 4 : WaveTimeFormat.calls;
        assert WaveTimeFormat.thread != Thread.currentThread();
        assert WaveMmsReplyText.initThread != null && WaveMmsReplyText.initThread != Thread.currentThread();
        assert android.provider.Telephony.Mms.emailChecks == 1;
        assert MessageUtils.lookups == before + 1;
        WaveInboxWarm.localNumberForCompare();
        assert MessageUtils.lookups == before + 1 : "warm-up result not reused";
        long now = System.currentTimeMillis();
        long[] age = new long[4];
        for (int i = 0; i < 4; i++) age[i] = (now - WaveTimeFormat.calls.get(i)) / 3_600_000L;
        assert age[0] == 2 && age[1] >= 71 && age[1] <= 72 && age[2] / 24 == 40 && age[3] / 24 == 400;
    }
}""",
}

with tempfile.TemporaryDirectory() as temp:
    root = Path(temp)
    for name, content in MOCKS.items():
        file = root / name
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(content)
    subprocess.run(['javac', '-d', temp, *map(str, root.rglob('*.java')),
                    str(ROOT / 'apps/BMms/java' / PKG / 'WaveInboxWarm.java')], check=True)
    subprocess.run(['java', '-ea', '-cp', temp, 'com.android.mms.ui.CheckInboxWarm'], check=True)
print('PASS: inbox warm-up runs once off-thread; own number reused within TTL, invalidated on learn')
