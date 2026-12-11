#!/usr/bin/env bash
# Swap only the Messages APK inside the installed Messages Improved module and AOT-compile it
# (speed, as module/service.sh does), without a reboot, for A/B timing of a BMms-only change.
# usage: swap_bmms.sh APK            install APK in place of the module's BMms.apk
#        swap_bmms.sh --save OUT.apk  copy the module's current BMms.apk to OUT.apk first
# Restore afterwards by swapping the saved (released) APK back. Test phone only.
set -euo pipefail
M=/data/adb/modules/messages_improved/system/priv-app/BMms/BMms.apk
if [[ ${1:-} == --save ]]; then
    adb shell su -c "'cp $M /data/local/tmp/bmms-save.apk; chmod 644 /data/local/tmp/bmms-save.apk'"
    adb pull /data/local/tmp/bmms-save.apk "${2:?out.apk}" >/dev/null
    adb shell rm -f /data/local/tmp/bmms-save.apk
    sha1sum "$2"; exit 0
fi
apk=${1:?usage: swap_bmms.sh APK | --save OUT.apk}
adb push "$apk" /data/local/tmp/bmms-new.apk >/dev/null
adb shell am force-stop com.android.mms
# Write into the existing file (same inode) so Magisk's bind mount of /system shows it at once.
adb shell su -c "'cat /data/local/tmp/bmms-new.apk > $M; rm -f /data/local/tmp/bmms-new.apk; rm -f /data/dalvik-cache/*/system@priv-app@BMms@*'"
want=$(sha1sum "$apk" | cut -d' ' -f1)
got=$(adb shell sha1sum /system/priv-app/BMms/BMms.apk | cut -d' ' -f1)
[[ $want == "$got" ]] || { echo "mounted APK $got != $want"; exit 1; }
adb shell cmd package compile -m speed -f com.android.mms
adb shell dumpsys package com.android.mms | grep -m1 -o 'status=[^,]*, compilation_filter=[a-z-]*'
adb shell am force-stop com.android.mms
echo "BMms $want installed"
