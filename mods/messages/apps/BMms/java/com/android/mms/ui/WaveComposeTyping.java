package com.android.mms.ui;

import android.telephony.SmsMessage;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/**
 * PERF(composer typing): the composer counter's per-keystroke SMS format check, avoided while the
 * user types into the message body (docs/fixes/performance/composer-typing.md).
 *
 * For every key stock {@code updateCounter} calls {@code SmsMessage.calculateLength}, whose
 * {@code useCdmaFormatForMoSms} asks the phone process by binder (default SMS subscription, IMS
 * SMS support and format, voice phone type) only to pick the GSM or the CDMA length calculator.
 *
 * While the body TextWatcher's stock updates run ({@link #onTextChanged}, main thread), both
 * framework calculators run and their result is used only when they agree, so it is exactly what
 * stock returns under either format; when they differ (some non-ASCII text), on any error, and
 * for every other caller, stock is called with the live format. Nothing is cached. The shortcut
 * turns on only after it matched stock on probe texts in this process; a mismatch or an error
 * turns it off for good. The send button, sending and the SIM/IMS gate are untouched (stock, live).
 */
public final class WaveComposeTyping {
    private static final String TAG = "WavePerf";

    static Executor background = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "WaveComposeTyping");
        t.setDaemon(true);
        return t;
    });

    private static boolean sTyping;   // main thread only
    private static Thread sTypingThread;

    private WaveComposeTyping() {}

    private static boolean typing() {
        return sTyping && Thread.currentThread() == sTypingThread;
    }

    /** The body TextWatcher's stock updates (text, send button, counter, button height), in order. */
    public static void onTextChanged(ComposeMessageActivity a, CharSequence s, int start, int before, int count) {
        boolean was = sTyping;
        sTypingThread = Thread.currentThread();
        sTyping = true;
        try {
            a.waveTypingUpdate(s, start, before, count);
        } finally {
            sTyping = was;
        }
    }

    /** updateCounter's SmsMessage.calculateLength(text, use7bitOnly). */
    public static int[] calculateLength(CharSequence text, boolean use7bitOnly) {
        if (typing() && Length.ready()) {
            try {
                int[] r = Length.formatFree(text, use7bitOnly);
                if (r != null) return r;
            } catch (Throwable e) {
                Length.disable(e);
            }
        }
        return SmsMessage.calculateLength(text, use7bitOnly);
    }

    /** The framework's own calculators behind SmsMessage.calculateLength, minus its format check. */
    static final class Length {
        static final String[] PROBES = {
            "", "a", "hello world how are you ", "Hello, World! 123 @$_", "{[~]}|\\^ euro \u20ac",
            "caf\u00e9 na\u00efve \u00fc\u00f1", "\u00e7a \u015f\u011f\u0131 \u0107", "\u4f60\u597d",
            "\ud83d\ude00 emoji", repeat("draft words ", 13), repeat("draft words ", 14),
            repeat("x", 160), repeat("x", 161), repeat("x", 306), repeat("x", 307),
            repeat("\u20ac", 80), repeat("\u00e9", 900),
            repeat("\u0410", 70), repeat("\u0410", 71), repeat("line\n", 200),
        };

        static Method gsm, cdma;
        static Field msgCount, codeUnitCount, codeUnitsRemaining, codeUnitSize;
        /** 0 not checked, 1 checking, 2 matched stock, -1 off. */
        static volatile int state;

        static boolean ready() {
            int s = state;
            if (s == 0) {
                state = 1;
                background.execute(Length::check);
            }
            return s == 2;
        }

        static void check() {
            try {
                gsm = Class.forName("com.android.internal.telephony.gsm.SmsMessage")
                        .getMethod("calculateLength", CharSequence.class, boolean.class);
                cdma = Class.forName("com.android.internal.telephony.cdma.SmsMessage")
                        .getMethod("calculateLength", CharSequence.class, boolean.class, boolean.class);
                Class<?> ted = gsm.getReturnType();
                msgCount = ted.getField("msgCount");
                codeUnitCount = ted.getField("codeUnitCount");
                codeUnitsRemaining = ted.getField("codeUnitsRemaining");
                codeUnitSize = ted.getField("codeUnitSize");
                int agreed = 0;
                for (boolean only7 : new boolean[] {false, true}) {
                    for (String p : PROBES) {
                        int[] fast = formatFree(p, only7);
                        if (fast == null) continue;
                        agreed++;
                        if (!Arrays.equals(fast, SmsMessage.calculateLength(p, only7))) {
                            disable(new IllegalStateException("length differs from stock"));
                            return;
                        }
                    }
                }
                if (agreed == 0) {
                    disable(new IllegalStateException("calculators never agree"));
                    return;
                }
                state = 2;
                if (Log.isLoggable(TAG, Log.DEBUG)) Log.d(TAG, "composer length shortcut on (" + agreed + " probes)");
            } catch (Throwable e) {
                disable(e);
            } finally {
                if (state == 1) state = 0;   // retry on a later key
            }
        }

        /** The length both formats give, or null when they differ (stock must pick the format). */
        static int[] formatFree(CharSequence text, boolean use7bitOnly) throws Exception {
            int[] g = read(gsm.invoke(null, text, use7bitOnly));
            int[] c = read(cdma.invoke(null, text, use7bitOnly, true));
            return Arrays.equals(g, c) ? g : null;
        }

        static int[] read(Object ted) throws Exception {
            return new int[] {msgCount.getInt(ted), codeUnitCount.getInt(ted),
                    codeUnitsRemaining.getInt(ted), codeUnitSize.getInt(ted)};
        }

        static void disable(Throwable e) {
            state = -1;
            Log.w(TAG, "composer length shortcut off", e);
        }

        static String repeat(String s, int n) {
            StringBuilder b = new StringBuilder();
            for (int i = 0; i < n; i++) b.append(s);
            return b.toString();
        }
    }
}
