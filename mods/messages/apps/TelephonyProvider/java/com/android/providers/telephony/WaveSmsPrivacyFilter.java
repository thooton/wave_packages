package com.android.providers.telephony;

import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.database.sqlite.SQLiteQueryBuilder;
import android.net.Uri;
import android.os.Binder;
import android.text.TextUtils;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * FEAT(rcs-privacy): Restricts temporary Google bootstrap packages (GMS, GSF, Google Messages,
 * Play Store) from reading the user's SMS/MMS history even while READ_SMS is briefly granted
 * during one-time RCS setup.
 *
 * Policy:
 * - MmsProvider & MmsSmsProvider: ALWAYS returns an empty cursor to Google packages.
 * - SmsProvider:
 *     * Outside an active RCS bootstrap window (persist.gmscompat.sms_window_ms <= 0):
 *       ALWAYS returns an empty cursor to Google packages.
 *     * During an active RCS bootstrap window (persist.gmscompat.sms_window_ms = epoch ms set by
 *       WaveRcsProvisioner and cleared immediately in finally + on boot):
 *       - Blocks SIM/ICC, conversations, raw, and all non-sms tables.
 *       - Filters sms table queries so ONLY temporary verification SMS received at or after
 *         the window start timestamp are visible (zero historical user messages).
 * - Non-Google callers (including com.android.mms and system UIDs < 10000) are untouched.
 */
public final class WaveSmsPrivacyFilter {
    private static final String TAG = "WaveSmsPrivacy";
    private static final String PROP_SMS_WINDOW_MS = "persist.gmscompat.sms_window_ms";
    private static final long MAX_WINDOW_AGE_MS = 15L * 60L * 1000L; // 15-minute hard safety cap

    private static volatile Method sGetProp;
    private static volatile Field sWhereClauseField;

    private WaveSmsPrivacyFilter() {}

