package com.android.mms.ui;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewTreeObserver;

/**
 * PERF(close memory): free closed conversation screens once the app has gone quiet.
 *
 * <p>When a conversation closes, the finished ComposeMessageActivity, its view tree and adapter
 * are garbage, but ART only collects on allocation pressure, which an idle inbox doesn't create.
 * On the XP3800 after opening 5 conversations that garbage held ~2 MB of PSS 8 s after the last
 * close (docs/fixes/performance/close-memory.md), until something else allocated.
 *
 * <p>So run one explicit GC, but only when it can't get in the user's way:
 * <ul>
 *   <li>no conversation screen is alive, and one of our screens is resumed (in the background
 *       ART trims the heap on its own);
 *   <li>that screen has drawn no frame for {@link #QUIET_MS} (scrolling, typing, list updates and
 *       animations all draw, so each one pushes the deadline back);
 *   <li>at most one such GC per {@link #MIN_INTERVAL_MS}: closes within that time don't arm it, so
 *       quick open/close cycles never get a GC each;
 *   <li>if the screen never goes quiet within {@link #GIVE_UP_MS} of the close, it gives up.
 * </ul>
 * While armed it costs one main-thread message per quiet check plus a timestamp write per frame;
 * unarmed, nothing. Main thread only, except the GC thread.
 */
public final class WaveIdleGc {
    private static final String TAG = "WavePerf";
    static final long QUIET_MS = 3000;
    static final long GIVE_UP_MS = 20000;
    static final long MIN_INTERVAL_MS = 60000;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    /** ComposeMessageActivity instances created and not yet destroyed. */
    private static int sAlive;
    private static boolean sRegistered;
    /** Our activity that is resumed now (cleared on its pause), or null. */
    private static Activity sResumed;
    private static boolean sArmed;
    private static long sArmedAt;
    private static long sLastDraw;
    private static long sLastGc = Long.MIN_VALUE / 2;
    private static ViewTreeObserver sObserver;

    private WaveIdleGc() {}

    /** ComposeMessageActivity.onCreate. */
    public static void composeCreated(Activity a) {
        register(a);
        sAlive++;
        disarm();
    }

    /** ComposeMessageActivity.onDestroy. */
    public static void composeDestroyed(Activity a) {
        if (sAlive > 0) sAlive--;
        if (sAlive > 0 || sArmed) return;
        long now = SystemClock.uptimeMillis();
        if (now - sLastGc < MIN_INTERVAL_MS) {
            debug("idle gc skipped: last one " + (now - sLastGc) + " ms ago");
            return;
        }
        sArmed = true;
        sArmedAt = now;
        sLastDraw = now;
        observe(sResumed);
        MAIN.postDelayed(CHECK, QUIET_MS);
    }

    private static void register(Activity a) {
        if (sRegistered) return;
        sRegistered = true;
        a.getApplication().registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityResumed(Activity act) {
                sResumed = act;
                if (sArmed) {
                    sLastDraw = SystemClock.uptimeMillis();
                    observe(act);
                }
            }
            @Override public void onActivityPaused(Activity act) {
                if (sResumed == act) sResumed = null;
                unobserve();
            }
            @Override public void onActivityCreated(Activity act, Bundle b) {}
            @Override public void onActivityStarted(Activity act) {}
            @Override public void onActivityStopped(Activity act) {}
            @Override public void onActivitySaveInstanceState(Activity act, Bundle b) {}
            @Override public void onActivityDestroyed(Activity act) {}
        });
    }

    private static final ViewTreeObserver.OnDrawListener ON_DRAW = new ViewTreeObserver.OnDrawListener() {
        @Override
        public void onDraw() {
            sLastDraw = SystemClock.uptimeMillis();
        }
    };

    private static void observe(Activity a) {
        unobserve();
        if (a == null || a.getWindow() == null) return;
        View decor = a.getWindow().peekDecorView();
        if (decor == null) return;
        ViewTreeObserver o = decor.getViewTreeObserver();
        if (!o.isAlive()) return;
        o.addOnDrawListener(ON_DRAW);
        sObserver = o;
    }

    private static void unobserve() {
        ViewTreeObserver o = sObserver;
        sObserver = null;
        if (o != null && o.isAlive()) o.removeOnDrawListener(ON_DRAW);
    }

    private static void disarm() {
        if (!sArmed) return;
        sArmed = false;
        MAIN.removeCallbacks(CHECK);
        unobserve();
    }

    private static final Runnable CHECK = new Runnable() {
        @Override
        public void run() {
            if (!sArmed) return;
            long now = SystemClock.uptimeMillis();
            if (sAlive > 0 || sResumed == null) {
                disarm();
                debug("idle gc dropped: app not idle in front");
                return;
            }
            if (now - sArmedAt > GIVE_UP_MS) {
                disarm();
                debug("idle gc gave up: screen never quiet");
                return;
            }
            long wait = sLastDraw + QUIET_MS - now;
            if (wait > 0) {
                MAIN.postDelayed(this, wait);
                return;
            }
            disarm();
            sLastGc = now;
            collect(now - sArmedAt);
        }
    };

    private static void debug(String s) {
        if (Log.isLoggable(TAG, Log.DEBUG)) Log.d(TAG, s);
    }

    private static void collect(final long sinceClose) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
                    Runtime rt = Runtime.getRuntime();
                    long before = rt.totalMemory() - rt.freeMemory();
                    long t0 = SystemClock.uptimeMillis();
                    rt.gc();
                    if (Log.isLoggable(TAG, Log.DEBUG)) {
                        long after = rt.totalMemory() - rt.freeMemory();
                        Log.d(TAG, "idle gc after close: java " + (before >> 10) + " -> "
                                + (after >> 10) + " KB in " + (SystemClock.uptimeMillis() - t0)
                                + " ms, " + sinceClose + " ms after the close");
                    }
                } catch (Throwable ignored) {
                    // best effort
                }
            }
        }, "WaveIdleGc");
        t.setDaemon(true);
        t.start();
    }
}
