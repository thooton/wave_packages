package com.android.mms.ui;

import android.content.Context;
import android.os.SystemClock;
import android.text.format.DateFormat;
import android.text.format.DateUtils;
import android.util.LruCache;

import java.util.Calendar;
import java.util.Locale;
import java.util.TimeZone;

/**
 * Fast, allocation-free drop-in replacement for stock MessageUtils.formatTimeStampString().
 * Eliminates 2x deprecated android.text.format.Time allocations + JNI timezone queries +
 * ICU DateUtils formatting on every inbox and conversation row bind.
 */
public final class WaveTimeFormat {
    private static final long MINUTE_MS = 60_000L;
    private static final long HOUR_MS = 3_600_000L;
    private static final long WEEK_MS = 604_800_000L;

    // Exact stock MessageUtils.formatTimeStampString flags:
    private static final int FLAGS_TODAY = 0x80b01;
    private static final int FLAGS_WEEK = 0x80b03;
    private static final int FLAGS_THIS_YEAR = 0x80b11;
    private static final int FLAGS_OTHER_YEAR = 0x80b14;

    // Stock string / plural resource IDs in BMms resources.arsc:
    private static final int STR_JUST_NOW = 0x7f070365;
    private static final int PLURAL_MINS_AGO = 0x7f0d0005;
    private static final int STR_TIMESTAMP_FORMAT = 0x7f070290;
    private static final int STR_ME_LABEL = 0x7f07012e;

    private static volatile String sMeLabel;
    private static volatile Locale sMeLabelLocale;

    /** Cached R.string.messagelist_sender_self ("Me") avoiding JNI AssetManager lookup per outgoing row/isMe(). */
    public static String meLabel(Context ctx) {
        Locale loc = Locale.getDefault();
        String s = sMeLabel;
        if (s == null || !loc.equals(sMeLabelLocale)) {
            s = ctx.getString(STR_ME_LABEL);
            sMeLabel = s;
            sMeLabelLocale = loc;
        }
        return s;
    }

    private static volatile String sGroupSep;
    private static volatile Locale sGroupSepLocale;

    /** Fast replacement for Context.getString(0x7f070290, contact, timestamp) avoiding java.util.Formatter per group row. */
    public static String formatGroupTimestamp(Context ctx, String contact, String timestamp) {
        Locale loc = Locale.getDefault();
        String sep = sGroupSep;
        if (sep == null || !loc.equals(sGroupSepLocale)) {
            String probe = ctx.getString(STR_TIMESTAMP_FORMAT, "\u0001", "\u0002");
            int i1 = probe.indexOf('\u0001');
            int i2 = probe.indexOf('\u0002');
            if (i1 == 0 && i2 > 1 && i2 == probe.length() - 1) {
                sep = probe.substring(1, i2);
            } else {
                sep = ""; // unusual locale ordering -> fall back below
            }
            sGroupSep = sep;
            sGroupSepLocale = loc;
        }
        if (sep.isEmpty()) {
            return ctx.getString(STR_TIMESTAMP_FORMAT, contact, timestamp);
        }
        String a = contact != null ? contact : "";
        String b = timestamp != null ? timestamp : "";
        return new StringBuilder(a.length() + sep.length() + b.length())
                .append(a).append(sep).append(b).toString();
    }

    private static final Object LOCK = new Object();
    // Written only under LOCK. Volatile so the lock-free fast path in ensureBoundaries()
    // sees whole values when the inbox prefetch formats from a worker thread.
    private static volatile long sDayStartMs;
    private static volatile long sDayEndMs;
    private static long sYearStartMs;
    private static long sYearEndMs;
    private static String sTzId;
    private static Locale sLocale;
    private static boolean sIs24Hour;
    private static volatile long sEnvCheckedAtUptime;
    private static int sCacheGeneration; // guarded by LOCK
    private static volatile String sJustNow;
    private static final LruCache<Long, String> CACHE = new LruCache<>(512);

    private WaveTimeFormat() {}

