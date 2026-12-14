package com.android.mms.ui;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.util.Log;

import com.android.mms.wave.WaveIMessageDb;

/**
 * Adds the service that carried a message to the Message details text, as a "Service:" line right
 * under "Type:": iMessage or RCS for messages sent or received through Modern messaging (they are
 * in the iMessage store under their Apple or "rcs:" id), SMS or MMS for the rest. Messages still
 * waiting in the outbox (or failed) get no line, since their service isn't settled yet.
 * Called from MessageUtils.getMessageDetails.
 */
public final class WaveMessageDetails {
    private static final String TAG = "WaveMessageDetails";

    /** Sms.TYPE / Mms.MESSAGE_BOX: inbox and sent. */
    private static final int BOX_INBOX = 1;
    private static final int BOX_SENT = 2;

    private WaveMessageDetails() {}

    public static String withService(Context ctx, Cursor cursor, String details) {
        if (details == null || details.isEmpty() || ctx == null || cursor == null) return details;
        try {
            String service = service(ctx, cursor);
            if (service == null) return details;
            return insertLine(details, "Service: " + service);
        } catch (Throwable t) {
            Log.w(TAG, "withService", t);
            return details;
        }
    }

    /** "iMessage", "RCS", "SMS", "MMS", or null when it isn't known (yet). */
    static String service(Context ctx, Cursor cursor) {
        boolean mms = "mms".equals(cursor.getString(0));
        long id = getLong(cursor, "_id", 1);
        if (id <= 0) return null;
        Uri row = Uri.parse("content://" + (mms ? "mms" : "sms") + "/" + id);
        WaveIMessageDb.Msg m = WaveIMessageDb.get(ctx).byUri(row);
        if (m != null) return isRcsId(m.appleId) || isRcsId(m.guid) ? "RCS" : "iMessage";
        int box = (int) getLong(cursor, mms ? "msg_box" : "type", -1);
        if (box == BOX_INBOX || box == BOX_SENT) return mms ? "MMS" : "SMS";
        return null;
    }

    /** {@code details} with {@code line} after its first line ("Type: ..."). */
    static String insertLine(String details, String line) {
        int nl = details.indexOf('\n');
        if (nl < 0) return details + "\n" + line;
        return details.substring(0, nl + 1) + line + details.substring(nl);
    }

    static boolean isRcsId(String id) {
        return id != null && id.regionMatches(true, 0, "rcs:", 0, 4);
    }

    private static long getLong(Cursor c, String column, int fallbackIndex) {
        int i = c.getColumnIndex(column);
        if (i < 0) i = fallbackIndex;
        if (i < 0 || i >= c.getColumnCount() || c.isNull(i)) return -1L;
        return c.getLong(i);
    }
}
