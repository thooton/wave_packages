import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Test helper: a synthetic long, mixed 1:1 conversation for the scrolling benchmark
 * (tools/testing/scroll_bench.py, docs/fixes/performance/scroll.md). Runs as the shell user
 * (needs `appops set com.android.shell WRITE_SMS allow`) through the live telephony provider:
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ScrollFixture create <address> <count> [seed] [jpeg]
 *   ... ScrollFixture check <address>     prints thread=<id> messages=<n> fixture=<n of them ours>
 *   ... ScrollFixture order <address>     prints the fixture tags of the thread, oldest first
 *   ... ScrollFixture delete <address>    deletes the thread, only if every message in it is ours
 *
 * Every body starts with the tag "sf<4-digit index>" (oldest = sf0000), so screens and the
 * database can be compared. Mix (seeded, the same every time): SMS both ways in clusters of 1-4,
 * one-line, two-to-four-line and paragraph bodies, some with links, phone numbers, times or
 * emoji; every 9th message a text-only MMS (the inline row path); with a JPEG path, every 40th a
 * photo MMS with a caption (the stock slideshow/thumbnail path). Read and seen, so nothing
 * notifies. Dates: the last <count> * ~25 minutes up to now, oldest first.
 */
public class ScrollFixture {
    // Run as root (scroll_fixture.sh); app ops check uid 0 as "root" whatever package is passed.
    static final String PKG = "com.android.shell";
    static Object provider(Object am, String authority, IBinder token) throws Exception {
        for (Method m : am.getClass().getMethods()) {
            if (m.getName().equals("getContentProviderExternal")) {
                Object holder = m.invoke(am, authority, 0, token);
                return holder.getClass().getField("provider").get(holder);
            }
        }
        throw new IllegalStateException("no getContentProviderExternal");
    }
    static Method method(Object o, String name, int params) {
        for (Method m : o.getClass().getMethods())
            if (m.getName().equals(name) && m.getParameterTypes().length == params) return m;
        throw new IllegalStateException("no " + name + "/" + params);
    }

    static Object mms, sms, mmsSms;
    static Uri insert(Object p, Uri uri, ContentValues v) throws Exception {
        return (Uri) method(p, "insert", 3).invoke(p, PKG, uri, v);
    }
    static Cursor query(Object p, Uri uri, String[] proj, String sel, String[] args, String order) throws Exception {
        // API 27: query(callingPkg, uri, projection, Bundle queryArgs, ICancellationSignal)
        android.os.Bundle b = new android.os.Bundle();
        if (sel != null) b.putString("android:query-arg-sql-selection", sel);
        if (args != null) b.putStringArray("android:query-arg-sql-selection-args", args);
        if (order != null) b.putString("android:query-arg-sql-sort-order", order);
        return (Cursor) method(p, "query", 5).invoke(p, PKG, uri, proj, b, null);
    }

    static final String[] WORDS = ("ok sure sounds good see you then I think we should leave around after "
            + "lunch the meeting moved again did you get the photos can you call me when you are free "
            + "running late traffic is bad tonight tomorrow works for me what time is dinner I will bring "
            + "the charger it is raining here again thanks so much that was great let me know how it goes "
            + "the kids are asleep finally picked up the groceries we are out of milk where did you park "
            + "happy birthday the game starts soon nothing yet still waiting on the package").split(" ");
    static final String[] EXTRAS = { "https://example.com/r/%d", "call 555-01%02d", "at 3:%02d pm",
            "\ud83d\ude00", "maps.example.org/p%d", "ref %d-4471-%02d", "\u2764\ufe0f" };

