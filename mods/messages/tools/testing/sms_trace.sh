#!/bin/bash
# tools/testing/sms_trace.sh <out.trace> [root-method] [n] [sampling-us]: ART sampling trace of one
# synthetic SMS receive (SmsInject, process warm, app in the background), then the top methods by
# inclusive time under root-method (tools/testing/trace_top.py). Needs root, tools/testing/push.sh
# and a debuggable system: once per boot run
#   adb shell su -c "'resetprop ro.debuggable 1; setprop sys.boot_completed 0; stop; start'"
# and reboot afterwards. Tracing inflates times: compare shares, not absolute numbers.
set -uo pipefail
cd "$(dirname "$0")/../.."
out=$1; root=${2:-SmsReceiverService.handleSmsReceived}; n=${3:-40}; us=${4:-200}
sender=${SENDER:-+15550071}
[ "$(adb shell getprop ro.debuggable | tr -d '\r')" = 1 ] || { echo "system not debuggable (see header)"; exit 2; }
f=/data/local/tmp/sms.trace
adb shell su -c "'rm -f $f'"
adb shell input keyevent KEYCODE_HOME
adb shell am profile start --sampling "$us" com.android.mms $f || exit 1
sleep 1
adb logcat -b all -c
adb shell su -c "'CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SmsInject $sender \"trace $RANDOM\"'" >/dev/null
for _ in $(seq 60); do adb logcat -d -b events | grep -q 'notification_enqueue.*com.android.mms,123,' && break; sleep 0.25; done
sleep 1.5
adb shell am profile stop com.android.mms
size=-1
for _ in $(seq 20); do  # wait until the trace file stops growing
  s=$(adb shell su -c "'stat -c %s $f 2>/dev/null'" | tr -d '\r')
  [ -n "$s" ] && [ "$s" = "$size" ] && break; size=$s; sleep 0.5
done
adb shell su -c "'chmod 644 $f'"
adb pull $f "$out" >/dev/null && adb shell su -c "'rm -f $f'"
python3 tools/testing/trace_top.py "$out" "$root" "$n"
