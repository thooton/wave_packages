package com.android.mms.ui;

import android.content.Context;
import android.os.SystemClock;
import android.provider.Telephony;

/**
 * PERF(inbox first bind): a cold inbox launch used to spend most of its first list layout in
 * one-time costs on the main thread while binding row 0: the own-number lookup behind
 * ContactList.removeLocalNumber (5 telephony Binder calls, repeated for every recipient of every
 * row), android.util.Patterns and Telephony.Mms class initialization (Contact cache e-mail check),
 * ICU's first DateIntervalFormat for each date style, and WaveMmsReplyText's regex compilation.
 *
 * {@link #start} runs them on two workers from MmsApp.onCreate, before the inbox exists, so the
 * main thread finds them done (or waits only for the rest of a class initialization already in
 * progress). The results are exactly the stock ones: the same calls, cached by the same code.
 */
public final class WaveInboxWarm {
    private WaveInboxWarm() {}

    /**
     * How long an own-number lookup is reused for isLocalNumber(). The own number only changes
     * with the SIM, its subscription or a learned number ({@link #invalidateLocalNumber}); this
     * just stops one inbox layout or one cacheAllThreads pass from asking telephony per recipient.
     */
    static final long LOCAL_NUMBER_TTL_MS = 2000L;

    private static final Object LOCAL_LOCK = new Object();
    private static String sLocalNumber;
    private static long sLocalNumberAt; // uptimeMillis; 0 = none
    private static int sLocalGeneration;

    private static volatile boolean sStarted;

    /** MmsApp.onCreate (main thread): start the warm-up once per process. */
    public static void start(Context c) {
        if (sStarted || c == null) return;
        sStarted = true;
        final Context app = c.getApplicationContext() != null ? c.getApplicationContext() : c;
        spawn("wave-inbox-warm", new Runnable() {
            @Override public void run() {
                // Same order as the first row bind: recipients, then the reply preview.
                try { localNumberForCompare(); } catch (Throwable ignored) {}
                try {
                    // Hidden API (@hide), the Contact cache's e-mail check: Telephony$Mms and
                    // android.util.Patterns class initialization plus the matchers.
                    Telephony.Mms.class.getMethod("isEmailAddress", String.class)
                            .invoke(null, "warm@example.invalid");
                } catch (Throwable ignored) {}
                try {
                    Class.forName("com.android.mms.ui.WaveMmsReplyText", true,
                            WaveInboxWarm.class.getClassLoader());
                } catch (Throwable ignored) {}
            }
        });
        spawn("wave-time-warm", new Runnable() {
            @Override public void run() {
                // Today, this week, this year, other years: one ICU formatter each.
                try {
                    long now = System.currentTimeMillis();
                    long[] ts = { now - 2L * 3_600_000L, now - 3L * 86_400_000L,
                            now - 40L * 86_400_000L, now - 400L * 86_400_000L };
                    for (long t : ts) WaveTimeFormat.format(app, t, false);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static void spawn(String name, Runnable r) {
        try {
            Thread t = new Thread(r, name);
            t.setDaemon(true);
            t.start();
        } catch (Throwable ignored) {}
    }

    /**
     * MessageUtils.isLocalNumber(String) hook, in place of MessageUtils.getLocalNumber(): the same
     * value, looked up at most once per {@link #LOCAL_NUMBER_TTL_MS}. Other getLocalNumber callers
     * (sending, MMS persistence) are unchanged.
     */
    public static String localNumberForCompare() {
        int gen;
        synchronized (LOCAL_LOCK) {
            long at = sLocalNumberAt;
            if (at != 0L && SystemClock.uptimeMillis() - at < LOCAL_NUMBER_TTL_MS) return sLocalNumber;
            gen = sLocalGeneration;
        }
        String n = MessageUtils.getLocalNumber();
        synchronized (LOCAL_LOCK) {
            if (gen == sLocalGeneration) {
                sLocalNumber = n;
                sLocalNumberAt = SystemClock.uptimeMillis();
            }
        }
        return n;
    }

    /** The own number may have changed (learned from an MMS): look it up again next time. */
    public static void invalidateLocalNumber() {
        synchronized (LOCAL_LOCK) {
            sLocalGeneration++;
            sLocalNumberAt = 0L;
        }
    }
}
