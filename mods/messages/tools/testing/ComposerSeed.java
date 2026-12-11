import android.content.ContentValues;
import android.net.Uri;
import android.os.Binder;
import android.os.IBinder;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Test helper (run as shell) for composer_typing.py: bulk-inserts a synthetic conversation through the
 * telephony provider (one process, one bulkInsert), alternating received and sent SMS.
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ComposerSeed <address> <count> [draftChars]
 *
 * With draftChars, also stores an SMS draft of that many characters in the conversation.
 *
 * Needs `appops set com.android.shell WRITE_SMS allow`. Bodies are synthetic (no personal data),
 * one to four sentences, dated one minute apart ending now.
 */
public class ComposerSeed {
    private static final String[] WORDS = ("the quick brown fox jumps over a lazy dog while seven "
            + "wizards box and pack my bag with five dozen liquor jugs near the old station").split(" ");

    public static void main(String[] args) throws Exception {
        String address = args[0];
        int count = Integer.parseInt(args[1]);
        Uri uri = Uri.parse("content://sms");
        Object am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        IBinder token = new Binder();
        Method getExt = null;
        for (Method m : am.getClass().getMethods())
            if (m.getName().equals("getContentProviderExternal")) getExt = m;
        Object holder = getExt.invoke(am, uri.getAuthority(), 0, token);
        Field f = holder.getClass().getField("provider");
        Object provider = f.get(holder);
        Method bulk = null;
        for (Method m : provider.getClass().getMethods())
            if (m.getName().equals("bulkInsert") && m.getParameterTypes().length == 3) bulk = m;
        long now = System.currentTimeMillis();
        ContentValues[] rows = new ContentValues[count];
        java.util.Random rnd = new java.util.Random(42);
        for (int i = 0; i < count; i++) {
            StringBuilder b = new StringBuilder("Test " + (i + 1) + ":");
            int words = 4 + rnd.nextInt(40);
            for (int w = 0; w < words; w++) b.append(' ').append(WORDS[rnd.nextInt(WORDS.length)]);
            ContentValues v = new ContentValues();
            v.put("address", address);
            v.put("body", b.toString());
            v.put("date", now - (long) (count - i) * 60000L);
            v.put("type", i % 3 == 2 ? 2 : 1);
            v.put("read", 1);
            v.put("seen", 1);
            rows[i] = v;
        }
        int n = count == 0 ? 0 : (Integer) bulk.invoke(provider, "com.android.shell", Uri.parse("content://sms"), rows);
        System.out.println("inserted=" + n);
        int draft = args.length > 2 ? Integer.parseInt(args[2]) : 0;
        if (draft > 0) {
            StringBuilder b = new StringBuilder();
            String[] words = "draft words for typing tests on the keypad phone".split(" ");
            for (int w = 0; b.length() < draft; w++) b.append(words[w % words.length]).append(' ');
            ContentValues v = new ContentValues();
            v.put("address", address);
            v.put("body", b.substring(0, draft));
            v.put("date", now);
            v.put("type", 3);
            int d = (Integer) bulk.invoke(provider, "com.android.shell", Uri.parse("content://sms/draft"),
                    new ContentValues[] {v});
            System.out.println("draft=" + d);
        }
        for (Method m : am.getClass().getMethods())
            if (m.getName().equals("removeContentProviderExternal")) { m.invoke(am, uri.getAuthority(), token); break; }
    }
}
