#!/usr/bin/env python3
# PERF(scroll) (docs/fixes/performance/scroll.md), host test.
#
# WaveScroll.mayLinkPhone asks the number finder Linkify's phone pass uses (same text, POSSIBLE,
# Long.MAX_VALUE) for every country that pass could use: each upper-cased entry of
# gsm.sim.operator.iso-country, read fresh, and "" (no SIM / invalid or unknown subscription / slot
# past the entries) when the text has a plus sign. It keeps no subscription state at all. Runs the
# shipped Java with small android stubs. Also checks the smali: isSameSub is stock, and
# canClusterWithMessage asks it last (stock order with debug.wave.scroll.stock=1).
# On-device comparison with real Linkify: tools/testing/link_check.sh (LinkCheck.java).
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
UI = ROOT / 'apps/BMms/java/com/android/mms/ui'
SOURCES = [UI / 'WaveScroll.java']

STUBS = {
    'android.os.SystemProperties': """public class SystemProperties {
    public static java.util.Map<String, String> props = new java.util.HashMap<>();
    public static int reads;
    public static String get(String k, String d) { reads++; String v = props.get(k); return v == null ? d : v; }
}""",
    'android.util.Log': 'public class Log { public static int w(String t, String m, Throwable e) { return 0; } }',
    'android.text.style.URLSpan': 'public class URLSpan { }',
    'android.text.Spanned': """public interface Spanned extends CharSequence {
    <T> T[] getSpans(int start, int end, Class<T> type);
}""",
    'com.android.i18n.phonenumbers.PhoneNumberUtil': """public class PhoneNumberUtil {
    public enum Leniency { POSSIBLE, VALID }
    public static java.util.List<String> regions = new java.util.ArrayList<>();
    public static String lastText; public static Leniency lastLeniency; public static long lastTries;
    public static boolean fail;
    public static PhoneNumberUtil getInstance() { return new PhoneNumberUtil(); }
    /* Stub finder: "555-0142" is a number for US/CA only; "+44 20 7946 0958" for every region. */
    public Iterable<Object> findNumbers(CharSequence text, String region, Leniency l, long tries) {
        if (fail) throw new IllegalStateException("boom");
        regions.add(region); lastText = text.toString(); lastLeniency = l; lastTries = tries;
        java.util.List<Object> r = new java.util.ArrayList<>();
        String t = text.toString();
        if (t.contains("555-0142") && (region.equals("US") || region.equals("CA"))) r.add("match");
        if (t.contains("+44 20 7946 0958")) r.add("match");
        return r;
    }
}""",
}

TEST = """package com.android.mms.ui;
import android.os.SystemProperties;
import com.android.i18n.phonenumbers.PhoneNumberUtil;
import java.util.Arrays;
public class CheckScroll {
    static void check(boolean b, String m) { if (!b) throw new AssertionError(m); }
    static java.util.List<String> regions(String country, String text, boolean expect) {
        SystemProperties.props.put("gsm.sim.operator.iso-country", country);
        PhoneNumberUtil.regions.clear();
        boolean got = WaveScroll.mayLinkPhone(new StringBuilder(text));
        check(got == expect, country + " / " + text + " -> " + got);
        return new java.util.ArrayList<>(PhoneNumberUtil.regions);
    }
    static class Sp implements android.text.Spanned {
        final String s; final int urls;
        Sp(String s, int urls) { this.s = s; this.urls = urls; }
        public int length() { return s.length(); }
        public char charAt(int i) { return s.charAt(i); }
        public CharSequence subSequence(int a, int b) { return s.subSequence(a, b); }
        public String toString() { return s; }
        @SuppressWarnings("unchecked")
        public <T> T[] getSpans(int a, int b, Class<T> t) {
            return (T[]) java.lang.reflect.Array.newInstance(t, t == android.text.style.URLSpan.class ? urls : 0);
        }
    }
    public static void main(String[] a) {
        // One SIM country: the finder exactly as Linkify calls it, upper-cased (Locale.US).
        check(regions("us", "sf0012 at 3:45 pm 12345", false).equals(Arrays.asList("US")), "us");
        check("sf0012 at 3:45 pm 12345".equals(PhoneNumberUtil.lastText), "text");
        check(PhoneNumberUtil.lastLeniency == PhoneNumberUtil.Leniency.POSSIBLE
                && PhoneNumberUtil.lastTries == Long.MAX_VALUE, "leniency");
        check(regions("us", "call 555-0142", true).equals(Arrays.asList("US")), "number");
        // The property is read on every call (no cached country or subscription).
        int reads = SystemProperties.reads;
        regions("gb", "call 555-0142", false);
        check(SystemProperties.reads > reads && PhoneNumberUtil.regions.equals(Arrays.asList("GB")), "fresh country");
        // Every slot's entry is tried (whichever subscription is the default); duplicates once.
        check(regions("gb,ca", "call 555-0142", true).equals(Arrays.asList("GB", "CA")), "two slots");
        check(regions("us,US", "x 12345", false).equals(Arrays.asList("US")), "duplicate");
        // No SIM / invalid or unknown subscription / slot past the entries: Linkify's country is "".
        // Without a plus sign nothing parses with an invalid region, so "" is only searched with one.
        check(regions("", "x 12345 67890", false).isEmpty(), "no sim, no plus");
        check(regions("", "ring +44 20 7946 0958", true).equals(Arrays.asList("")), "no sim, plus");
        check(regions("gb", "x \\uFF0B1 23 45", false).equals(Arrays.asList("GB", "")), "fullwidth plus");
        check(regions(",us", "x +1 23 45", false).equals(Arrays.asList("US", "")), "empty entry");
        // A text that already has URLSpans keeps the stock pass (Linkify would remove them).
        SystemProperties.props.put("gsm.sim.operator.iso-country", "us");
        PhoneNumberUtil.regions.clear();
        check(WaveScroll.mayLinkPhone(new Sp("x 12345", 1)) && PhoneNumberUtil.regions.isEmpty(), "urlspans");
        check(!WaveScroll.mayLinkPhone(new Sp("x 12345", 0)), "spanned, no urls");
        // Stock arm: never skipped, no finder run.
        SystemProperties.props.put("debug.wave.scroll.stock", "1");
        PhoneNumberUtil.regions.clear();
        check(WaveScroll.stock() && WaveScroll.mayLinkPhone("x 12345") && PhoneNumberUtil.regions.isEmpty(), "stock arm");
        SystemProperties.props.put("debug.wave.scroll.stock", "");
        check(!WaveScroll.stock(), "new arm");
        // Any failure: keep Linkify's phone pass, for good.
        PhoneNumberUtil.fail = true;
        check(WaveScroll.mayLinkPhone("x 12345"), "failure keeps links");
        PhoneNumberUtil.fail = false;
        check(WaveScroll.mayLinkPhone("x 12345"), "broken stays stock");
        System.out.println("ok");
    }
}"""


