#!/usr/bin/env bash
# tools/testing/inbox_render_hash.sh: cold-launch the inbox and print a hash (and count) of the
# visible text of its rows (names, snippets, dates), without printing the text itself. Compare
# the hash between two builds on the same data and clock minute to check a change didn't alter
# what the inbox shows. Then opens the focused conversation with the keypad and goes back.
set -euo pipefail
app=com.android.mms
adb shell am force-stop $app
sleep 1.5
adb shell am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n $app/.ui.ConversationList >/dev/null
sleep 3
adb shell uiautomator dump /sdcard/wave_inbox.xml >/dev/null
adb shell cat /sdcard/wave_inbox.xml | python3 -c '
import hashlib, sys, xml.etree.ElementTree as ET
x = sys.stdin.read()
x = x[x.index("<?xml"):] if "<?xml" in x else x
t = [n.get("text") for n in ET.fromstring(x).iter("node")
     if n.get("package") == "com.android.mms" and n.get("text")]
print("inbox texts=%d sha1=%s" % (len(t), hashlib.sha1("\n".join(t).encode()).hexdigest()[:16]))'
adb shell rm -f /sdcard/wave_inbox.xml
adb shell input keyevent KEYCODE_DPAD_CENTER
sleep 2.5
adb shell dumpsys activity activities | grep -o 'mResumedActivity.*' | grep -o 'com.android.mms/[.A-Za-z]*' || true
adb shell input keyevent KEYCODE_BACK
sleep 1.5
adb shell dumpsys activity activities | grep -o 'mResumedActivity.*' | grep -o 'com.android.mms/[.A-Za-z]*' || true
