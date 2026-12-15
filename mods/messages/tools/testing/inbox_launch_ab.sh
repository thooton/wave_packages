#!/usr/bin/env bash
# Interleaved A/B(/C...) of cold and warm inbox launches for a Messages-only change: each round
# swaps every APK in (swap_bmms.sh: speed-compiled, no reboot), lets the phone settle and runs
# inbox_launch_bench.py; odd rounds go A B C..., even rounds ... C B A, so drift cancels. Checks
# logcat for FATAL/ANR per arm, then inbox_launch_compare.py pools the samples per arm (median,
# IQR, n, difference to A with a 90% interval) and applies its fixed win/regression rule. Swaps A
# back at the end; A must be the APK the module had (swap_bmms.sh --save it first).
# usage: inbox_launch_ab.sh A.apk B.apk [C.apk ...]
#   env: ROUNDS (4), RUNS per mode per arm and round (6), MODES (cold,warm), SETTLE (20 s after
#        a swap), OUT (samples file, default /tmp/inbox_ab.<time>.jsonl; appended to), FIRST
#        (first round, 1; FIRST=2 with the same OUT continues a session split across two locks)
# Hold the phone lock first (ADDR=$(oak adb connect ...); export ANDROID_SERIAL=$ADDR); each arm
# takes ~2.5 min at the defaults (XP3800), so 3 arms x 4 rounds needs two locks (FIRST). Screen
# on and unlocked. Prints only timings.
set -euo pipefail
(( $# >= 2 )) || { sed -n 2,15p "$0"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
rounds=${ROUNDS:-4}; runs=${RUNS:-6}; modes=${MODES:-cold,warm}; settle=${SETTLE:-20}
out=${OUT:-/tmp/inbox_ab.$(date +%s).jsonl}
apks=("$@"); n=${#apks[@]}
labels=(A B C D E F); (( n <= 6 )) || { echo "at most 6 APKs"; exit 2; }
for i in "${!apks[@]}"; do echo "${labels[$i]} = ${apks[$i]} ($(sha1sum "${apks[$i]}" | cut -c1-8))"; done
trap '"$here/swap_bmms.sh" "${apks[0]}" >/dev/null || echo "RESTORE OF A FAILED"' EXIT
arm() {
    local label=$1 apk=$2
    echo "=== $label round $3"
    "$here/swap_bmms.sh" "$apk" >/dev/null
    sleep "$settle"
    local since
    since=$(adb shell 'date +%s' | tr -d '\r\n')
    [[ $since =~ ^[0-9]+$ ]] || { echo 'Could not read device time' >&2; return 1; }
    python3 "$here/inbox_launch_bench.py" --runs "$runs" --modes "$modes" --label "$label" \
        --round "$3" --matched --samples "$out" | awk '/ (displayed|inbox_rows|inbox_cursor) /'
    echo "== FATAL/ANR ($label):"
    adb logcat -d -T "$since.000" -b main -b system -b crash \
        | awk '/ANR in|FATAL EXCEPTION/ && ++count <= 10'
}
for r in $(seq "${FIRST:-1}" "$rounds"); do
    if (( r % 2 )); then order=$(seq 0 $((n - 1))); else order=$(seq $((n - 1)) -1 0); fi
    for i in $order; do arm "${labels[$i]}" "${apks[$i]}" "$r"; done
done
python3 "$here/inbox_launch_compare.py" "$out" || true
