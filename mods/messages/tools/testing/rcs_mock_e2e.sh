#!/usr/bin/env bash
# End-to-end carrier provisioning scenarios on a real phone against rcs_mock_acs.py.
# Usage: rcs_mock_e2e.sh <serial> [scenario...]
# Needs the module installed, Messages as default SMS app, and root. Each scenario runs the real
# setup wizard (test mode: no Google apps, no bridge server) and checks the outcome in logcat.
set -u
S=$1; shift
HERE=$(cd "$(dirname "$0")" && pwd)
PORT=8099
ALL=(otp_empty200 otp_511 otp_custom otp_needs_msisdn network_auth disabled wrong_otp renewal_fail rate_limited no_sms google_active google_token_only google_inactive)
SCEN=("$@"); if [ "$#" -eq 0 ]; then SCEN=("${ALL[@]}"); fi
declare -A WANT=(
  [otp_empty200]=ok [otp_511]=ok [otp_custom]=ok [otp_needs_msisdn]=ok [network_auth]=ok
  [disabled]="disabled config" [wrong_otp]="rejected the code" [no_sms]="no verification SMS arrived"
  [renewal_fail]="disabled config" [rate_limited]="rate-limiting requests" [google_active]=ok [google_token_only]=ok
  [google_inactive]="not active and has no rotating ACS token")
a() { adb -s "$S" shell "$@"; }
if ! a "su -c 'test -f /data/adb/modules/messages_improved/rcs-mock-build'"; then
  echo 'Install and boot the -mock module on the test phone first.' >&2; exit 1
fi
for sc in "${SCEN[@]}"; do
  if [[ ! -v WANT[$sc] ]]; then echo "Unknown scenario: $sc" >&2; exit 1; fi
done


adb -s "$S" reverse tcp:$PORT tcp:$PORT >/dev/null
python3 "$HERE/rcs_mock_acs.py" --serial "$S" --port $PORT > /tmp/rcs_mock_acs.log 2>&1 &
MOCK=$!
cleanup() {
  kill "$MOCK" 2>/dev/null || true
  a "su -c 'setprop persist.wave.rcs_mock_acs \"\"; setprop persist.wave.rcs_mock_otp_pattern \"\"; setprop persist.wave.rcs_mock_google \"\"'" >/dev/null
  adb -s "$S" reverse --remove tcp:$PORT >/dev/null
}
trap cleanup EXIT
w=$((SECONDS + 10))
until curl -fsS --max-time 2 "http://127.0.0.1:$PORT/_log" >/dev/null; do
  if ! kill -0 "$MOCK" 2>/dev/null || [ "$SECONDS" -ge "$w" ]; then exit 1; fi
  sleep 0.3
done
a "su -c 'setprop persist.wave.rcs_mock_acs http://127.0.0.1:$PORT/'" || exit 1
[[ $(a 'getprop persist.wave.rcs_mock_acs' | tr -d '\r') == "http://127.0.0.1:$PORT/" ]] || exit 1

pass=0; fail=0
for sc in "${SCEN[@]}"; do
  curl -s "http://127.0.0.1:$PORT/_scenario?name=$sc" >/dev/null
  if [ "$sc" = otp_custom ]; then pat='MyCarrier chat: PIN ([0-9]{6}) - promo 2024 code ignored'; else pat=''; fi
  a "su -c \"setprop persist.wave.rcs_mock_otp_pattern '$pat'\""
  case "$sc" in google_*) fixture=${sc#google_};; *) fixture='';; esac
  a "su -c \"setprop persist.wave.rcs_mock_google '$fixture'\"" || exit 1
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
  if [[ $sc == rate_limited && $ok -gt 0 ]]; then
    requests=$(curl -fsS --max-time 3 "http://127.0.0.1:$PORT/_log") || requests=''
    if [[ $requests != rate_limited:* || $requests == *$'\n'* ]]; then
      ok=0
      res='expected exactly one carrier request after HTTP 429'
    fi
  fi
  if [ "$ok" -gt 0 ]; then pass=$((pass+1)); echo "PASS $sc: ${res#*TEST MODE: }"
  else fail=$((fail+1)); echo "FAIL $sc (want: $want): ${res:-no result}"; curl -s "http://127.0.0.1:$PORT/_log"; echo; fi
  # Remove only the synthetic sender's messages, and restore shell's test-only app-op.
  a "cmd appops set com.android.shell WRITE_SMS allow; content delete --uri content://sms --where \"address='WaveRcsMock'\"; cmd appops set com.android.shell WRITE_SMS default" >/dev/null 2>&1
done
echo "rcs_mock_e2e: $pass passed, $fail failed"
[ $fail -eq 0 ]
