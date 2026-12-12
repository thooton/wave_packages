#!/usr/bin/env bash
# One lock session of idle measurements for one installed BMms build (idle_wakeups.py per mode).
# usage: idle_session.sh OUTDIR LABEL [modes]   modes default "fg off bg"
# env: FG="windows window_s settle_s" (default "5 60 60"), OFF / BG (default "4 120 30"),
#      PROCS (default com.android.mms,com.android.phone).
# Hold the lock with: ADDR=$(oak adb connect --idle 15m --ttl 30m --reason idle); export ANDROID_SERIAL=$ADDR
# Checks logcat for FATAL/ANR from Messages after each mode. Leaves the screen on.
set -euo pipefail
out=${1:?OUTDIR}; label=${2:?LABEL}; modes=${3:-fg off bg}
here=$(dirname "$0"); mkdir -p "$out"
PROCS=${PROCS:-com.android.mms,com.android.phone}
for m in $modes; do
    case $m in fg) set -- ${FG:-5 60 60};; off) set -- ${OFF:-4 120 30};; bg) set -- ${BG:-4 120 30};; esac
    adb logcat -c
    python3 "$here/idle_wakeups.py" --mode "$m" --windows "$1" --window-s "$2" --settle-s "$3" \
        --procs "$PROCS" ${UNPLUG:+--unplug} --label "$label" --json "$out/$label-$m.json" | tee "$out/$label-$m.txt"
    bad=$(adb logcat -d -b main -b system -b crash | grep -E 'FATAL EXCEPTION|ANR in com.android.mms' || true)
    [ -z "$bad" ] && echo "logcat: no FATAL/ANR" || { echo "logcat: $bad"; echo "$bad" > "$out/$label-$m.bad"; }
done
