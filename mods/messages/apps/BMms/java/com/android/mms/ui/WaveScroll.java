package com.android.mms.ui;

import android.text.Spanned;
import android.text.style.URLSpan;
import android.util.Log;

import com.android.i18n.phonenumbers.PhoneNumberUtil;

import java.lang.reflect.Method;
import java.util.Locale;

/**
 * PERF(scroll): keypad scrolling through a long conversation builds each row that comes into view
 * on the main thread, inside the key event (ListView.arrowScroll). The body TextViews have
 * autoLink, and Linkify's phone-number pass starts with TelephonyManager.getSimCountryIso(), which
 * resolves the default subscription and its phone slot over binder (two ISub calls) before it reads
 * the gsm.sim.operator.iso-country property and runs PhoneNumberUtil.findNumbers(text,
 * COUNTRY.toUpperCase(Locale.US), POSSIBLE, Long.MAX_VALUE).
 *
 * {@link #mayLinkPhone} answers "could that pass add a link here?" without asking telephony and
 * without caching anything about subscriptions: whatever the default subscription is (a SIM, no
 * SIM, an unknown or invalid subscription, a slot past the property's entries), the country Linkify
 * uses is one of the property's comma-separated entries or "" (TelephonyManager.getTelephonyProperty
 * falls back to ""). The property is read fresh on every call and the same number finder runs for
 * every entry; for "" it runs only when the text has a plus sign, because with an invalid region
 * PhoneNumberUtil parses nothing that doesn't start with one (checkRegionForParsing). Only when
 * every possible country finds no number does the caller drop Linkify.PHONE_NUMBERS from that text's
 * mask; then Linkify's phone pass would have added nothing and the links come out the same. A text
 * that already carries URLSpans keeps the stock pass (Linkify removes them; skipping Linkify would
 * not). Any failure keeps the stock pass for good.
 *
 * Bubble grouping (MessageItem.canClusterWithMessage) asks isSameSub, which calls
 * SubscriptionManager.getDefaultSubscriptionId() over binder for messages stored without a
 * subscription, before the two cheap checks. The smali evaluates the same three side-effect-free
 * checks with isSameSub last, so it is only asked when the others pass (stock otherwise).
 *
 * debug.wave.scroll.stock=1 restores the stock code for both (measurement A/B in one boot,
 * tools/testing/scroll_bench.py --arms new,stock; tools/testing/LinkCheck.java compares links).
 */
public final class WaveScroll {
    private WaveScroll() {}

    private static final String TAG = "WaveScroll";
    static final String COUNTRY_PROP = "gsm.sim.operator.iso-country";

    private static volatile boolean sBroken;
    private static Method sPropGet;

    private static String prop(String key) throws Exception {
        Method m = sPropGet;
        if (m == null) {
            m = Class.forName("android.os.SystemProperties").getMethod("get", String.class, String.class);
            sPropGet = m;
        }
        String v = (String) m.invoke(null, key, "");
        return v == null ? "" : v;
    }

    /** debug.wave.scroll.stock=1: the stock calls (A/B arm). */
    public static boolean stock() {
        try {
            return "1".equals(prop("debug.wave.scroll.stock"));
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean hasPlus(String s) {
        return s.indexOf('+') >= 0 || s.indexOf('\uFF0B') >= 0;
    }

    /**
     * Whether Linkify.PHONE_NUMBERS can add a link to text: false only when Linkify's own number
     * finder finds no number in it for every country Linkify could use. True when unsure.
     */
    public static boolean mayLinkPhone(CharSequence text) {
        if (sBroken || stock()) return true;
        try {
            if (text instanceof Spanned && ((Spanned) text).getSpans(0, text.length(), URLSpan.class).length != 0) {
                return true;
            }
            return mayLinkPhone(text.toString(), prop(COUNTRY_PROP));
        } catch (Throwable t) {
            Log.w(TAG, "mayLinkPhone", t);
            sBroken = true;
            return true;
        }
    }

    /** The check for one value of gsm.sim.operator.iso-country (also used by LinkCheck). */
    public static boolean mayLinkPhone(String s, String countries) {
        PhoneNumberUtil util = PhoneNumberUtil.getInstance();
        // getTelephonyProperty: values = prop.split(","), values[phoneId] when in range, else "".
        String[] values = countries.length() > 0 ? countries.split(",") : new String[0];
        for (int i = 0; i < values.length; i++) {
            values[i] = values[i].toUpperCase(Locale.US);
            boolean seen = values[i].isEmpty(); // "" is the last check below
            for (int j = 0; j < i && !seen; j++) seen = values[j].equals(values[i]);
            if (!seen && util.findNumbers(s, values[i], PhoneNumberUtil.Leniency.POSSIBLE, Long.MAX_VALUE)
                    .iterator().hasNext()) {
                return true;
            }
        }
        // No SIM, an invalid or unknown subscription, or a slot past the entries: the country is "".
        return hasPlus(s)
                && util.findNumbers(s, "", PhoneNumberUtil.Leniency.POSSIBLE, Long.MAX_VALUE).iterator().hasNext();
    }
}
