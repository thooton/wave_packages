
import android.telephony.TelephonyManager;
import android.text.SpannableStringBuilder;

/**
 * Real (untraced) cost of the composer's per-keystroke length work, outside the app
 * (docs/fixes/performance/composer-typing.md):
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin CounterBench [chars] [iterations]
 *
 * Prints the median microseconds of SmsMessage.calculateLength on an Editable and on a String of
 * that length, and of the telephony calls the composer makes for every key.
 */
public class CounterBench {
    interface Op { void run() throws Exception; }

    static double median(Op op, int n) throws Exception {
        for (int i = 0; i < 5; i++) op.run();
        long[] t = new long[n];
        for (int i = 0; i < n; i++) {
            long s = System.nanoTime();
            op.run();
            t[i] = System.nanoTime() - s;
        }
        java.util.Arrays.sort(t);
        return t[n / 2] / 1000.0;
    }

    public static void main(String[] args) throws Exception {
        int chars = args.length > 0 ? Integer.parseInt(args[0]) : 880;
        int n = args.length > 1 ? Integer.parseInt(args[1]) : 50;
        StringBuilder b = new StringBuilder();
        String[] words = "draft words for typing tests on the keypad phone".split(" ");
        for (int w = 0; b.length() < chars; w++) b.append(words[w % words.length]).append(' ');
        final String s = b.substring(0, chars);
        final SpannableStringBuilder e = new SpannableStringBuilder(s);
        final Object tm = TelephonyManager.class.getMethod("getDefault").invoke(null);
        final java.lang.reflect.Method type = TelephonyManager.class.getMethod("getCurrentPhoneType");
        final java.lang.reflect.Method ims = TelephonyManager.class.getMethod("isImsRegistered");
        final java.lang.reflect.Method multi = TelephonyManager.class.getMethod("isMultiSimEnabled");
        final java.lang.reflect.Method sim = TelephonyManager.class.getMethod("getSimState", int.class);
        // SmsMessage.calculateLength needs an app Context (SmsManager); time its two parts instead.
        final java.lang.reflect.Method septets = Class.forName("com.android.internal.telephony.GsmAlphabet")
                .getMethod("countGsmSeptets", CharSequence.class, boolean.class);
        System.out.printf("countGsmSeptets(Editable %d)  %.0f us%n", chars, median(() -> septets.invoke(null, e, false), n));
        System.out.printf("countGsmSeptets(String %d)    %.0f us%n", chars, median(() -> septets.invoke(null, s, false), n));
        System.out.printf("toString(Editable %d)         %.0f us%n", chars, median(() -> e.toString(), n));
        System.out.printf("countGsmSeptets(String 24)     %.0f us%n", median(() -> septets.invoke(null, "hello world how are you ", false), n));
        System.out.printf("getCurrentPhoneType()          %.0f us%n", median(() -> type.invoke(tm), n));
        System.out.printf("isImsRegistered()              %.0f us%n", median(() -> ims.invoke(tm), n));
        System.out.printf("getSimState(0)                 %.0f us%n", median(() -> sim.invoke(tm, 0), n));
        System.out.printf("isMultiSimEnabled()            %.0f us%n", median(() -> multi.invoke(tm), n));
    }
}
