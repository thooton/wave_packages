import android.content.ContentResolver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * Root-only search benchmark: replays exactly what the inbox Search screen
 * (SearchConversationActivity) does for one typed string, against the live providers, and times it.
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SearchBench <runs> <query>...
 *
 * Per query: contacts = MessageUtils.getAddressByName (name LIKE, then one phone query per raw
 * contact), provider = content://mms-sms/search-message (search_mode 1 with the contact numbers,
 * else 0) read to the end, as the list does. Prints medians and a digest of every result row
 * (all columns, in order) so a change can be checked for identical results. Never prints
 * names, numbers or message text.
 */
public class SearchBench {
    static Object am;
    static IBinder token = new Binder();
    static final String PKG = "com.android.mms";

    static Object provider(String authority) throws Exception {
        Method getExt = null;
        for (Method m : am.getClass().getMethods())
            if (m.getName().equals("getContentProviderExternal")) getExt = m;
        Object holder = getExt.invoke(am, authority, 0, token);
        Field f = holder.getClass().getField("provider");
        return f.get(holder);
    }

    static Method queryMethod(Object p) {
        for (Method m : p.getClass().getMethods())
            if (m.getName().equals("query") && m.getParameterTypes().length == 5) return m;
        throw new IllegalStateException("no query");
    }

    static Cursor query(Object p, Uri uri, String[] proj, String sel, String[] args, String order) throws Exception {
        Bundle b = new Bundle(); // ContentResolver.createSqlQueryBundle (API 26)
        if (sel != null) b.putString("android:query-arg-sql-selection", sel);
        if (args != null) b.putStringArray("android:query-arg-sql-selection-args", args);
        if (order != null) b.putString("android:query-arg-sql-sort-order", order);
        return (Cursor) queryMethod(p).invoke(p, PKG, uri, proj, b, null);
    }

    static Object contacts, mmssms;

    /** Same queries as stock MessageUtils.getAddressByName / queryPhoneNumbersWithRaw. */
    static String addressByName(String str) throws Exception {
        if (str.isEmpty()) return "";
        Cursor c = query(contacts, Uri.parse("content://com.android.contacts/data"), new String[]{"raw_contact_id"},
                "mimetype =? AND data1 like '%" + str.replace("'", "''") + "%' ",
                new String[]{"vnd.android.cursor.item/name"}, null);
        if (c == null) return "";
        StringBuilder sb = new StringBuilder();
        try {
            while (c.moveToNext()) {
                long raw = c.getLong(c.getColumnIndex("raw_contact_id"));
                if (sb.length() > 0) sb.append(",");
                sb.append(phones(raw));
            }
        } finally { c.close(); }
        return sb.toString();
    }

    static String phones(long raw) throws Exception {
        Cursor q = query(contacts, Uri.parse("content://com.android.contacts/data/phones"), new String[]{"data1"},
                "raw_contact_id = " + raw, null, null);
        String s = "";
        if (q == null) return s;
        try {
            int n = 0;
            while (q.moveToNext()) {
                String v = q.getString(q.getColumnIndex("data1"));
                if (v == null || v.isEmpty()) continue;
                s = n != 0 ? s + "," + v : v;
                n++;
            }
        } finally { q.close(); }
        return s;
    }

    /** WaveSearch.addressByName (Messages Improved): the same name query, one Phone query. */
    static String addressByNameBatched(String str) throws Exception {
        if (str.isEmpty()) return "";
        List<Long> raw = new ArrayList<>();
        Cursor c = query(contacts, Uri.parse("content://com.android.contacts/data"), new String[]{"raw_contact_id"},
                "mimetype =? AND data1 like '%" + str.replace("'", "''") + "%' ",
                new String[]{"vnd.android.cursor.item/name"}, null);
        if (c == null) return "";
        try { while (c.moveToNext()) raw.add(c.getLong(c.getColumnIndex("raw_contact_id"))); } finally { c.close(); }
        java.util.Map<Long, String> numbers = new java.util.HashMap<>();
        List<Long> ids = new ArrayList<>(new java.util.LinkedHashSet<>(raw));
        if (!ids.isEmpty()) {
            StringBuilder in = new StringBuilder();
            for (Long id : ids) in.append(in.length() > 0 ? "," : "").append(id);
            Cursor q = query(contacts, Uri.parse("content://com.android.contacts/data/phones"),
                    new String[]{"raw_contact_id", "data1"}, "raw_contact_id IN (" + in + ")", null, null);
            if (q != null) try {
                while (q.moveToNext()) {
                    String n = q.getString(1);
                    if (n == null || n.isEmpty()) continue;
                    String have = numbers.get(q.getLong(0));
                    numbers.put(q.getLong(0), have == null ? n : have + "," + n);
                }
            } finally { q.close(); }
        }
        StringBuilder sb = new StringBuilder();
        for (Long id : raw) {
            if (sb.length() > 0) sb.append(",");
            String n = numbers.get(id);
            if (n != null) sb.append(n);
        }
        return sb.toString();
    }

