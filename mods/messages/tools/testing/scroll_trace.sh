#!/usr/bin/env bash
# tools/testing/scroll_trace.sh <out.trace> THREAD [keys] [sampling-us] [UP|DOWN]: ART sampling
# trace of keypad scrolling in an open conversation (docs/fixes/performance/scroll.md): opens
# THREAD (selection on the newest message), waits, starts the profiler, holds the key for <keys>
# repeats (KeyScroll, default 100 x UP), stops, then shows the top main-thread methods.
# Needs smsinject.dex (push.sh), root and a debuggable system, once per boot:
#   adb shell su -c "'resetprop ro.debuggable 1; setprop sys.boot_completed 0; stop; start'"
# Reboot afterwards to restore the normal system. Screen on and unlocked.
set -euo pipefail
out=${1:?usage: scroll_trace.sh out.trace THREAD [keys] [sampling-us] [UP|DOWN]}
thread=${2:?thread id}
keys=${3:-100}
us=${4:-500}
key=${5:-UP}
cd "$(dirname "$0")/../.."
[ "$(adb shell getprop ro.debuggable | tr -d '\r')" = 1 ] || { echo "system not debuggable (see header)"; exit 2; }
f=/data/local/tmp/scroll.trace
adb shell su -c "'rm -f $f'"
adb shell input keyevent KEYCODE_WAKEUP
adb shell am start -f 0x10008000 -a android.intent.action.VIEW -d "content://mms-sms/conversations/$thread" \
    -n com.android.mms/.ui.ComposeMessageActivity >/dev/null
sleep 5
adb shell am profile start --sampling "$us" com.android.mms $f
adb shell "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyScroll $key $keys hold" | tail -1
adb shell am profile stop com.android.mms
for _ in $(seq 20); do  # wait until the trace file stops growing
  s=$(adb shell su -c "'stat -c %s $f 2>/dev/null'" | tr -d '\r')
  sleep 0.5
  [ "$s" = "$(adb shell su -c "'stat -c %s $f 2>/dev/null'" | tr -d '\r')" ] && [ -n "$s" ] && break
done
adb shell su -c "'chmod 644 $f'"
adb pull $f "$out" >/dev/null && adb shell su -c "'rm -f $f'"
adb shell input keyevent KEYCODE_BACK
python3 tools/testing/trace_top.py "$out" "" 60 --thread=main
