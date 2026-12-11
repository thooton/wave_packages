#!/bin/bash
# tools/testing/composer_trace.sh <out.trace> [root-method] [n] [text]: ART method trace (streaming)
# of typing TEXT into the open conversation's composer (KeyInject, one key per 150 ms), then the
# top methods by inclusive wall time under root-method on the UI thread (trace_top.py). The typed
# text is deleted afterwards. Needs push.sh and a debuggable system (see mms_trace.sh's header).
# Tracing slows everything 3-5x: compare relative shares, not absolute numbers.
set -uo pipefail
cd "$(dirname "$0")/../.."
out=$1; root=${2:-ComposeMessageActivity\$14.onTextChanged}; n=${3:-40}; text=${4:-hello world how are you }
[ "$(adb shell getprop ro.debuggable | tr -d '\r')" = 1 ] || { echo "system not debuggable (see mms_trace.sh)"; exit 2; }
inject() { adb shell "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyInject '$1' $2" >/dev/null; }
adb shell su -c "'rm -f /data/local/tmp/compose.trace'"
adb shell am profile start --streaming com.android.mms /data/local/tmp/compose.trace || exit 1
inject "$text" 150
adb shell am profile stop com.android.mms
size=-1
for _ in $(seq 40); do  # wait until the trace file stops growing
  s=$(adb shell su -c "'stat -c %s /data/local/tmp/compose.trace 2>/dev/null'" | tr -d '\r')
  [ -n "$s" ] && [ "$s" = "$size" ] && break; size=$s; sleep 0.5
done
inject "$(printf '\\b%.0s' $(seq ${#text}))" 30
adb shell su -c "'chmod 644 /data/local/tmp/compose.trace'"
adb pull /data/local/tmp/compose.trace "$out" >/dev/null && adb shell su -c "'rm -f /data/local/tmp/compose.trace'"
python3 tools/testing/trace_top.py "$out" "$root" "$n" --thread=main
