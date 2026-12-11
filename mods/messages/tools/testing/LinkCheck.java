import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.URLSpan;
import android.text.util.Linkify;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * PERF(scroll) link check (docs/fixes/performance/scroll.md), run by tools/testing/link_check.sh:
 * for a corpus (international, local, short and unicode numbers, the scroll fixture's bodies and
 * random fuzz) compares, with the real framework Linkify on this phone and the current
 * gsm.sim.operator.iso-country, the links of
 *   stock: Linkify.addLinks(text, mask)
 *   new:   the installed BMms WaveScroll.mayLinkPhone(text) ? mask : mask & ~PHONE_NUMBERS
 *          (mask 0: TextView skips Linkify, i.e. no links, addLinks false)
 * for mask WEB|EMAIL|PHONE and PHONE: addLinks' result and every URLSpan (start, end, URL) must be
 * the same (TextView keeps the linkified copy and sets LinkMovementMethod exactly when addLinks
 * returns true, so clickability and the extracted URLs follow). Also checks that Linkify's phone
 * pass finds a number exactly when PhoneNumberUtil.findNumbers does with getSimCountryIso(), and
 * that with region "" nothing is found in a text without a plus sign.
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin LinkCheck <BMms.apk> [fuzz] [seed]
 */
public class LinkCheck {
    static Method may;
    static Object util;
    static Method find;
    static Object possible;

    static final String[] CORPUS = {
        // international
        "+1 (555) 010-0142", "+15550100142", "+44 20 7946 0958", "+44 7700 900123", "0044 20 7946 0958",
        "011 44 20 7946 0958", "+91 98765 43210", "+81-3-1234-5678", "+49 30 1234567", "+33 1 23 45 67 89",
        "+55 11 91234-5678", "+86 10 1234 5678", "+7 495 123-45-67", "+971 4 123 4567", "+61 2 9876 5432",
        "call +353 1 234 5678 tomorrow", "+1 800 FLOWERS", "+44(0)20 7946 0958",
        // local / national
        "555-0142", "(555) 010-0142", "555.010.0142", "5550100142", "1-555-010-0142", "020 7946 0958",
        "07700 900123", "9876543210", "030 1234567", "01 23 45 67 89", "call me at 555 0142 ext 12",
        "555-0142 x123", "1-800-FLOWERS", "800-555-0199;ext=7", "tel:+15550100142", "tel:555-0142",
        // short codes and digit runs that aren't numbers
        "911", "112", "999", "611", "text STOP to 12345", "reply 1 for yes", "code 482913",
        "your code is 4829", "PIN 0000", "12345", "123456", "1234567", "3:45 pm", "2026-12-11",
        "12/11/2026", "$1,234.56", "order #A1234567", "room 1204, floor 12", "v1.9.27", "50%", "4G LTE",
        "sf0012 at 3:45 pm 12345", "flight UA 1234 at gate 23", "apt 5B, 123 Main St 98101",
        // unicode digits, plus signs, separators
        "\u0665\u0665\u0665-\u0660\u0661\u0664\u0662", "\u06F0\u06F9\u06F1\u06F2 \u06F3\u06F4\u06F5 \u06F6\u06F7\u06F8\u06F9",
        "\u0968\u0966\u0968\u0966 \u096F\u096E\u096D\u096C\u096B \u096A\u0969\u0968\u0967\u0966",
        "\uFF15\uFF15\uFF15\uFF0D\uFF10\uFF11\uFF14\uFF12", "\uFF0B\uFF14\uFF14 \uFF12\uFF10 \uFF17\uFF19\uFF14\uFF16 \uFF10\uFF19\uFF15\uFF18",
        "\uD835\uDFD3\uD835\uDFD3\uD835\uDFD3-\uD835\uDFCE\uD835\uDFCF\uD835\uDFD2\uD835\uDFD0",
        "555\u2010010\u20110142", "555\u2013010\u20140142", "555\u00A0010\u00A00142", "(555)\u3000010-0142",
        "\u96FB\u8A71 03-1234-5678 \u307E\u3067", "\u0627\u062A\u0635\u0644 \u0639\u0644\u0649 +971 4 123 4567",
        "\uD83D\uDCDE 555-0142 \uD83D\uDE00", "\u041F\u043E\u0437\u0432\u043E\u043D\u0438 8 (495) 123-45-67",
        "caf\u00E9 at 555-0142", "\u00BD price 12345", "\u2460\u2461\u2462\u2463\u2464\u2465\u2466",
        // with links of other kinds
        "see https://example.com/12345 or 555-0142", "mail bob123@example.com 5550100142",
        "www.example.com/+15550100142", "http://10.0.0.1:8080/x 555-0142",
    };

    static final String[] PIECES = {
        "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "55", "0142", "123", "4567", "20", "44",
        "\u0661", "\u0665", "\u06F5", "\u0967", "\uFF15", "\uFF10", "\uD835\uDFD3", "\u2460",
        "+", "\uFF0B", "-", " ", "  ", "(", ")", ".", "/", "x", "ext", "#", "*", ",", ":", ";",
        "\u00A0", "\u2010", "\u2013", "\u3000", "a", "B", "call ", "tel:", "@", "www.", ".com", "http://",
        "\uD83D\uDE00", "\u96FB", "\u00E9", "\n",
    };

