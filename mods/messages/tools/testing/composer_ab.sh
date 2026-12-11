#!/usr/bin/env bash
# tools/testing/composer_ab.sh: building blocks of the composer typing A/B on the phone
# (docs/fixes/performance/composer-typing.md). Hold the oak adb lock (--idle 10m survives reboots)
# and export ANDROID_SERIAL first; push.sh first.
#
#   composer_ab.sh fixtures        seed LONG (300 SMS, 800-char draft), SHORT (5 SMS), BOUND (3 SMS)
#   composer_ab.sh install ZIP|VER install a module (install_release.sh), reboot, then wait until it is
#                                  speed-compiled AND the phone's uptime is >= SETTLE (default 300 s),
#                                  so every build is measured at the same uptime after the same settling
#   composer_ab.sh timing LABEL    composer_typing.py, 7 runs on LONG and SHORT; counter/send/composer
#                                  after typing; draft persistence (provider digest, reopen); logcat
#   composer_ab.sh lengths LABEL   composer_lengths.py on BOUND (diff the LEN lines between builds)
#   composer_ab.sh clean           delete the fixtures, reset the test settings
# Synthetic text on +1555 numbers only; prints no message content.
set -u
source "$(dirname "$0")/../lib/env.sh"
set +e +o pipefail   # env.sh sets -e; an empty grep while polling must not end the step
cd "$ROOT"
F=$ROOT/build/testing/composer_fixtures
SETTLE=${SETTLE:-300}
A_LONG=+15550003001; A_SHORT=+15550003002; A_BOUND=+15550003003
dex() { adb shell "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin $*" | tr -d '\r'; }
rdex() { adb shell "su -c 'CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin $*'" | tr -d '\r'; }   # reads (root, database)
uptime_s() { adb shell cat /proc/uptime | cut -d. -f1; }
open_thread() {
    adb shell am start -f 0x10008000 -a android.intent.action.VIEW -d content://mms-sms/conversations/$1 \
        -n com.android.mms/.ui.ComposeMessageActivity >/dev/null
    for i in $(seq 20); do adb shell dumpsys window | grep -q 'mCurrentFocus.*ComposeMessageActivity' && break; sleep 0.5; done
    sleep ${2:-3}
}
back() { adb shell input keyevent KEYCODE_BACK; sleep 2; }
wake() { adb shell svc power stayon true; adb shell input keyevent KEYCODE_WAKEUP; adb shell wm dismiss-keyguard; }
state() {  # composer length, counter, send buttons (no text)
    adb shell uiautomator dump /sdcard/composer_ab.xml >/dev/null
    adb exec-out cat /sdcard/composer_ab.xml | python3 -c "
import sys,re,html; x=sys.stdin.buffer.read().decode('utf-8','replace'); n=re.findall(r'<node [^>]*>',x)
a=lambda s,k: html.unescape((re.search(r' %s=\"([^\"]*)\"'%k,s) or [None,''])[1])
print('composer', [len(a(s,'text')) for s in n if 'embedded_text_editor' in a(s,'resource-id')],
      'counter', [a(s,'text') for s in n if 'text_counter' in a(s,'resource-id')],
      'send', [(a(s,'resource-id').split('/')[-1], a(s,'enabled')) for s in n if 'send' in a(s,'resource-id').split('/')[-1]])"
    adb shell rm -f /sdcard/composer_ab.xml
}
fixtures() { source "$F"; }
case ${1:?usage} in
fixtures)
    L=$(tools/testing/composer_setup.sh seed $A_LONG 300 800 | sed -n 's/^THREAD //p' | tail -1)
    S=$(tools/testing/composer_setup.sh seed $A_SHORT 5 0 | sed -n 's/^THREAD //p' | tail -1)
    B=$(tools/testing/composer_setup.sh seed $A_BOUND 3 0 | sed -n 's/^THREAD //p' | tail -1)
    printf 'LONG=%s\nSHORT=%s\nBOUND=%s\n' "$L" "$S" "$B" > "$F"; cat "$F" ;;
install)
    tools/testing/install_release.sh "$2" 2>&1 | grep -v Picked | tail -2
    sleep 10; adb wait-for-device
    until [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ]; do sleep 3; done
    echo "booted $(date +%T) uptime $(uptime_s)"; wake
    for i in $(seq 150); do
        c=$(adb shell su -c "'dumpsys package dexopt'" 2>/dev/null | tr -d ' \r\n' | grep -o 'BMms.apk@classes.dex\[status=[^,]*,compilation_filter=[a-z-]*' | head -1 | sed 's/.*status=//')
        [ "$c" = "kOatUpToDate,compilation_filter=speed" ] && [ "$(uptime_s)" -ge "$SETTLE" ] && break
        sleep 5
    done
    echo "settled $(date +%T) uptime $(uptime_s) dexopt ${c:-unknown} $(adb shell su -c "'grep ^version= /data/adb/modules/messages_improved/module.prop'" | tr -d '\r')" ;;
timing)
    fixtures; label=$2; wake
    adb shell setprop log.tag.WavePerf DEBUG; adb logcat -c
    adb shell am start -n com.android.mms/.ui.ConversationList >/dev/null; sleep 4
    echo "$label start uptime $(uptime_s)"
    open_thread $LONG 5; state
    python3 tools/testing/composer_typing.py --runs 7 --label ${label}_long 2>&1 | grep -E "^${label}_long"
    back; open_thread $SHORT 4; state
    python3 tools/testing/composer_typing.py --runs 7 --label ${label}_short 2>&1 | grep -E "^${label}_short"
    back
    # after typing: counter, composer and send button, then draft persistence (digest of the saved draft)
    echo "$label draft before $(rdex ComposerDraft get $LONG)"
    open_thread $LONG 4; dex KeyInject abc 150 >/dev/null; echo "$label typed abc: $(state)"
    back; sleep 2; echo "$label draft saved $(rdex ComposerDraft get $LONG)"
    open_thread $LONG 4; echo "$label reopened: $(state)"
    dex KeyInject '\\b\\b\\b' 50 >/dev/null; back; sleep 2
    echo "$label draft restored $(rdex ComposerDraft get $LONG)"
    echo "$label logcat: $(adb logcat -d | grep -cE 'FATAL|ANR in') FATAL/ANR; $(adb logcat -d -s WavePerf | grep -oE 'composer length shortcut (on|off)[^)]*\)?' | sort | uniq -c | tr '\n' ' ')"
    adb shell setprop log.tag.WavePerf '""' ;;
lengths)
    fixtures; wake; adb logcat -c
    python3 tools/testing/composer_lengths.py $BOUND $A_BOUND --label $2
    echo "$2 logcat: $(adb logcat -d | grep -cE 'FATAL|ANR in') FATAL/ANR" ;;
clean)
    adb shell input keyevent KEYCODE_HOME
    for a in $A_LONG $A_SHORT $A_BOUND; do tools/testing/composer_setup.sh clean $a; done
    adb shell rm -f /sdcard/composer_ab.xml /sdcard/composer_lengths.xml /data/local/tmp/composer_setup.sh
    adb shell appops set com.android.shell WRITE_SMS default
    adb shell setprop log.tag.WavePerf '""'
    adb shell svc power stayon false; rm -f "$F" ;;
esac