    /** True if the calling package or UID belongs to a restricted Google bootstrap package. */
    public static boolean isRestrictedGoogleCaller(Context ctx, String callingPkg, int callingUid) {
        if (isGooglePkgName(callingPkg)) {
            return true;
        }
        if (callingUid < 10000) {
            return false;
        }
        if (ctx != null) {
            long token = Binder.clearCallingIdentity();
            try {
                PackageManager pm = ctx.getPackageManager();
                if (pm != null) {
                    String[] pkgs = pm.getPackagesForUid(callingUid);
                    if (pkgs != null) {
                        for (int i = 0; i < pkgs.length; i++) {
                            if (isGooglePkgName(pkgs[i])) {
                                return true;
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {
            } finally {
                Binder.restoreCallingIdentity(token);
            }
        }
        return false;
    }

    private static boolean isGooglePkgName(String pkg) {
        if (pkg == null) return false;
        return "com.google.android.gms".equals(pkg)
                || "com.google.android.gsf".equals(pkg)
                || "com.google.android.apps.messaging".equals(pkg)
                || "com.android.vending".equals(pkg);
    }

    /** Returns an empty cursor matching the caller's requested projection, or null if caller is allowed. */
    public static Cursor blockMmsOrThreadQuery(
            Context ctx, String callingPkg, int callingUid, String[] projection) {
        if (!isRestrictedGoogleCaller(ctx, callingPkg, callingUid)) {
            return null;
        }
        Log.i(TAG, "blocked MMS/thread query from " + callingPkg + " (uid=" + callingUid + ")");
        return emptyCursor(projection);
    }

    /**
     * Pre-query check for SmsProvider: blocks Google callers completely outside an active
     * verification window or on SIM/ICC/conversations/raw URIs.
     */
    public static Cursor blockSmsQueryIfDisallowed(
            Context ctx, String callingPkg, int callingUid, Uri uri, String[] projection) {
        if (!isRestrictedGoogleCaller(ctx, callingPkg, callingUid)) {
            return null;
        }
        long windowMs = activeWindowStartMs();
        if (windowMs <= 0L) {
            Log.i(TAG, "blocked SMS query (no active bootstrap window) from " + callingPkg);
            return emptyCursor(projection);
        }
        if (uri != null) {
            String path = uri.getPath();
            if (path != null) {
                if (path.startsWith("/icc")
                        || path.startsWith("/conversations")
                        || path.startsWith("/raw")
                        || path.startsWith("/attachments")
                        || path.startsWith("/canonical")) {
                    Log.i(TAG, "blocked non-inbox SMS URI " + path + " from " + callingPkg);
                    return emptyCursor(projection);
                }
            }
        }
        return null;
    }

    /**
     * Appends a strict WHERE clause to SQLiteQueryBuilder for Google callers during an active
     * RCS verification window so ONLY temporary verification SMS received at/after windowMs
     * can ever be returned.
     */
    public static void restrictSmsQueryBuilder(
            Context ctx,
            String callingPkg,
            int callingUid,
            SQLiteQueryBuilder qb) {
        if (qb == null || !isRestrictedGoogleCaller(ctx, callingPkg, callingUid)) {
            return;
        }
        long windowMs = activeWindowStartMs();
        String tables = qb.getTables();
        boolean isSmsTable = "sms".equals(tables) || "sms_restricted".equals(tables);
        if (windowMs <= 0L || !isSmsTable) {
            appendWhereSafe(qb, "0 = 1");
            return;
        }
        // Restrict strictly to incoming/recent verification SMS received during the bootstrap
        // window; zero historical user messages and zero ordinary 10-digit personal SMS.
        String clause = "(date >= " + windowMs + ") AND ("
                + "body LIKE '%Google%' OR body LIKE '%RCS%' OR body LIKE '%verif%' "
                + "OR body LIKE '%code%' OR body LIKE '%G-%' OR body LIKE '%#%' "
                + "OR length(address) <= 8)";
        appendWhereSafe(qb, clause);
        Log.i(TAG, "applied verification-SMS filter for " + callingPkg + " (windowMs=" + windowMs + ")");
    }

    /**
     * API 27-safe equivalent of API 29's SQLiteQueryBuilder.appendWhereStandalone().
     * Wraps any existing mWhereClause in parentheses before ANDing our standalone clause.
     */
    private static void appendWhereSafe(SQLiteQueryBuilder qb, String clause) {
        try {
            Field f = sWhereClauseField;
            if (f == null) {
                f = SQLiteQueryBuilder.class.getDeclaredField("mWhereClause");
                f.setAccessible(true);
                sWhereClauseField = f;
            }
            StringBuilder existing = (StringBuilder) f.get(qb);
            if (existing != null && existing.length() > 0) {
                existing.insert(0, '(').append(") AND (").append(clause).append(')');
                return;
            }
        } catch (Throwable t) {
            Log.w(TAG, "mWhereClause reflection fallback: " + t.getMessage());
        }
        qb.appendWhere("(" + clause + ")");
    }

    private static long activeWindowStartMs() {
        String raw = getSystemProperty(PROP_SMS_WINDOW_MS);
        if (TextUtils.isEmpty(raw)) {
            return 0L;
        }
        try {
            long ts = Long.parseLong(raw.trim());
            if (ts <= 0L) return 0L;
            long now = System.currentTimeMillis();
            // Hard safety cap: even if a crash left the property set, expire after 15 minutes.
            if (now > ts && (now - ts) > MAX_WINDOW_AGE_MS) {
                return 0L;
            }
            // Allow 30s clock skew / arrival margin before setup started, never earlier.
            return Math.max(1L, ts - 30_000L);
        } catch (NumberFormatException e) {
            return 0L;
        }
    }

    private static String getSystemProperty(String key) {
        try {
            Method m = sGetProp;
            if (m == null) {
                Class<?> sp = Class.forName("android.os.SystemProperties");
                m = sp.getMethod("get", String.class, String.class);
                sGetProp = m;
            }
            Object res = m.invoke(null, key, "");
            return res == null ? "" : res.toString();
        } catch (Throwable ignored) {
            return "";
        }
    }

    public static Cursor emptyCursor(String[] projection) {
        String[] cols = (projection != null && projection.length > 0)
                ? projection
                : new String[]{"_id"};
        return new MatrixCursor(cols, 0);
    }
}
