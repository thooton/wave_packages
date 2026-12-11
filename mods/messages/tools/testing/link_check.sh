#!/bin/bash
# tools/testing/link_check.sh [fuzz] [countries...]   (PERF(scroll), docs/fixes/performance/scroll.md)
# Runs LinkCheck (stock Linkify vs the installed BMms WaveScroll phone-pass skip, same links) with
# the phone's SIM country, then with each given gsm.sim.operator.iso-country value set as root
# ("-" stands for empty), restoring the original value on exit. Needs the dev BMms installed and
# debug.wave.scroll.stock unset. Prints LINKCHECK_OK/FAIL per country.
set -uo pipefail
cd "$(dirname "$0")/../.."
fuzz=${1:-3000}; shift || true
tools/testing/push.sh >/dev/null
apk=$(adb shell pm path com.android.mms | tr -d '\r' | sed -n 's/^package://p' | head -1)
orig=$(adb shell getprop gsm.sim.operator.iso-country | tr -d '\r')
restore() { adb shell su -c "'setprop gsm.sim.operator.iso-country \"$orig\"'"; echo "restored country=[$(adb shell getprop gsm.sim.operator.iso-country | tr -d '\r')] (was [$orig])"; }
trap restore EXIT
run() { adb shell su -c "'CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin LinkCheck $apk $fuzz $1'" 2>&1 | grep -v '^Picked up'; }
echo "== phone's country [$orig]"; run 6
seed=7
for c in "$@"; do
  v=$c; [ "$v" = - ] && v=
  adb shell su -c "'setprop gsm.sim.operator.iso-country \"$v\"'"
  echo "== country [$(adb shell getprop gsm.sim.operator.iso-country | tr -d '\r')]"; run $seed
  seed=$((seed + 1))
done
