#!/usr/bin/env bash
# Kernel scheduler trace of cold inbox launches (root ftrace; no debuggable system needed), then
# inbox_sched.py: per Messages thread the CPU ms and the ms spent runnable waiting for a core in
# the first WINDOW ms (900) of the process, and the busiest threads of other processes.
# usage: inbox_sched.sh OUTDIR [runs=3]      (env WINDOW=ms)
# Screen on and unlocked; hold the phone lock. Leaves tracing off and the events disabled.
set -euo pipefail
out=${1:?usage: inbox_sched.sh OUTDIR [runs]}; runs=${2:-3}; window=${WINDOW:-900}
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$out"
T=$(adb shell su -c "'ls -d /sys/kernel/tracing/events >/dev/null 2>&1 && echo /sys/kernel/tracing || echo /sys/kernel/debug/tracing'" | tr -d '\r')
ev="sched/sched_switch sched/sched_wakeup sched/sched_wakeup_new task/task_newtask task/task_rename"
ftrace() { adb shell su -c "'$1'" ; }
cleanup() {
    ftrace "echo 0 > $T/tracing_on; for e in $ev; do echo 0 > $T/events/\$e/enable 2>/dev/null; done; echo > $T/trace; rm -f /data/local/tmp/sched.txt" || true
    adb shell svc power stayon false || true
}
trap cleanup EXIT
adb shell svc power stayon true
for i in $(seq 1 "$runs"); do
    adb shell am force-stop com.android.mms; sleep 2
    adb shell ps -A -T > "$out/ps$i.txt"
    ftrace "echo 0 > $T/tracing_on; echo 8192 > $T/buffer_size_kb; echo > $T/trace; for e in $ev; do echo 1 > $T/events/\$e/enable; done; echo 1 > $T/tracing_on"
    adb shell am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER \
        -n com.android.mms/.ui.ConversationList | grep -E 'TotalTime' || true
    sleep 2
    ftrace "echo 0 > $T/tracing_on; cat $T/trace > /data/local/tmp/sched.txt; chmod 644 /data/local/tmp/sched.txt"
    adb pull /data/local/tmp/sched.txt "$out/sched$i.txt" >/dev/null
    echo "--- run $i"
    python3 "$here/inbox_sched.py" "$out/sched$i.txt" "$out/ps$i.txt" --window "$window"
done
