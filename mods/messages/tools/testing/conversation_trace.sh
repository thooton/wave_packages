#!/usr/bin/env bash
# ART sampling trace of one cold conversation launch, then the top main-thread methods.
# usage: conversation_trace.sh THREAD_ID OUT.trace [root-method] [n] [interval_us=500]
# Needs root and a debuggable system for the session (see mms_trace.sh; resets on reboot):
#   adb shell su -c "'resetprop ro.debuggable 1; setprop sys.boot_completed 0; stop; start'"
# Sampling inflates times less than method tracing, but compare shares, not absolute numbers.
set -euo pipefail
thread=${1:?usage: conversation_trace.sh THREAD_ID OUT.trace [root] [n] [interval_us]}
out=${2:?out.trace}
root=${3:-ActivityThread.main}
n=${4:-60}
interval=${5:-500}
here=$(cd "$(dirname "$0")" && pwd)
[ "$(adb shell getprop ro.debuggable | tr -d '\r')" = 1 ] || { echo "system not debuggable (see header)"; exit 2; }
dev=/data/local/tmp/co.trace
adb shell su -c "'rm -f $dev'"
adb shell input keyevent KEYCODE_WAKEUP; adb shell wm dismiss-keyguard; adb shell input keyevent KEYCODE_HOME
adb shell am force-stop com.android.mms
sleep 1
adb shell am start -S --start-profiler "$dev" --sampling "$interval" -f 0x10008000 \
    -a android.intent.action.VIEW -d "content://mms-sms/conversations/$thread" \
    -n com.android.mms/.ui.ComposeMessageActivity >/dev/null
sleep "${WAVE_TRACE_WAIT:-5}"
adb shell am profile stop com.android.mms
size=-1
for _ in $(seq 20); do
  s=$(adb shell su -c "'stat -c %s $dev 2>/dev/null'" | tr -d '\r')
  [ -n "$s" ] && [ "$s" = "$size" ] && break; size=$s; sleep 0.5
done
adb shell su -c "'chmod 644 $dev'"
adb pull "$dev" "$out" >/dev/null && adb shell su -c "'rm -f $dev'"
python3 "$here/trace_top.py" "$out" "$root" "$n" --thread=main
