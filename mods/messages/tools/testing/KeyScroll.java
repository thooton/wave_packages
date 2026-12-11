import android.os.SystemClock;
import android.view.InputDevice;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import java.lang.reflect.Method;

/**
 * Test helper for tools/testing/scroll_bench.py: injects keypad keys into the focused window like
 * the XP3800 keypad, and times how long the app takes to handle each one.
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyScroll <key> <n> <mode> [ms]
 *     key   UP | DOWN (DPAD) or a KeyEvent key code number
 *     mode  press: n separate presses (down + up), one every <ms> (default 250) or as soon as
 *                  the previous one was handled, whichever is later
 *           hold:  one press held for n key repeats, a repeat every <ms> (default 50, the
 *                  framework's key repeat rate) or as soon as the previous one was handled
 *                  (InputDispatcher delivers the next key only after the window finished the last)
 *
 * Each down is injected with INJECT_INPUT_EVENT_MODE_WAIT_FOR_FINISH, so the call returns when the
 * app's main thread has finished handling it (for a ListView: moving the selection, scrolling,
 * binding any newly shown rows). Prints one line per down: "key <i> <uptime_ms_injected> <handle_ms>",
 * then "done keys=<n> elapsed_ms=<t>". Uptime is the clock gfxinfo framestats use (CLOCK_MONOTONIC).
 */
public class KeyScroll {
    public static void main(String[] a) throws Exception {
        int code = a[0].equals("UP") ? KeyEvent.KEYCODE_DPAD_UP : a[0].equals("DOWN") ? KeyEvent.KEYCODE_DPAD_DOWN
                : Integer.parseInt(a[0]);
        int n = Integer.parseInt(a[1]);
        boolean hold = a[2].equals("hold");
        long interval = a.length > 3 ? Long.parseLong(a[3]) : hold ? 50 : 250;
        Class<?> imc = Class.forName("android.hardware.input.InputManager");
        Object im = imc.getMethod("getInstance").invoke(null);
        Method inject = imc.getMethod("injectInputEvent", android.view.InputEvent.class, int.class);
        final int WAIT_FOR_FINISH = 2;
        long start = SystemClock.uptimeMillis(), down = start, next = start;
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < n; i++) {
            long now = SystemClock.uptimeMillis();
            if (now < next) { SystemClock.sleep(next - now); now = SystemClock.uptimeMillis(); }
            if (!hold || i == 0) down = now;
            int repeat = hold ? i : 0;
            KeyEvent ev = new KeyEvent(down, now, KeyEvent.ACTION_DOWN, code, repeat, 0,
                    KeyCharacterMap.VIRTUAL_KEYBOARD, 0,
                    KeyEvent.FLAG_FROM_SYSTEM | (repeat == 1 ? KeyEvent.FLAG_LONG_PRESS : 0), InputDevice.SOURCE_KEYBOARD);
            long t0 = SystemClock.uptimeMillis();
            inject.invoke(im, ev, WAIT_FOR_FINISH);
            long t1 = SystemClock.uptimeMillis();
            out.append("key ").append(i).append(' ').append(t0).append(' ').append(t1 - t0).append('\n');
            if (!hold) {
                inject.invoke(im, new KeyEvent(down, SystemClock.uptimeMillis(), KeyEvent.ACTION_UP, code, 0, 0,
                        KeyCharacterMap.VIRTUAL_KEYBOARD, 0, KeyEvent.FLAG_FROM_SYSTEM, InputDevice.SOURCE_KEYBOARD), WAIT_FOR_FINISH);
            }
            next = now + interval;
        }
        if (hold) {
            inject.invoke(im, new KeyEvent(down, SystemClock.uptimeMillis(), KeyEvent.ACTION_UP, code, 0, 0,
                    KeyCharacterMap.VIRTUAL_KEYBOARD, 0, KeyEvent.FLAG_FROM_SYSTEM, InputDevice.SOURCE_KEYBOARD), WAIT_FOR_FINISH);
        }
        System.out.print(out);
        System.out.println("done keys=" + n + " elapsed_ms=" + (SystemClock.uptimeMillis() - start));
    }
}
