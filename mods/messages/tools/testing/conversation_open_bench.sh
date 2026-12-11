#!/usr/bin/env bash
# Repeat conversation_open.sh and summarize the launch stages (median, min..max).
# usage: conversation_open_bench.sh THREAD_ID [runs=7] [cold|warm]
# Cold force-stops Messages before every run; warm starts the process once (not counted)
# and then reopens the conversation in the same process (new task, same process).
# Sets log.tag.WaveLaunch=DEBUG for the measured process and clears it at the end.
# Prints only timings: no message text, addresses or thread contents.
set -euo pipefail
thread=${1:?usage: conversation_open_bench.sh THREAD_ID [runs] [cold|warm]}
runs=${2:-7}
mode=${3:-cold}
here=$(cd "$(dirname "$0")" && pwd)
export WAVE_OPEN_WAIT=${WAVE_OPEN_WAIT:-5}
adb shell svc power stayon true
adb shell setprop log.tag.WaveLaunch DEBUG
adb shell am force-stop com.android.mms
trap 'adb shell setprop log.tag.WaveLaunch \"\" >/dev/null 2>&1 || true' EXIT
out=$(mktemp)
if [[ $mode == warm ]]; then "$here/conversation_open.sh" "$thread" >/dev/null || true; sleep 2; fi
for i in $(seq 1 "$runs"); do
    if [[ $mode == cold ]]; then
        "$here/conversation_open.sh" "$thread" --cold >>"$out" 2>&1 || echo "run failed" >>"$out"
    else
        "$here/conversation_open.sh" "$thread" >>"$out" 2>&1 || echo "run failed" >>"$out"
    fi
    echo "--" >>"$out"
    sleep 1
done
python3 - "$out" "$thread" "$mode" <<'EOF'
import re, statistics, sys
text = open(sys.argv[1]).read()
runs = [r for r in text.split("--\n") if r.strip()]
vals = {}
for r in runs:
    m = re.search(r"display (\d+)\.\.", r)
    if m: vals.setdefault("displayed", []).append(int(m[1]))
    st = re.search(r"Launch stages from ActivityManager START: (.*)", r)
    if st:
        for part in st[1].split("; "):
            k, ms, _ = part.rsplit(" ", 2)
            vals.setdefault(k, []).append(int(ms))
print(f"thread {sys.argv[2]} {sys.argv[3]}: {len(runs)} runs")
order = ["history_requested", "history_received", "rows_ready", "history_revealed", "displayed"]
for k in order + sorted(set(vals) - set(order)):
    v = vals.get(k)
    if not v: continue
    print(f"  {k:24s} median {statistics.median(v):6.0f} ms  range {min(v)}..{max(v)}  n={len(v)}  {v}")
EOF
rm -f "$out"
