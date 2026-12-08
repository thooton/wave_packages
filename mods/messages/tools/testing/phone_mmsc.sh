#!/bin/bash
# tools/testing/phone_mmsc.sh on|off
# MMS test network without `adb reverse`, for phones reached through a TCP bridge (oak adb), where
# `adb reverse` fails and can drop the connection. Magisk's busybox httpd serves the fake MMSC's
# M-Retrieve.conf files on the phone itself at http://127.0.0.1:8098 (the address in the
# notifications that fake_mmsc.py builds), and a CGI answers the phone's NotifyResp/Acknowledge
# posts with an empty 200. tools/testing/mms_inject.sh copies each message there when
# PHONE_MMSC=1. Receive only: M-Send.req gets no M-Send.conf. Props reset on reboot.
#   python3 tools/testing/fake_mmsc.py &        # still builds the PDUs on the host
#   tools/testing/phone_mmsc.sh on
#   PHONE_MMSC=1 tools/testing/mms_inject.sh +15550001 +15550002,+15550003 "hello group"
#   tools/testing/phone_mmsc.sh off
set -euo pipefail
D=/data/local/tmp/mmsc
BB=/data/adb/magisk/busybox
case "${1:-on}" in
on)
    cgi=$(mktemp)
    printf '#!/system/bin/sh\ncat >/dev/null\nprintf "Content-Type: application/vnd.wap.mms-message\\r\\n\\r\\n"\n' > "$cgi"
    adb shell su -c "'pkill -f \"[h]ttpd -p 127.0.0.1:8098\"; rm -rf $D'" || true
    adb shell "mkdir -p $D/mms $D/cgi-bin"
    adb push "$cgi" $D/cgi-bin/mmsc >/dev/null; rm -f "$cgi"
    adb shell chmod 755 $D/cgi-bin/mmsc
    adb shell su -c "'$BB httpd -p 127.0.0.1:8098 -h $D && setprop debug.wave.mms.testnet 1 && setprop debug.wave.mms.mmsc http://127.0.0.1:8098/cgi-bin/mmsc'"
    echo "on-phone MMS test network on (inject with PHONE_MMSC=1 tools/testing/mms_inject.sh)";;
off)
    adb shell su -c "'pkill -f \"[h]ttpd -p 127.0.0.1:8098\" || true; rm -rf $D; setprop debug.wave.mms.testnet \"\"; setprop debug.wave.mms.mmsc \"\"'"
    echo "on-phone MMS test network off";;
esac
