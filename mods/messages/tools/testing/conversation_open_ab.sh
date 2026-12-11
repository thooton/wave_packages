#!/usr/bin/env bash
# Interleaved A/B of cold (and optionally warm) conversation opens for a Messages-only change:
# for each round, swap in A (release) then B (test) with swap_bmms.sh and run
# conversation_open_bench.sh per thread, then check logcat for FATAL/ANR on each arm.
# usage: conversation_open_ab.sh A.apk B.apk "THREAD..." [rounds=2] [runs=7] [warm_threads]
# Hold the phone lock first (ADDR=$(oak adb connect ...); export ANDROID_SERIAL=$ADDR) and keep
# the session under the lock's hard cap (each arm ~1 min per thread). The script swaps A back in
# at the end; A must be the APK the module had (swap_bmms.sh --save it first).
# Prints only timings. Compare medians from the same session; sessions drift by tens of ms.
set -euo pipefail
a=${1:?usage: conversation_open_ab.sh A.apk B.apk "THREAD..." [rounds] [runs] [warm_threads]}
b=${2:?B.apk}
threads=${3:?threads}
rounds=${4:-2}
runs=${5:-7}
warm=${6:-}
here=$(cd "$(dirname "$0")" && pwd)
adb shell svc power stayon true
arm() {
    echo "=== $1 ($(sha1sum "$2" | cut -c1-8))"
    "$here/swap_bmms.sh" "$2" >/dev/null
    sleep 15
    adb logcat -c
    for t in $threads; do "$here/conversation_open_bench.sh" "$t" "$runs" cold; done
    for t in $warm; do "$here/conversation_open_bench.sh" "$t" "$runs" warm; done
    echo "== FATAL/ANR ($1):"
    adb logcat -d -b crash | grep -E 'FATAL|ANR' | head || true
    adb logcat -d | grep -E 'ANR in|FATAL EXCEPTION' | head || true
}
trap '"$here/swap_bmms.sh" "$a" >/dev/null; adb shell setprop log.tag.WaveLaunch \"\" >/dev/null 2>&1 || true' EXIT
for r in $(seq 1 "$rounds"); do
    if (( r % 2 )); then arm "A$r" "$a"; arm "B$r" "$b"; else arm "B$r" "$b"; arm "A$r" "$a"; fi
done
