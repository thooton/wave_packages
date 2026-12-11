import android.hardware.input.InputManager;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.InputEvent;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;

import java.lang.reflect.Method;

/**
 * Types text into the focused window like a hardware keyboard and times each key.
 *
 *   CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyInject TEXT [gapMs] [repeat]
 *
 * TEXT may use "\\b" for KEYCODE_DEL and "\\D" / "\\U" for KEYCODE_DPAD_DOWN / KEYCODE_DPAD_UP
 * (list navigation, sms_burst_frames.py). Each key's down and up are injected with
 * INJECT_INPUT_EVENT_MODE_WAIT_FOR_FINISH, so the call returns only after the app has handled the
 * key (IME round trip, the edit, every TextWatcher). Prints one line per key:
 *   KEY <i> <keycode> <startNs> <downEndNs> <upEndNs>
 * in System.nanoTime() (CLOCK_MONOTONIC), the clock of `dumpsys gfxinfo framestats`.
 * Used by composer_typing.py (docs/fixes/performance/composer-typing.md).
 */
public class KeyInject {
    private static final int WAIT_FOR_FINISH = 2;

    public static void main(String[] args) throws Exception {
        String text = args[0].replace("\\b", "\b").replace("\\D", "\u0001").replace("\\U", "\u0002");
        long gap = args.length > 1 ? Long.parseLong(args[1]) : 150;
        int repeat = args.length > 2 ? Integer.parseInt(args[2]) : 1;
        InputManager im = (InputManager) InputManager.class.getMethod("getInstance").invoke(null);
        Method inject = InputManager.class.getMethod("injectInputEvent", InputEvent.class, int.class);
        KeyCharacterMap kcm = KeyCharacterMap.load(KeyCharacterMap.VIRTUAL_KEYBOARD);
        int i = 0;
        for (int r = 0; r < repeat; r++) {
            for (int c = 0; c < text.length(); c++) {
                char ch = text.charAt(c);
                int code;
                int meta = 0;
                if (ch == '\u0001') {
                    code = KeyEvent.KEYCODE_DPAD_DOWN;
                } else if (ch == '\u0002') {
                    code = KeyEvent.KEYCODE_DPAD_UP;
                } else if (ch == '\b') {
                    code = KeyEvent.KEYCODE_DEL;
                } else {
                    KeyEvent[] evs = kcm.getEvents(new char[] {ch});
                    if (evs == null) continue;
                    code = -1;
                    for (KeyEvent e : evs) {
                        if (e.getAction() == KeyEvent.ACTION_DOWN && !KeyEvent.isModifierKey(e.getKeyCode())) {
                            code = e.getKeyCode();
                            meta = e.getMetaState();
                        }
                    }
                    if (code < 0) continue;
                }
                long start = System.nanoTime();
                long now = SystemClock.uptimeMillis();
                KeyEvent down = new KeyEvent(now, now, KeyEvent.ACTION_DOWN, code, 0, meta,
                        KeyCharacterMap.VIRTUAL_KEYBOARD, 0, 0, InputDevice.SOURCE_KEYBOARD);
                inject.invoke(im, down, WAIT_FOR_FINISH);
                long downEnd = System.nanoTime();
                KeyEvent up = KeyEvent.changeAction(down, KeyEvent.ACTION_UP);
                inject.invoke(im, up, WAIT_FOR_FINISH);
                long upEnd = System.nanoTime();
                System.out.println("KEY " + (i++) + " " + code + " " + start + " " + downEnd + " " + upEnd);
                if (gap > 0) Thread.sleep(gap);
            }
        }
    }
}
