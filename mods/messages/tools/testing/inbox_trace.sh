#!/usr/bin/env bash
# tools/testing/inbox_trace.sh <out.trace> [sampling-us]: ART sampling trace of one cold inbox
# launch (launcher intent -> ConversationList), then the top main-thread methods
# (tools/testing/trace_top.py --thread=main). Needs root and a debuggable system, once per boot:
#   adb shell su -c "'resetprop ro.debuggable 1; setprop sys.boot_completed 0; stop; start'"
# Reboot afterwards to restore the normal system. Screen on and unlocked.
set -euo pipefail
out=${1:?usage: inbox_trace.sh out.trace [sampling-us]}
us=${2:-1000}
cd "$(dirname "$0")/../.."
[ "$(adb shell getprop ro.debuggable | tr -d '\r')" = 1 ] || { echo "system not debuggable (see header)"; exit 2; }
f=/data/local/tmp/inbox.trace
adb shell su -c "'rm -f $f'"
adb shell am force-stop com.android.mms
sleep 1.5
adb shell am start -W -S --start-profiler $f --sampling "$us" \
    -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n com.android.mms/.ui.ConversationList | grep -E 'TotalTime' || true
sleep 3
adb shell am profile stop com.android.mms
for _ in $(seq 20); do  # wait until the trace file stops growing
  s=$(adb shell su -c "'stat -c %s $f 2>/dev/null'" | tr -d '\r')
  sleep 0.5
  [ "$s" = "$(adb shell su -c "'stat -c %s $f 2>/dev/null'" | tr -d '\r')" ] && [ -n "$s" ] && break
done
adb shell su -c "'chmod 644 $f'"
adb pull $f "$out" >/dev/null && adb shell su -c "'rm -f $f'"
python3 tools/testing/trace_top.py "$out" "" 60 --thread=main
