#!/usr/bin/env bash
# Interleaved A/B of incoming SMS latency (sms_latency.py) for a Messages-only (BMms) change:
# each round swaps in A then B (B then A on even rounds) with swap_bmms.sh and runs
# sms_latency.py on the same fixture sender, then a burst check, writing one JSON per arm.
# usage: sms_latency_ab.sh A.apk B.apk OUTDIR [rounds=2] [runs=7] [modes=background,inbox,thread,cold]
#        [burst=5] [first_round=1]       (env FG_RUNS=N adds sms_burst_frames.py per arm)
# A must be the APK the module has now (swap_bmms.sh --save it first); it is swapped back at the
# end and the fixture SMS are deleted. Hold the phone lock first (ADDR=$(oak adb connect ...);
# export ANDROID_SERIAL=$ADDR) and keep the session under the lock's hard cap (an arm with the
# default modes is ~9 min, so one round fits a 30 min lock window; run round 2 in the next window
# with first_round=2 for B-then-A order; an arm with FG_RUNS=7 is ~14 min, so with it run one
# arm per window: ONLY_ARM=B then ONLY_ARM=A). Each arm starts from an empty fixture thread. Timings on
# the XP3800 drift by ~20% within the first half hour after a reboot, so never compare arms from
# different boots or sessions: compare A and B pooled over whole ABBA rounds with
# sms_latency_compare.py OUTDIR... (docs/fixes/performance/sms-receive.md).
set -euo pipefail
a=${1:?usage: sms_latency_ab.sh A.apk B.apk OUTDIR [rounds] [runs] [modes] [burst]}
b=${2:?B.apk}
out=${3:?OUTDIR}
rounds=${4:-2}
runs=${5:-7}
modes=${6:-background,inbox,thread,cold}
burst=${7:-5}
first=${8:-1}  # first round number: split rounds across lock windows (1 then 2 keeps ABBA order)
only=${ONLY_ARM:-}  # ONLY_ARM=A or B: run just that arm of each round (one arm per lock window)
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$out"
"$here/push.sh" >/dev/null
adb shell svc power stayon true
arm() {
    echo "=== $1 ($(sha1sum "$2" | cut -c1-8))"
    "$here/swap_bmms.sh" "$2" >/dev/null
    # Same fixture thread size for every arm (a fresh thread is made by the first run).
    python3 "$here/sms_latency.py" --cleanup >/dev/null
    sleep 10
    python3 "$here/sms_latency.py" --runs "$runs" --modes "$modes" --label "$1" --out "$out/$1.json" \
        | grep -v '^{"mode'
    if [ "$burst" -gt 0 ]; then
        python3 "$here/sms_latency.py" --runs 1 --modes background --burst "$burst" --gap 300 \
            --label "$1 burst" --out "$out/$1-burst.json" | grep '^{"mode' | tail -1
    fi
    # FG_RUNS=N: foreground input/frame timing during an SMS burst (sms_burst_frames.py), N runs
    # per target, each arm from an empty fixture thread; ~2.5 min per arm for N=7.
    if [ "${FG_RUNS:-0}" -gt 0 ]; then
        python3 "$here/sms_burst_frames.py" --cleanup >/dev/null
        python3 "$here/sms_burst_frames.py" --runs "$FG_RUNS" --label "$1" --out "$out/$1-fg.json" \
            | grep -v '^{' || true
    fi
}
cleanup() {
    "$here/swap_bmms.sh" "$a" >/dev/null || echo "RESTORE FAILED: swap $a back by hand"
    python3 "$here/sms_latency.py" --cleanup || true
    [ "${FG_RUNS:-0}" -gt 0 ] && { python3 "$here/sms_burst_frames.py" --cleanup || true; }
    adb shell svc power stayon false || true
}
trap cleanup EXIT
for r in $(seq "$first" $((first + rounds - 1))); do
    if (( r % 2 )); then order="A B"; else order="B A"; fi
    for x in $order; do
        [ -z "$only" ] || [ "$only" = "$x" ] || continue
        if [ "$x" = A ]; then arm "A$r" "$a"; else arm "B$r" "$b"; fi
    done
done