    /** What the provider's getThreadIdByAddress depends on: the set of split addresses. */
    static java.util.Set<String> addressSet(String s) {
        return new java.util.TreeSet<>(java.util.Arrays.asList(s.split(",")));
    }

    static long rows;
    static String digest;

    static void search(String key, String addr) throws Exception {
        int mode = addr == null || addr.isEmpty() ? 0 : 1;
        Uri uri = Uri.parse("content://mms-sms/search-message").buildUpon()
                .appendQueryParameter("search_mode", Integer.toString(mode))
                .appendQueryParameter("key_str", key)
                .appendQueryParameter("contact_addr", addr).build();
        Cursor c = query(mmssms, uri, null, null, null, "date DESC");
        MessageDigest md = MessageDigest.getInstance("SHA-1");
        rows = 0;
        try {
            int cols = c.getColumnCount();
            while (c.moveToNext()) {
                rows++;
                for (int i = 0; i < cols; i++) {
                    String v = c.getString(i);
                    md.update((v == null ? "\u0000N" : v).getBytes("UTF-8"));
                    md.update((byte) 1);
                }
                md.update((byte) 2);
            }
        } finally { c.close(); }
        StringBuilder h = new StringBuilder();
        for (byte b : md.digest()) h.append(String.format("%02x", b));
        digest = h.substring(0, 12);
    }

    static double median(List<Double> v) {
        List<Double> s = new ArrayList<>(v); Collections.sort(s);
        int n = s.size();
        return n % 2 == 1 ? s.get(n / 2) : (s.get(n / 2 - 1) + s.get(n / 2)) / 2;
    }

    public static void main(String[] args) throws Exception {
        try {
            run(args);
        } catch (Throwable t) {
            t.printStackTrace(System.out);
        }
        System.out.flush();
    }

    static void run(String[] args) throws Exception {
        int runs;
        am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        contacts = provider("com.android.contacts");
        mmssms = provider("mms-sms");
        boolean batched = args[0].startsWith("b");
        if (batched) args[0] = args[0].substring(1);
        runs = Integer.parseInt(args[0]);
        System.out.println((batched ? "batched contacts " : "stock contacts ") + "query\tcontacts_ms\tprovider_ms\ttotal_ms(min..max)\tmode\tnumbers\trows\tdigest\taddress-set");
        for (int a = 1; a < args.length; a++) {
            String q = args[a];
            List<Double> tc = new ArrayList<>(), tp = new ArrayList<>(), tt = new ArrayList<>();
            String addr = "";
            for (int r = 0; r < runs + 1; r++) { // first run warms caches and is dropped
                long t0 = System.nanoTime();
                addr = batched ? addressByNameBatched(q) : addressByName(q);
                long t1 = System.nanoTime();
                search(q, addr);
                long t2 = System.nanoTime();
                if (r == 0) continue;
                tc.add((t1 - t0) / 1e6); tp.add((t2 - t1) / 1e6); tt.add((t2 - t0) / 1e6);
            }
            int numbers = addr.isEmpty() ? 0 : addr.split(",").length;
            String same = "";
            if (batched) {
                String ref = addressByName(q);
                same = ref.isEmpty() == addr.isEmpty() && addressSet(ref).equals(addressSet(addr)) ? "same" : "DIFFERENT";
            }
            System.out.println(String.format("len%d\t%.1f\t%.1f\t%.1f(%.1f..%.1f)\t%d\t%d\t%d\t%s\t%s", q.length(),
                    median(tc), median(tp), median(tt), Collections.min(tt), Collections.max(tt),
                    addr.isEmpty() ? 0 : 1, numbers, rows, digest, same));
        }
        for (String auth : new String[]{"com.android.contacts", "mms-sms"})
            for (Method m : am.getClass().getMethods())
                if (m.getName().equals("removeContentProviderExternal")) { m.invoke(am, auth, token); break; }
    }
}