    static String sentence(Random r, int words) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < words; i++) {
            if (i > 0) b.append(' ');
            String w = WORDS[r.nextInt(WORDS.length)];
            b.append(i == 0 ? Character.toUpperCase(w.charAt(0)) + w.substring(1) : w);
        }
        return b.append(r.nextInt(4) == 0 ? "?" : ".").toString();
    }
    static String body(Random r, int index) {
        StringBuilder b = new StringBuilder(String.format("sf%04d ", index));
        int kind = r.nextInt(100);
        if (kind < 55) b.append(sentence(r, 2 + r.nextInt(8)));                      // one line
        else if (kind < 85) for (int i = 0, n = 2 + r.nextInt(3); i < n; i++)          // 2-4 lines
            b.append(i == 0 ? "" : "\n").append(sentence(r, 3 + r.nextInt(7)));
        else for (int i = 0, n = 4 + r.nextInt(5); i < n; i++)                         // paragraph
            b.append(i == 0 ? "" : " ").append(sentence(r, 6 + r.nextInt(10)));
        if (r.nextInt(5) == 0) {
            String e = EXTRAS[r.nextInt(EXTRAS.length)];
            b.append(' ').append(e.contains("%") ? String.format(e, r.nextInt(100), r.nextInt(100)) : e);
        }
        return b.toString();
    }

    public static void main(String[] a) throws Exception {
        String cmd = a[0], address = a[1];
        Object am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        IBinder token = new Binder();
        sms = provider(am, "sms", token);
        mms = provider(am, "mms", token);
        mmsSms = provider(am, "mms-sms", token);
        try {
            if (cmd.equals("create")) create(address, Integer.parseInt(a[2]), a.length > 3 ? Long.parseLong(a[3]) : 1,
                    a.length > 4 ? a[4] : null);
            else if (cmd.equals("check")) check(address, false);
            else if (cmd.equals("order")) check(address, true);
            else if (cmd.equals("delete")) delete(address);
            else throw new IllegalArgumentException(cmd);
        } finally {
            Method rm = null;
            for (Method m : am.getClass().getMethods()) if (m.getName().equals("removeContentProviderExternal")) rm = m;
            for (String auth : new String[] { "sms", "mms", "mms-sms" }) rm.invoke(am, auth, token);
        }
    }

    static long threadId(String address) throws Exception {
        Uri u = Uri.parse("content://mms-sms/threadID").buildUpon().appendQueryParameter("recipient", address).build();
        Cursor c = query(mmsSms, u, new String[] { "_id" }, null, null, null);
        try { return c != null && c.moveToFirst() ? c.getLong(0) : -1; } finally { if (c != null) c.close(); }
    }

    /** The existing thread with exactly this recipient, or -1; unlike threadID, never creates one. */
    static long existingThreadId(String address) throws Exception {
        long addrId = -1;
        Cursor c = query(mmsSms, Uri.parse("content://mms-sms/canonical-addresses"), new String[] { "_id" },
                "address=?", new String[] { address }, null);
        try { if (c != null && c.moveToFirst()) addrId = c.getLong(0); } finally { if (c != null) c.close(); }
        if (addrId < 0) return -1;
        c = query(mmsSms, Uri.parse("content://mms-sms/conversations?simple=true"), new String[] { "_id" },
                "recipient_ids=?", new String[] { String.valueOf(addrId) }, null);
        try { return c != null && c.moveToFirst() ? c.getLong(0) : -1; } finally { if (c != null) c.close(); }
    }

    static void create(String address, int count, long seed, String jpeg) throws Exception {
        long tid = threadId(address);
        if (messages(tid).size() != 0) throw new IllegalStateException("thread " + tid + " is not empty");
        Random r = new Random(seed);
        long now = System.currentTimeMillis();
        long t = now - count * 25L * 60_000;
        boolean incoming = true;
        int left = 0, smsN = 0, textMms = 0, photoMms = 0;
        for (int i = 0; i < count; i++) {
            if (left-- <= 0) { incoming = !incoming; left = r.nextInt(4); t += 20 * 60_000 + r.nextInt(40 * 60_000); }
            else t += 15_000 + r.nextInt(150_000);
            long date = Math.min(t, now - (count - i) * 1000L);
            String text = body(r, i);
            if (jpeg != null && i % 40 == 20) { photo(tid, address, incoming, date, text, jpeg); photoMms++; }
            else if (i % 9 == 4) { textMms(tid, address, incoming, date, text); textMms++; }
            else {
                ContentValues v = new ContentValues();
                v.put("address", address); v.put("body", text); v.put("date", date);
                v.put("date_sent", incoming ? date - 2000 : 0); v.put("type", incoming ? 1 : 2);
                v.put("read", 1); v.put("seen", 1); v.put("thread_id", tid);
                insert(sms, Uri.parse("content://sms"), v);
                smsN++;
            }
        }
        System.out.println("thread=" + tid + " sms=" + smsN + " text_mms=" + textMms + " photo_mms=" + photoMms);
    }

    static long pdu(long tid, boolean incoming, long date, String ct) throws Exception {
        ContentValues v = new ContentValues();
        v.put("thread_id", tid); v.put("date", date / 1000); v.put("date_sent", incoming ? date / 1000 - 2 : 0);
        v.put("msg_box", incoming ? 1 : 2); v.put("read", 1); v.put("seen", 1);
        v.put("m_type", incoming ? 132 : 128); v.put("ct_t", ct); v.put("v", 18); v.put("pri", 129);
        v.put("tr_id", "sf" + date); v.put("m_id", incoming ? "sf" + date : null); v.put("text_only", ct.endsWith("mixed") ? 1 : 0);
        v.put("m_size", 1000); v.put("resp_st", incoming ? null : 128); v.put("d_rpt", 129); v.put("rr", 129);
        Uri u = insert(mms, Uri.parse(incoming ? "content://mms/inbox" : "content://mms/sent"), v);
        return Long.parseLong(u.getLastPathSegment());
    }
    static void addr(long id, String address, boolean incoming) throws Exception {
        Uri u = Uri.parse("content://mms/" + id + "/addr");
        ContentValues from = new ContentValues();
        from.put("address", incoming ? address : "insert-address-token"); from.put("type", 137); from.put("charset", 106);
        insert(mms, u, from);
        ContentValues to = new ContentValues();
        to.put("address", incoming ? "insert-address-token" : address); to.put("type", 151); to.put("charset", 106);
        insert(mms, u, to);
    }
    static void textPart(long id, String text, int seq, String cl) throws Exception {
        ContentValues p = new ContentValues();
        p.put("ct", "text/plain"); p.put("chset", 106); p.put("text", text); p.put("seq", seq);
        p.put("cl", cl); p.put("cid", "<" + cl + ">");
        insert(mms, Uri.parse("content://mms/" + id + "/part"), p);
    }
    static void textMms(long tid, String address, boolean incoming, long date, String text) throws Exception {
        long id = pdu(tid, incoming, date, "application/vnd.wap.multipart.mixed");
        addr(id, address, incoming);
        textPart(id, text, 0, "text_0.txt");
    }
    static void photo(long tid, String address, boolean incoming, long date, String text, String jpeg) throws Exception {
        long id = pdu(tid, incoming, date, "application/vnd.wap.multipart.related");
        addr(id, address, incoming);
        ContentValues s = new ContentValues();
        s.put("ct", "application/smil"); s.put("seq", -1); s.put("cl", "smil.xml"); s.put("cid", "<smil>");
        s.put("text", "<smil><head><layout><root-layout/><region id=\"Image\" top=\"0\" left=\"0\" height=\"80%\" width=\"100%\"/>"
                + "<region id=\"Text\" top=\"80%\" left=\"0\" height=\"20%\" width=\"100%\"/></layout></head><body><par dur=\"5000ms\">"
                + "<img src=\"image_0.jpg\" region=\"Image\"/><text src=\"text_0.txt\" region=\"Text\"/></par></body></smil>");
        insert(mms, Uri.parse("content://mms/" + id + "/part"), s);
        ContentValues img = new ContentValues();
        img.put("ct", "image/jpeg"); img.put("seq", 0); img.put("cl", "image_0.jpg"); img.put("cid", "<image_0>"); img.put("name", "image_0.jpg");
        Uri part = insert(mms, Uri.parse("content://mms/" + id + "/part"), img);
        Method open = method(mms, "openFile", 5);
        ParcelFileDescriptor fd = (ParcelFileDescriptor) open.invoke(mms, PKG, part, "w", null, null);
        try (FileInputStream in = new FileInputStream(jpeg);
             FileOutputStream out = new ParcelFileDescriptor.AutoCloseOutputStream(fd)) {
            byte[] buf = new byte[16384];
            for (int n; (n = in.read(buf)) > 0; ) out.write(buf, 0, n);
        }
        textPart(id, text, 0, "text_0.txt");
    }

    /** "sms:<id>:<tag>" / "mms:<id>:<tag>", oldest first; tag "" when the body isn't ours. */
    static List<String> messages(long tid) throws Exception {
        List<String> out = new ArrayList<>();
        if (tid < 0) return out;
        Cursor c = query(mmsSms, Uri.parse("content://mms-sms/conversations/" + tid),
                new String[] { "transport_type", "_id", "body", "normalized_date" }, null, null, "normalized_date ASC");
        try {
            while (c != null && c.moveToNext()) {
                String type = c.getString(0);
                long id = c.getLong(1);
                String body = c.getString(2);
                if ("mms".equals(type)) body = mmsText(id);
                String tag = body != null && body.matches("(?s)sf\\d{4} .*") ? body.substring(0, 6) : "";
                out.add(type + ":" + id + ":" + tag);
            }
        } finally { if (c != null) c.close(); }
        return out;
    }
    static String mmsText(long id) throws Exception {
        Cursor c = query(mms, Uri.parse("content://mms/" + id + "/part"), new String[] { "ct", "text" }, null, null, null);
        try {
            while (c != null && c.moveToNext()) if ("text/plain".equals(c.getString(0))) return c.getString(1);
        } finally { if (c != null) c.close(); }
        return null;
    }

    static void check(String address, boolean order) throws Exception {
        long tid = existingThreadId(address);
        List<String> m = messages(tid);
        int ours = 0;
        StringBuilder tags = new StringBuilder();
        for (String s : m) {
            String tag = s.substring(s.lastIndexOf(':') + 1);
            if (!tag.isEmpty()) ours++;
            if (order) tags.append(tag.isEmpty() ? "?" : tag).append('\n');
        }
        if (order) System.out.print(tags);
        else System.out.println("thread=" + tid + " messages=" + m.size() + " fixture=" + ours);
    }

    static void delete(String address) throws Exception {
        long tid = existingThreadId(address);
        if (tid < 0) { System.out.println("no fixture thread"); return; }
        List<String> m = messages(tid);
        for (String s : m) if (s.endsWith(":")) throw new IllegalStateException("thread " + tid + " has a message that isn't ours; not deleting");
        int n = (Integer) method(mmsSms, "delete", 4).invoke(mmsSms, PKG, Uri.parse("content://mms-sms/conversations/" + tid), null, null);
        System.out.println("thread=" + tid + " deleted=" + n + " of " + m.size() + " remaining_thread=" + existingThreadId(address));
    }
}