    static String fuzz(Random r) {
        StringBuilder b = new StringBuilder();
        for (int i = 0, n = 1 + r.nextInt(14); i < n; i++) {
            b.append(r.nextInt(3) == 0 ? PIECES[r.nextInt(10)] : PIECES[r.nextInt(PIECES.length)]);
        }
        return b.toString();
    }

    static String links(String text, int mask, boolean[] result) {
        SpannableString s = new SpannableString(text);
        result[0] = mask != 0 && Linkify.addLinks(s, mask);
        StringBuilder b = new StringBuilder();
        for (URLSpan u : s.getSpans(0, s.length(), URLSpan.class)) {
            b.append(s.getSpanStart(u)).append('-').append(s.getSpanEnd(u)).append('=').append(u.getURL()).append(';');
        }
        return b.toString();
    }

    static boolean finds(String text, String region) throws Exception {
        return ((Iterable<?>) find.invoke(util, text, region, possible, Long.MAX_VALUE)).iterator().hasNext();
    }

    static String esc(String s) {
        StringBuilder b = new StringBuilder();
        for (char c : s.toCharArray()) {
            if (c >= 0x20 && c < 0x7f) b.append(c); else b.append(String.format("\\u%04X", (int) c));
        }
        return b.toString();
    }

    public static void main(String[] a) throws Exception {
        ClassLoader cl = new dalvik.system.PathClassLoader(a[0], LinkCheck.class.getClassLoader());
        Class<?> ws = cl.loadClass("com.android.mms.ui.WaveScroll");
        may = ws.getMethod("mayLinkPhone", CharSequence.class);
        Class<?> pnu = Class.forName("com.android.i18n.phonenumbers.PhoneNumberUtil");
        Class<?> len = Class.forName("com.android.i18n.phonenumbers.PhoneNumberUtil$Leniency");
        util = pnu.getMethod("getInstance").invoke(null);
        find = pnu.getMethod("findNumbers", CharSequence.class, String.class, len, long.class);
        possible = len.getField("POSSIBLE").get(null);
        int fuzzN = a.length > 1 ? Integer.parseInt(a[1]) : 3000;
        Random r = new Random(a.length > 2 ? Long.parseLong(a[2]) : 6);

        Method get = Class.forName("android.os.SystemProperties").getMethod("get", String.class, String.class);
        String prop = (String) get.invoke(null, "gsm.sim.operator.iso-country", "");
        String stockProp = (String) get.invoke(null, "debug.wave.scroll.stock", "");
        Object tm = Class.forName("android.telephony.TelephonyManager").getMethod("getDefault").invoke(null);
        String iso = (String) tm.getClass().getMethod("getSimCountryIso").invoke(tm);
        int sub = (Integer) Class.forName("android.telephony.SubscriptionManager").getMethod("getDefaultSubscriptionId").invoke(null);
        String region = iso.toUpperCase(java.util.Locale.US);
        System.out.println("country_prop=[" + prop + "] sim_country_iso=[" + iso + "] default_sub=" + sub
                + " stock_prop=[" + stockProp + "]");
        if ("1".equals(stockProp)) throw new IllegalStateException("debug.wave.scroll.stock=1: nothing to compare");

        List<String> texts = new ArrayList<>();
        for (String t : CORPUS) texts.add(t);
        Random fr = new Random(6);
        for (int i = 0; i < 400; i++) texts.add(ScrollFixture.body(fr, i));
        for (int i = 0; i < fuzzN; i++) texts.add(fuzz(r));

        int[] masks = { Linkify.WEB_URLS | Linkify.EMAIL_ADDRESSES | Linkify.PHONE_NUMBERS, Linkify.PHONE_NUMBERS };
        int compared = 0, skipped = 0, telLinked = 0, diff = 0, regionDiff = 0, emptyRegion = 0, shown = 0;
        boolean[] rs = new boolean[1], rn = new boolean[1];
        for (String t : texts) {
            boolean m = (Boolean) may.invoke(null, t);
            if (!m) skipped++;
            for (int mask : masks) {
                String s = links(t, mask, rs);
                String n = links(t, m ? mask : mask & ~Linkify.PHONE_NUMBERS, rn);
                compared++;
                if (rs[0] != rn[0] || !s.equals(n)) {
                    diff++;
                    if (shown++ < 15) System.out.println("DIFF mask=" + mask + " [" + esc(t) + "] stock=" + rs[0] + " " + esc(s) + " new=" + rn[0] + " " + esc(n));
                }
            }
            boolean tel = !links(t, Linkify.PHONE_NUMBERS, rs).isEmpty();
            if (tel) telLinked++;
            if (tel != finds(t, region)) {
                regionDiff++;
                if (shown++ < 15) System.out.println("REGION [" + esc(t) + "] linkify_tel=" + tel);
            }
            if (t.indexOf('+') < 0 && t.indexOf('\uFF0B') < 0 && finds(t, "")) {
                emptyRegion++;
                if (shown++ < 15) System.out.println("EMPTY_REGION [" + esc(t) + "]");
            }
            if (tel && !m) System.out.println("BUG skipped a linked text [" + esc(t) + "]");
        }
        System.out.println("texts=" + texts.size() + " comparisons=" + compared + " phone_pass_skipped=" + skipped
                + " with_tel_links=" + telLinked + " diffs=" + diff + " region_diffs=" + regionDiff
                + " empty_region_without_plus=" + emptyRegion);
        System.out.println(diff == 0 && regionDiff == 0 && emptyRegion == 0 ? "LINKCHECK_OK" : "LINKCHECK_FAIL");
    }
}
