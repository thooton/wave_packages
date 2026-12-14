#!/usr/bin/env python3
# Composer typing length shortcut (docs/fixes/performance/composer-typing.md): runs the shipped WaveComposeTyping
# with fake framework classes on the host. Outside a keystroke, on other threads and before the probe check,
# the length is stock (live format). While typing it is the GSM/CDMA calculators' common answer (no format
# check, nothing cached, so never stale) or stock when they differ or fail; a stock mismatch turns it off.
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'apps/BMms/java/com/android/mms/ui/WaveComposeTyping.java'

MOCKS = {
    'android/util/Log.java': '''package android.util;
        public class Log { public static final int DEBUG = 3;
            public static boolean isLoggable(String t, int l) { return true; }
            public static int d(String t, String m) { return 0; }
            public static int w(String t, String m, Throwable e) { return 0; } }''',
    'android/widget/Filter.java': '''package android.widget;
        public class Filter {
            private interface Delayer { long getPostingDelay(CharSequence text); }
            private Delayer delayer;
            public void setDelayer(Delayer d) { delayer = d; }
            public long delay(CharSequence text) { return delayer.getPostingDelay(text); }
        }''',
    'com/android/internal/telephony/GsmAlphabet.java': '''package com.android.internal.telephony;
        public class GsmAlphabet { public static class TextEncodingDetails {
            public int msgCount, codeUnitCount, codeUnitsRemaining, codeUnitSize; } }''',
    'com/android/internal/telephony/gsm/SmsMessage.java': '''package com.android.internal.telephony.gsm;
        import com.android.internal.telephony.GsmAlphabet.TextEncodingDetails;
        public class SmsMessage {
            public static TextEncodingDetails calculateLength(CharSequence s, boolean only7) {
                TextEncodingDetails t = new TextEncodingDetails();
                t.msgCount = s.length() > 160 ? 2 : 1; t.codeUnitCount = s.length();
                t.codeUnitsRemaining = 160 - s.length() % 160; t.codeUnitSize = 1;
                return t;
            }
        }''',
    # Agrees with GSM on ASCII, differs on anything else (like the real ones on some non-ASCII text).
    'com/android/internal/telephony/cdma/SmsMessage.java': '''package com.android.internal.telephony.cdma;
        import com.android.internal.telephony.GsmAlphabet.TextEncodingDetails;
        public class SmsMessage {
            public static TextEncodingDetails calculateLength(CharSequence s, boolean only7, boolean mo) {
                TextEncodingDetails t = com.android.internal.telephony.gsm.SmsMessage.calculateLength(s, only7);
                if (!s.chars().allMatch(c -> c < 128)) { t.msgCount = 1; t.codeUnitsRemaining = 7; t.codeUnitSize = 3; }
                return t;
            }
        }''',
    'android/telephony/SmsMessage.java': '''package android.telephony;
        import com.android.internal.telephony.GsmAlphabet.TextEncodingDetails;
        public class SmsMessage {
            public static int formatChecks, stockCalls;
            public static boolean cdma, lie;
            private static boolean useCdmaFormatForMoSms() { formatChecks++; return cdma; }
            public static int[] calculateLength(CharSequence s, boolean only7) {
                stockCalls++;
                TextEncodingDetails d = useCdmaFormatForMoSms()
                        ? com.android.internal.telephony.cdma.SmsMessage.calculateLength(s, only7, true)
                        : com.android.internal.telephony.gsm.SmsMessage.calculateLength(s, only7);
                return new int[] {d.msgCount, d.codeUnitCount + (lie ? 1 : 0), d.codeUnitsRemaining, d.codeUnitSize};
            }
        }''',
    'com/android/mms/ui/ComposeMessageActivity.java': '''package com.android.mms.ui;
        public class ComposeMessageActivity {
            boolean fail, otherThread; int[] otherSaw; int otherStock;
            java.util.List<int[]> seen = new java.util.ArrayList<>();
            void waveTypingUpdate(CharSequence s, int a, int b, int c) {
                if (fail) throw new IllegalStateException("boom");
                seen.add(WaveComposeTyping.calculateLength(s, false));
                if (otherThread) {
                    Thread t = new Thread(() -> { int r = android.telephony.SmsMessage.stockCalls;
                        otherSaw = WaveComposeTyping.calculateLength(s, false);
                        otherStock = android.telephony.SmsMessage.stockCalls - r; });
                    t.start();
                    try { t.join(); } catch (InterruptedException e) { throw new RuntimeException(e); }
                }
            }
        }''',
    'com/android/mms/ui/CheckComposeTyping.java': '''package com.android.mms.ui;
import android.telephony.SmsMessage;
import android.widget.Filter;
import java.util.*;

public class CheckComposeTyping {
    static final Deque<Runnable> bg = new ArrayDeque<>();
    static void runBg() { while (!bg.isEmpty()) bg.poll().run(); }
    static int[] len(ComposeMessageActivity a) { return a.seen.get(a.seen.size() - 1); }
    static void type(ComposeMessageActivity a, String s) { WaveComposeTyping.onTextChanged(a, s, 0, 0, 1); }

    public static void main(String[] args) throws Exception {
        WaveComposeTyping.background = bg::add;
        ComposeMessageActivity a = new ComposeMessageActivity();

        // Contacts filter requests wait for a pause, but clearing the field is immediate.
        Filter filter = new Filter();
        WaveComposeTyping.debounceFilter(filter);
        assert filter.delay("555") == 250L : "recipient query was not delayed";
        assert filter.delay("") == 0L && filter.delay(null) == 0L : "filter clear was delayed";

        // Outside typing: stock, and no probe check is started.
        int stock = SmsMessage.stockCalls;
        WaveComposeTyping.calculateLength("abc", false);
        assert SmsMessage.stockCalls == stock + 1 : "length not stock outside typing";
        assert bg.isEmpty() : "background work outside typing";

        // First key: the probe check is scheduled, stock meanwhile.
        type(a, "h");
        assert bg.size() == 1 : "probe check not scheduled";
        assert SmsMessage.stockCalls == stock + 2 : "unchecked shortcut used";
        runBg();
        assert WaveComposeTyping.Length.state == 2 : "probes did not pass";

        // Checked: ASCII typing uses the calculators' common answer, no format check, no stock call.
        int checks = SmsMessage.formatChecks; stock = SmsMessage.stockCalls;
        type(a, "he");
        type(a, "hel");
        assert SmsMessage.formatChecks == checks && SmsMessage.stockCalls == stock : "shortcut not used";
        assert Arrays.equals(len(a), new int[] {1, 3, 157, 1}) : "wrong length";
        for (String t : new String[] {"hell", WaveComposeTyping.Length.repeat("x", 160), WaveComposeTyping.Length.repeat("x", 161)}) {
            for (boolean cdma : new boolean[] {false, true}) {
                SmsMessage.cdma = cdma;   // a format change cannot make the common answer wrong
                type(a, t);
                assert Arrays.equals(len(a), SmsMessage.calculateLength(t, false)) : "agreed length not stock, cdma=" + cdma;
            }
        }
        assert len(a)[0] == 2 : "SMS segment boundary";
        assert bg.isEmpty();

        // Calculators differ: stock, with the live format, on every key.
        SmsMessage.cdma = true;
        stock = SmsMessage.stockCalls; checks = SmsMessage.formatChecks;
        type(a, "caf\\u00e9");
        assert SmsMessage.stockCalls == stock + 1 && SmsMessage.formatChecks == checks + 1 : "differing length not stock";
        assert len(a)[3] == 3 : "cdma format not followed";
        SmsMessage.cdma = false;
        type(a, "caf\\u00e9!");
        assert len(a)[3] == 1 : "format change not followed at once";
        assert Arrays.equals(len(a), SmsMessage.calculateLength("caf\\u00e9!", false));

        // Another thread during a keystroke gets stock.
        a.otherThread = true;
        type(a, "xyz");
        a.otherThread = false;
        assert a.otherStock == 1 && Arrays.equals(a.otherSaw, len(a)) : "other thread got the shortcut";

        // An exception inside the update ends the typing context.
        a.fail = true;
        try { type(a, "z"); assert false; } catch (IllegalStateException e) {}
        a.fail = false;
        stock = SmsMessage.stockCalls;
        WaveComposeTyping.calculateLength("abc", false);
        assert SmsMessage.stockCalls == stock + 1 : "length shortcut leaked past an exception";

        // A calculator that throws: stock for this key, and the shortcut stays off.
        java.lang.reflect.Method g = WaveComposeTyping.Length.gsm;
        WaveComposeTyping.Length.gsm = Object.class.getMethod("hashCode");
        stock = SmsMessage.stockCalls;
        type(a, "boom");
        assert SmsMessage.stockCalls == stock + 1 && WaveComposeTyping.Length.state == -1 : "error not followed by stock";
        assert Arrays.equals(len(a), SmsMessage.calculateLength("boom", false));
        WaveComposeTyping.Length.gsm = g;

        // A firmware whose stock length differs: the shortcut turns itself off for good.
        WaveComposeTyping.Length.state = 0; SmsMessage.lie = true;
        type(a, "q");
        runBg();
        assert WaveComposeTyping.Length.state == -1 : "mismatch not detected";
        stock = SmsMessage.stockCalls;
        type(a, "qq");
        assert SmsMessage.stockCalls == stock + 1 && bg.isEmpty() : "shortcut used after a mismatch";
        System.out.println("composer_typing_test: OK");
    }
}''',
}

with tempfile.TemporaryDirectory() as td:
    td = Path(td)
    files = []
    for name, body in MOCKS.items():
        p = td / 'src' / name
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(body)
        files.append(str(p))
    out = td / 'out'
    subprocess.run(['javac', '-nowarn', '-source', '8', '-target', '8', '-d', str(out), str(SRC), *files],
                   check=True)
    subprocess.run(['java', '-ea', '-cp', str(out), 'com.android.mms.ui.CheckComposeTyping'], check=True)
