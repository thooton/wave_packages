import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.IBinder;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/**
 * Test helper for composer_lengths.py and composer_ab.sh
 * (docs/fixes/performance/composer-typing.md): the SMS draft of one test conversation, through
 * the telephony provider, without shell quoting.
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ComposerDraft set <thread> <address> <hexUtf8>
 *   ... ComposerDraft get <thread>     prints DRAFT <utf16 length> <sha1 of UTF-8 body, 12 hex> (or DRAFT none)
 *   ... ComposerDraft clear <thread>
 *   ... ComposerDraft sent <thread> <sinceMs>   rows the composer stored since then (send check):
 *       per SMS row SMS <type> <utf16 length> <sha1 12 hex>, then MMS <pdu rows of the thread since then>
 *   ... ComposerDraft purge <thread> <sinceMs>  deletes those SMS and MMS rows
 *
 * set/clear/purge: as shell, with `appops set com.android.shell WRITE_SMS allow` (writes through the
 * provider). get/sent: as root (su -c), read-only from the database. Prints no message content.
 */
public class ComposerDraft {
    static final String PKG = "com.android.shell";

    static Object am;
    static Method getExt, remove;

    static Object provider(String authority, IBinder token) throws Exception {
        Object holder = getExt.invoke(am, authority, 0, token);
        return holder.getClass().getField("provider").get(holder);
    }

    static Method find(Object provider, String name, int n, Class<?> third) {
        for (Method m : provider.getClass().getMethods()) {
            Class<?>[] p = m.getParameterTypes();
            if (m.getName().equals(name) && p.length == n && (third == null || p[3] == third)) return m;
        }
        return null;
    }

    static Cursor query(Object provider, Uri uri, String[] proj, String where, String order) throws Exception {
        Method q = find(provider, "query", 6, String.class);
        if (q != null) return (Cursor) q.invoke(provider, PKG, uri, proj, where, null, order);
        q = find(provider, "query", 5, android.os.Bundle.class);
        android.os.Bundle b = new android.os.Bundle();
        b.putString("android:query-arg-sql-selection", where);
        if (order != null) b.putString("android:query-arg-sql-sort-order", order);
        return (Cursor) q.invoke(provider, PKG, uri, proj, b, null);
    }

    /** Reads go to the database itself (read-only, root): the provider hides drafts from non-default apps. */
    static android.database.sqlite.SQLiteDatabase openDb() {
        return android.database.sqlite.SQLiteDatabase.openDatabase(
                "/data/user_de/0/com.android.providers.telephony/databases/mmssms.db", null,
                android.database.sqlite.SQLiteDatabase.OPEN_READONLY);
    }

    static String digest(String body) throws Exception {
        byte[] h = MessageDigest.getInstance("SHA-1").digest(body.getBytes(StandardCharsets.UTF_8));
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < 6; i++) s.append(String.format("%02x", h[i]));
        return s.toString();
    }

    public static void main(String[] args) throws Exception {
        String cmd = args[0];
        long thread = Long.parseLong(args[1]);
        Uri drafts = Uri.parse("content://sms/draft");
        if (cmd.equals("sent") || cmd.equals("purge")) {
            sent(cmd, thread, Long.parseLong(args[2]));
            return;
        }
        Object am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        IBinder token = new Binder();
        Method getExt = null, remove = null;
        for (Method m : am.getClass().getMethods()) {
            if (m.getName().equals("getContentProviderExternal")) getExt = m;
            if (m.getName().equals("removeContentProviderExternal")) remove = m;
        }
        Object holder = getExt.invoke(am, drafts.getAuthority(), 0, token);
        Field f = holder.getClass().getField("provider");
        Object provider = f.get(holder);
        Method insert = null, delete = null, query = null;
        for (Method m : provider.getClass().getMethods()) {
            Class<?>[] p = m.getParameterTypes();
            if (m.getName().equals("insert") && p.length == 3) insert = m;
            if (m.getName().equals("delete") && p.length == 4) delete = m;
            if (m.getName().equals("query") && p.length == 6 && p[3] == String.class) query = m;
            if (query == null && m.getName().equals("query") && p.length == 5 && p[3] == android.os.Bundle.class) query = m;
        }
        String where = "thread_id=" + thread + " AND type=3";
        try {
            if (cmd.equals("set") || cmd.equals("clear")) {
                int d = (Integer) delete.invoke(provider, PKG, Uri.parse("content://sms"), where, null);
                System.out.println("cleared=" + d);
            }
            if (cmd.equals("set")) {
                String body = new String(hex(args[3]), StandardCharsets.UTF_8);
                ContentValues v = new ContentValues();
                v.put("thread_id", thread);
                v.put("address", args[2]);
                v.put("body", body);
                v.put("date", System.currentTimeMillis());
                v.put("type", 3);
                Object u = insert.invoke(provider, PKG, drafts, v);
                System.out.println("draft=" + (u != null ? 1 : 0) + " len=" + body.length());
            }
            if (cmd.equals("get")) {
                try (android.database.sqlite.SQLiteDatabase db = openDb();
                     Cursor c = db.rawQuery("SELECT body FROM sms WHERE thread_id=? AND type=3 ORDER BY _id DESC",
                             new String[] {String.valueOf(thread)})) {
                    if (!c.moveToFirst()) System.out.println("DRAFT none");
                    else {
                        String body = c.getString(0) == null ? "" : c.getString(0);
                        System.out.println("DRAFT " + body.length() + " " + digest(body) + " rows=" + c.getCount());
                    }
                }
            }
        } finally {
            remove.invoke(am, drafts.getAuthority(), token);
        }
    }

    static void sent(String cmd, long thread, long since) throws Exception {
        am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        for (Method m : am.getClass().getMethods()) {
            if (m.getName().equals("getContentProviderExternal")) getExt = m;
            if (m.getName().equals("removeContentProviderExternal")) remove = m;
        }
        IBinder token = new Binder();
        Object sms = provider("sms", token), mms = provider("mms", token);
        String smsWhere = "thread_id=" + thread + " AND type!=3 AND date>=" + since;
        String mmsWhere = "thread_id=" + thread + " AND date>=" + (since / 1000);   // pdu dates are seconds
        try {
            if (cmd.equals("purge")) {
                Method del = find(sms, "delete", 4, null);
                System.out.println("purged sms=" + del.invoke(sms, PKG, Uri.parse("content://sms"), smsWhere, null)
                        + " mms=" + find(mms, "delete", 4, null).invoke(mms, PKG, Uri.parse("content://mms"), mmsWhere, null));
                return;
            }
            try (android.database.sqlite.SQLiteDatabase db = openDb()) {
                try (Cursor c = db.rawQuery("SELECT type, body FROM sms WHERE " + smsWhere + " ORDER BY _id", null)) {
                    while (c.moveToNext()) {
                        String body = c.getString(1) == null ? "" : c.getString(1);
                        System.out.println("SMS " + c.getInt(0) + " " + body.length() + " " + digest(body));
                    }
                }
                try (Cursor c = db.rawQuery("SELECT count(*) FROM pdu WHERE " + mmsWhere, null)) {
                    c.moveToFirst();
                    System.out.println("MMS " + c.getInt(0));
                }
            }
        } finally {
            remove.invoke(am, "sms", token);
            remove.invoke(am, "mms", token);
        }
    }

    static byte[] hex(String s) {
        byte[] b = new byte[s.length() / 2];
        for (int i = 0; i < b.length; i++) b[i] = (byte) Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
        return b;
    }
}
