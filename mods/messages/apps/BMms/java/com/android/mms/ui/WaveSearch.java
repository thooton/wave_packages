package com.android.mms.ui;

import android.app.ListActivity;
import android.content.Context;
import android.database.Cursor;
import android.os.SystemClock;
import android.provider.ContactsContract;
import android.text.TextUtils;
import android.util.Log;
import android.view.ViewTreeObserver;
import android.widget.ListView;

import com.android.mms.wave.Wave;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Inbox Search screen (SearchConversationActivity), docs/fixes/performance/search.md.
 *
 * Stock MessageUtils.getAddressByName ran one Phone query per contact whose name contains the
 * typed text; ContactsProvider's general Data query costs ~0.15 s each on the XP3800, so one
 * typed letter matching 100 contacts took ~16 s. This runs the same name query and one Phone
 * query for all of those contacts, then builds the stock string from the same per-contact
 * numbers. debug.wave.search.stock=1 restores the stock lookup (measurement A/B).
 *
 * log.tag.WaveSearch=DEBUG (read at app start) logs timings and counts only: never the typed
 * text, names or numbers.
 */
public final class WaveSearch {
    private static final String TAG = "WaveSearch";
    static final boolean LOG = Log.isLoggable(TAG, Log.DEBUG);
    private static final int CHUNK = 500;
    private static long typedAt;

    private WaveSearch() {}

    static boolean stock() {
        return "1".equals(Wave.prop("debug.wave.search.stock"));
    }

    /** Same result as MessageUtils.getAddressByName, in two Contacts queries. */
    public static String addressByName(Context context, String str) {
        long start = LOG ? SystemClock.uptimeMillis() : 0;
        String out;
        int contacts = -1;
        boolean stock = stock();
        if (stock) {
            out = MessageUtils.getAddressByName(context, str);
        } else if (TextUtils.isEmpty(str)) {
            out = "";
        } else {
            List<Long> raw = new ArrayList<>();
            try (Cursor c = context.getContentResolver().query(ContactsContract.Data.CONTENT_URI,
                    new String[]{"raw_contact_id"},
                    "mimetype =? AND data1 like '%" + str.replace("'", "''") + "%' ",
                    new String[]{"vnd.android.cursor.item/name"}, null)) {
                if (c == null) return "";
                int col = c.getColumnIndex("raw_contact_id");
                while (c.moveToNext()) raw.add(c.getLong(col));
            }
            contacts = raw.size();
            Map<Long, String> numbers = phones(context, new ArrayList<>(new LinkedHashSet<>(raw)));
            // The stock string: each contact's numbers joined by ',', contacts joined by ','
            // once the string is nonempty (so a contact without numbers can add an empty entry).
            StringBuilder sb = new StringBuilder();
            for (Long id : raw) {
                if (sb.length() > 0) sb.append(",");
                String n = numbers.get(id);
                if (n != null) sb.append(n);
            }
            out = sb.toString();
        }
        if (LOG) {
            Log.d(TAG, "contacts ms=" + (SystemClock.uptimeMillis() - start) + " matches=" + contacts
                    + " stock=" + stock);
        }
        return out;
    }

    /** Stock queryPhoneNumbersWithRaw for each raw contact: its nonempty numbers joined by ','. */
    private static Map<Long, String> phones(Context context, List<Long> raw) {
        Map<Long, String> out = new HashMap<>();
        for (int from = 0; from < raw.size(); from += CHUNK) {
            List<Long> chunk = raw.subList(from, Math.min(raw.size(), from + CHUNK));
            try (Cursor q = context.getContentResolver().query(
                    ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
                    new String[]{"raw_contact_id", "data1"},
                    "raw_contact_id IN (" + TextUtils.join(",", chunk) + ")", null, null)) {
                if (q == null) continue;
                int idCol = q.getColumnIndex("raw_contact_id"), numCol = q.getColumnIndex("data1");
                while (q.moveToNext()) {
                    String number = q.getString(numCol);
                    if (TextUtils.isEmpty(number)) continue;
                    long id = q.getLong(idCol);
                    String have = out.get(id);
                    out.put(id, have == null ? number : have + "," + number);
                }
            }
        }
        return out;
    }

    /** SearchConversationActivity.updateViews: the search text changed. */
    public static void typed(CharSequence text) {
        if (!LOG) return;
        typedAt = SystemClock.uptimeMillis();
        Log.d(TAG, "typed len=" + (text == null ? 0 : text.length()));
    }

    /** After the result cursor is in the list: log when that list is about to draw. */
    public static void shown(ListActivity activity, Cursor cursor) {
        if (!LOG) return;
        final long since = typedAt;
        final int rows = cursor == null ? -1 : cursor.getCount();
        final ListView list = activity.getListView();
        list.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
            @Override public boolean onPreDraw() {
                list.getViewTreeObserver().removeOnPreDrawListener(this);
                Log.d(TAG, "results ms=" + (SystemClock.uptimeMillis() - since) + " rows=" + rows
                        + " children=" + list.getChildCount());
                return true;
            }
        });
        list.invalidate();
    }
}
