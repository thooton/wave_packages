package com.android.providers.telephony;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.os.SystemClock;
import android.provider.Telephony;
import android.util.Log;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * content://mms-sms/search-message (the inbox Search screen), docs/fixes/performance/search.md.
 * Stock getSearchMessages with the contact thread lookup (getThreadIdByAddress) batched: one
 * canonical_addresses query per 100 numbers and one threads read instead of a canonical_addresses
 * scan and a threads scan per number. It builds the same thread id string, then runs stock's own
 * getConversationQueryString SQL with stock's arguments, so the rows are stock's.
 * debug.wave.search.stock=1 (and any failure of the lookup) keeps the stock code.
 */
public final class WaveSearchQuery {
    private WaveSearchQuery() {}

    private static final String TAG = "WaveSearch";
    private static final boolean LOG = Log.isLoggable(TAG, Log.DEBUG);
    private static final int CHUNK = 100;

    public static Cursor search(MmsSmsProvider provider, Uri uri, SQLiteDatabase db,
                                String smsTable, String pduTable) {
        if (stock()) return provider.ws_getSearchMessages(uri, db, smsTable, pduTable);
        long start = LOG ? SystemClock.uptimeMillis() : 0;
        String like, ids = "0";
        int mode;
        try {
            // Parameters and pattern exactly as stock getSearchMessages builds them.
            mode = Integer.parseInt(uri.getQueryParameter("search_mode"));
            like = "%" + provider.ws_addEscapeCharacter(uri.getQueryParameter("key_str")) + "%";
            if (mode == 1) {
                ids = threadIdsByAddress(db, provider.ws_strictPhoneCompare(),
                        uri.getQueryParameter("contact_addr"));
                if (ids.equals("0")) mode = 0;
            }
        } catch (RuntimeException e) {
            // Stock gives the same outcome (including its exception) for whatever failed here.
            Log.w(TAG, "search lookup failed, using stock", e);
            return provider.ws_getSearchMessages(uri, db, smsTable, pduTable);
        }
        Cursor c = db.rawQuery(provider.ws_getConversationQueryString(mode, smsTable, pduTable, ids),
                new String[]{like, like, like, like, like});
        if (LOG && c != null) {
            int rows = c.getCount();
            Log.d(TAG, "provider ms=" + (SystemClock.uptimeMillis() - start) + " mode=" + mode + " rows=" + rows);
        }
        return c;
    }

    /** Telephony.Mms.isEmailAddress (hidden), as stock getSingleThreadId calls it. */
    private static final Method IS_EMAIL = emailMethod();

    private static Method emailMethod() {
        try {
            return Telephony.Mms.class.getMethod("isEmailAddress", String.class);
        } catch (Throwable t) {
            return null;
        }
    }

    static boolean isEmail(String address) {
        try {
            return (Boolean) IS_EMAIL.invoke(null, address);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException(e);
        }
    }

    static boolean stock() {
        if (IS_EMAIL == null) return true;
        try {
            Method get = Class.forName("android.os.SystemProperties").getMethod("get", String.class, String.class);
            return "1".equals(get.invoke(null, "debug.wave.search.stock", ""));
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Stock getThreadIdByAddress: split on ',', skip null and "insert-address-token"; each
     * address maps to its lowest matching canonical_addresses _id (emails lower-cased and matched
     * exactly, other addresses by address=? OR PHONE_NUMBERS_EQUAL); the distinct ids ascending,
     * each replaced by its threads (WaveSearchIds.threadIds); "0" when no address is known.
     */
    static String threadIdsByAddress(SQLiteDatabase db, boolean strict, String str) {
        Set<Long> canonical = new HashSet<>();
        Set<String> phones = new HashSet<>();
        for (String address : str.split(",")) {
            if (address == null || address.equals("insert-address-token")) continue;
            if (isEmail(address)) {
                try (Cursor c = db.rawQuery("SELECT min(_id) FROM canonical_addresses WHERE address=?",
                        new String[]{address.toLowerCase()})) {
                    if (c.moveToFirst() && !c.isNull(0)) canonical.add(c.getLong(0));
                }
            } else {
                phones.add(address);
            }
        }
        List<String> list = new ArrayList<>(phones);
        for (int from = 0; from < list.size(); from += CHUNK) {
            List<String> chunk = list.subList(from, Math.min(list.size(), from + CHUNK));
            try (Cursor c = db.rawQuery(WaveSearchIds.canonicalSql(chunk.size(), strict),
                    chunk.toArray(new String[0]))) {
                while (c.moveToNext()) canonical.add(c.getLong(0));
            }
        }
        if (canonical.isEmpty()) return "0";
        long[] sorted = new long[canonical.size()];
        int n = 0;
        for (long id : canonical) sorted[n++] = id;
        Arrays.sort(sorted);
        long[] threads;
        String[] recipients;
        try (Cursor c = db.rawQuery("SELECT _id,recipient_ids FROM threads ORDER BY _id", null)) {
            threads = new long[c.getCount()];
            recipients = new String[threads.length];
            for (int i = 0; c.moveToNext(); i++) {
                threads[i] = c.getLong(0);
                recipients[i] = c.getString(1);
            }
        }
        return WaveSearchIds.threadIds(sorted, threads, recipients);
    }
}