def method(smali, sig):
    body = smali[smali.index('.method private ' + sig):]
    return body[:body.index('.end method')]


def check_sources():
    perf = (UI / 'WaveComposePerf.java').read_text(encoding='utf-8')
    assert '!WaveScroll.mayLinkPhone(text)' in perf
    assert 'effectiveMask &= ~Linkify.PHONE_NUMBERS;' in perf
    code = (UI / 'WaveScroll.java').read_text(encoding='utf-8').split('public final class', 1)[1]
    assert 'SubscriptionManager' not in code and 'TelephonyManager' not in code, 'no subscription state'
    smali = (ROOT / 'apps/BMms/apktool/smali/com/android/mms/ui/MessageItem.smali').read_text()
    same_sub = method(smali, 'isSameSub(I)Z')
    assert 'Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I' in same_sub
    assert 'WaveScroll' not in same_sub
    cluster = method(smali, 'canClusterWithMessage(Landroid/database/Cursor;)Z')
    new = cluster[cluster.index('WaveScroll;->stock()Z'):cluster.index('\n    :wave_scroll_stock\n')]
    calls = re.findall(r'MessageItem;->(\w+)\(', new)
    assert calls == ['isInDateDelta', 'isSameBox', 'isSameSub'], calls
    assert new.count('if-eqz v5, :cond_2') == 3
    stock = cluster[cluster.index('\n    :wave_scroll_stock\n'):]
    order = re.findall(r'MessageItem;->(isSame\w+|isInDateDelta)\(', stock)[:3]
    assert order == ['isSameSub', 'isSameBox', 'isInDateDelta'], order


def main():
    check_sources()
    with tempfile.TemporaryDirectory() as work:
        work = Path(work)
        for name, source in STUBS.items():
            path = work / (name.replace('.', '/') + '.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('package ' + name.rsplit('.', 1)[0] + ';\n' + source, encoding='utf-8')
        test = work / 'com/android/mms/ui/CheckScroll.java'
        test.parent.mkdir(parents=True, exist_ok=True)
        test.write_text(TEST, encoding='utf-8')
        subprocess.run(['javac', '-nowarn', '-encoding', 'UTF-8', '-d', str(work / 'out'), *map(str, SOURCES),
                        *map(str, work.rglob('*.java'))], check=True)
        out = subprocess.check_output(['java', '-ea', '-cp', str(work / 'out'),
                                       'com.android.mms.ui.CheckScroll'], encoding='utf-8')
        assert out.strip() == 'ok', out
    print('scroll_links_test: OK')


if __name__ == '__main__':
    main()