    public static String format(Context ctx, long when, boolean fullFormat) {
        long now = System.currentTimeMillis();
        ensureBoundaries(ctx, now);

        int flags;
        int bucket;
        long key;
        int generation;
        if (fullFormat) {
            flags = FLAGS_THIS_YEAR;
            bucket = 4;
            key = ((when / MINUTE_MS) << 3) | bucket;
            synchronized (LOCK) {
                String cached = CACHE.get(key);
                if (cached != null) return cached;
                generation = sCacheGeneration;
            }
        } else {
            long age = now - when;
            if (age < MINUTE_MS) {
                String s = sJustNow;
                if (s == null) {
                    synchronized (LOCK) {
                        s = sJustNow;
                        if (s == null) {
                            s = ctx.getResources().getString(STR_JUST_NOW);
                            sJustNow = s;
                        }
                    }
                }
                return s;
            }
            if (age < HOUR_MS) {
                int mins = (int) (age / MINUTE_MS);
                String fmt = ctx.getResources().getQuantityString(PLURAL_MINS_AGO, mins);
                return String.format(fmt, (long) mins);
            }
            // The inbox prefetch formats from a worker thread: read the day/year boundaries
            // under LOCK so a concurrent ensureBoundaries() update is never seen half-written.
            synchronized (LOCK) {
                if (when >= sDayStartMs && when < sDayEndMs) {
                    flags = FLAGS_TODAY;
                    bucket = 0;
                } else if (age < WEEK_MS) {
                    flags = FLAGS_WEEK;
                    bucket = 1;
                } else if (when >= sYearStartMs && when < sYearEndMs) {
                    flags = FLAGS_THIS_YEAR;
                    bucket = 2;
                } else {
                    flags = FLAGS_OTHER_YEAR;
                    bucket = 3;
                }
                // Minute granularity covers all formatted outputs (hours:mins / day / date).
                key = ((when / MINUTE_MS) << 3) | bucket;
                String cached = CACHE.get(key);
                if (cached != null) return cached;
                generation = sCacheGeneration;
            }
        }

        String formatted = DateUtils.formatDateTime(ctx, when, flags);
        synchronized (LOCK) {
            // DateUtils runs outside the cache lock. A worker that started before a timezone,
            // clock-format or date change must not refill the newly invalidated cache.
            if (generation == sCacheGeneration) CACHE.put(key, formatted);
        }
        return formatted;
    }

    /** Warm Calendar boundaries and ICU DateUtils off the main thread during startup. */
    public static void warm(Context ctx) {
        if (ctx == null) return;
        try {
            long now = System.currentTimeMillis();
            // 2 hours ago bypasses the <1h plurals path and warms ICU DateUtils.formatDateTime.
            format(ctx, now - 2L * HOUR_MS, false);
        } catch (Throwable ignored) {}
    }

    private static void ensureBoundaries(Context ctx, long now) {
        // Monotonic TTL: changing the wall clock backwards must not freeze environment checks.
        // Publish the check time last, after all boundaries are installed.
        long uptime = SystemClock.uptimeMillis();
        long checked = sEnvCheckedAtUptime;
        if (checked != 0L && uptime - checked < 5_000L && now >= sDayStartMs && now < sDayEndMs) {
            return;
        }
        synchronized (LOCK) {
            TimeZone tz = TimeZone.getDefault();
            String tzId = tz.getID();
            Locale locale = Locale.getDefault();
            boolean is24 = DateFormat.is24HourFormat(ctx);
            boolean envChanged = !tzId.equals(sTzId) || !locale.equals(sLocale) || is24 != sIs24Hour;
            boolean dayChanged = now < sDayStartMs || now >= sDayEndMs;
            if (!envChanged && !dayChanged) {
                sEnvCheckedAtUptime = uptime;
                return;
            }

            if (envChanged) {
                sTzId = tzId;
                sLocale = locale;
                sIs24Hour = is24;
                sJustNow = null;
            }
            sCacheGeneration++;
            CACHE.evictAll();

            Calendar cal = Calendar.getInstance(tz, locale);
            cal.setTimeInMillis(now);
            cal.set(Calendar.HOUR_OF_DAY, 0);
            cal.set(Calendar.MINUTE, 0);
            cal.set(Calendar.SECOND, 0);
            cal.set(Calendar.MILLISECOND, 0);
            sDayStartMs = cal.getTimeInMillis();
            cal.add(Calendar.DAY_OF_YEAR, 1);
            sDayEndMs = cal.getTimeInMillis();

            cal.setTimeInMillis(now);
            cal.set(Calendar.MONTH, Calendar.JANUARY);
            cal.set(Calendar.DAY_OF_MONTH, 1);
            cal.set(Calendar.HOUR_OF_DAY, 0);
            cal.set(Calendar.MINUTE, 0);
            cal.set(Calendar.SECOND, 0);
            cal.set(Calendar.MILLISECOND, 0);
            sYearStartMs = cal.getTimeInMillis();
            cal.add(Calendar.YEAR, 1);
            sYearEndMs = cal.getTimeInMillis();

            // Publish last so lock-free readers only pass once day/year boundaries are complete.
            sEnvCheckedAtUptime = uptime;
        }
    }
}
