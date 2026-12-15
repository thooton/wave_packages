#!/usr/bin/env bash
# End-to-end carrier provisioning scenarios on a real phone against rcs_mock_acs.py.
# Usage: rcs_mock_e2e.sh <serial> [scenario...]
# Needs the module installed, Messages as default SMS app, and root. Each scenario runs the real
# setup wizard (test mode: no Google apps, no bridge server) and checks the outcome in logcat.
set -u
S=$1; shift
HERE=$(cd "$(dirname "$0")" && pwd)
PORT=8099
ALL=(otp_empty200 otp_511 otp_custom otp_needs_msisdn network_auth disabled wrong_otp renewal_fail)
SCEN=("${@:-${ALL[@]}}")
declare -A WANT=(
  [otp_empty200]=ok [otp_511]=ok [otp_custom]=ok [otp_needs_msisdn]=ok [network_auth]=ok
  [disabled]="disabled config" [wrong_otp]="rejected the code" [no_sms]="no verification SMS arrived"
  [renewal_fail]="disabled config")
a() { adb -s "$S" shell "$@"; }

adb -s "$S" reverse tcp:$PORT tcp:$PORT >/dev/null
python3 "$HERE/rcs_mock_acs.py" --serial "$S" --port $PORT > /tmp/rcs_mock_acs.log 2>&1 &
MOCK=$!
trap 'kill $MOCK 2>/dev/null; a "su -c \"setprop persist.wave.rcs_mock_acs \\\"\\\"; setprop persist.wave.rcs_mock_otp_pattern \\\"\\\"\""' EXIT
until curl -s "http://127.0.0.1:$PORT/_log" >/dev/null; do sleep 0.3; done
a "su -c 'setprop persist.wave.rcs_mock_acs http://127.0.0.1:$PORT/'"

pass=0; fail=0
for sc in "${SCEN[@]}"; do
  curl -s "http://127.0.0.1:$PORT/_scenario?name=$sc" >/dev/null
  if [ "$sc" = otp_custom ]; then pat='PIN ([0-9]{6})'; else pat=''; fi
  a "su -c \"setprop persist.wave.rcs_mock_otp_pattern '$pat'\""
  # logcat's own clock (local time); `date` in adb shell may print UTC.
  T=$(a 'log -t WaveRcsE2E mark; logcat -d -v time -s WaveRcsE2E:I | tail -1' | tr -d '\r' | cut -c1-18)
  a "su -c 'am force-stop com.android.mms; am start -n com.android.mms/.ui.MessagingReportsPreferenceActivity --es msg_type wave_rcs_wizard'" >/dev/null
  w=$((SECONDS + 30))
  until a "uiautomator dump /data/local/tmp/ui.xml >/dev/null 2>&1; grep -q 'text=\"CONTINUE\"' /data/local/tmp/ui.xml"; do
    [ $SECONDS -gt $w ] && { echo "FAIL $sc: wizard did not open"; fail=$((fail+1)); continue 2; }; sleep 1; done
  a "input tap 190 296"
  end=$((SECONDS + 200)); res=""
  while [ $SECONDS -lt $end ]; do
    res=$(a "logcat -d -T '$T' -s WaveRcsProv:I | grep -m1 -E 'TEST MODE: (provisioning and renewal succeeded|failed)'" | tr -d '\r')
    [ -n "$res" ] && break; sleep 2
  done
  want=${WANT[$sc]}
  if [ "$want" = ok ]; then ok=$(echo "$res" | grep -c "succeeded"); else ok=$(echo "$res" | grep -c "$want"); fi
  if [ "$ok" -gt 0 ]; then pass=$((pass+1)); echo "PASS $sc: ${res#*TEST MODE: }"
  else fail=$((fail+1)); echo "FAIL $sc (want: $want): ${res:-no result}"; curl -s "http://127.0.0.1:$PORT/_log"; echo; fi
  left=$(a "su -c 'content query --uri content://sms/inbox --projection _id --where address=3538'" | grep -c _id)
  [ "$left" -gt 0 ] && [ "$sc" != wrong_otp ] && [ "$sc" != disabled ] && echo "  note: $left verification text(s) left in inbox"
  a "su -c 'cmd appops set com.android.shell WRITE_SMS allow; content delete --uri content://sms --where \"address=3538\"'" >/dev/null 2>&1
done
echo "rcs_mock_e2e: $pass passed, $fail failed"
[ $fail -eq 0 ]
