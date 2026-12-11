#!/usr/bin/env bash
# Swap only the Messages APK inside the installed Messages Improved module and AOT-compile it
# (speed, as module/service.sh does), without a reboot, for A/B timing of a BMms-only change.
# usage: swap_bmms.sh APK            install APK in place of the module's BMms.apk
#        swap_bmms.sh --save OUT.apk  copy the module's current BMms.apk to OUT.apk first
#        swap_bmms.sh --recover       put back the recovery copy left by an interrupted swap
# Restore afterwards by swapping the saved (released) APK back. Test phone only.
#
# Safety: the APK is written into the existing file (same inode) so Magisk's bind mount of
# /system shows it at once; that write can't be atomic, so before it the current BMms.apk is
# copied to /data/local/tmp/bmms-prev.apk, and that copy is only deleted once the new APK is
# verified (a failed write puts it back). A swap that was killed half way leaves the copy; the
# next swap keeps it until it verifies, and --recover writes it back. The staged APK must match
# the local checksum before anything is written, and swaps to one phone are serialized (flock),
# so the restore of an A/B stopped mid-swap lands after the swap it interrupted.
set -euo pipefail
M=/data/adb/modules/messages_improved/system/priv-app/BMms/BMms.apk
P=/data/local/tmp/bmms-prev.apk
exec 9>"/tmp/swap_bmms.${ANDROID_SERIAL:-default}.lock"; flock 9
helper=/data/local/tmp/swap_bmms.$$.sh stage=/data/local/tmp/bmms-new.$$.apk
trap 'rm -f "/tmp/swap_bmms.$$.sh"; adb shell rm -f "$helper" "$stage" >/dev/null 2>&1 || true' EXIT
# A kill lets the running step (a push, or the write on the phone) finish, then cleans up.
trap 'exit 143' TERM INT HUP
# Runs as root on the phone: swap MODE STAGE WANT
cat > "/tmp/swap_bmms.$$.sh" <<EOF
M=$M; P=$P; mode=\$1; S=\$2; W=\$3
sum() { sha1sum "\$1" 2>/dev/null | cut -d' ' -f1; }
if [ "\$mode" = recover ]; then
    [ -f \$P ] || { echo "no recovery copy"; exit 1; }
    pw=\$(sum \$P); cat \$P > \$M
    [ "\$(sum \$M)" = "\$pw" ] || { echo "recover failed; copy kept at \$P"; exit 2; }
    rm -f \$P /data/dalvik-cache/*/system@priv-app@BMms@*; echo "recovered \$pw"; exit 0
fi
[ "\$(sum "\$S")" = "\$W" ] || { rm -f "\$S"; echo "staged APK missing or incomplete; BMms.apk not changed"; exit 1; }
if [ -f \$P ]; then
    echo "keeping the recovery copy of an interrupted swap (\$P, \$(sum \$P)) until this one verifies"
else
    cp \$M \$P.tmp && mv \$P.tmp \$P || { rm -f "\$S" \$P.tmp; echo "could not copy BMms.apk; not changed"; exit 1; }
fi
pw=\$(sum \$P)
cat "\$S" > \$M
if [ "\$(sum \$M)" != "\$W" ]; then
    cat \$P > \$M
    if [ "\$(sum \$M)" = "\$pw" ]; then rm -f \$P "\$S"; echo "write failed; the previous BMms.apk was put back"; exit 1; fi
    echo "write failed and so did putting the previous one back: recovery copy at \$P (--recover)"; exit 2
fi
rm -f \$P "\$S" /data/dalvik-cache/*/system@priv-app@BMms@*
EOF
adb push "/tmp/swap_bmms.$$.sh" "$helper" >/dev/null; rm -f "/tmp/swap_bmms.$$.sh"
run() { local r=0; adb shell su -c "'sh $helper $*'" || r=$?; adb shell rm -f "$helper"; return $r; }
if [[ ${1:-} == --save ]]; then
    adb shell rm -f "$helper"
    adb shell su -c "'cp $M /data/local/tmp/bmms-save.apk; chmod 644 /data/local/tmp/bmms-save.apk'"
    adb pull /data/local/tmp/bmms-save.apk "${2:?out.apk}" >/dev/null
    adb shell rm -f /data/local/tmp/bmms-save.apk
    sha1sum "$2"; exit 0
fi
if [[ ${1:-} == --recover ]]; then
    adb shell am force-stop com.android.mms
    run recover - -
    adb shell cmd package compile -m speed -f com.android.mms >/dev/null
    adb shell am force-stop com.android.mms; exit 0
fi
apk=${1:?usage: swap_bmms.sh APK | --save OUT.apk | --recover}
want=$(sha1sum "$apk" | cut -d' ' -f1)
adb push "$apk" "$stage" >/dev/null || true
adb shell am force-stop com.android.mms
run swap "$stage" "$want"
got=$(adb shell sha1sum /system/priv-app/BMms/BMms.apk | cut -d' ' -f1)
[[ $want == "$got" ]] || { echo "mounted APK $got != $want"; exit 1; }
adb shell cmd package compile -m speed -f com.android.mms
adb shell dumpsys package com.android.mms | grep -m1 -o 'status=[^,]*, compilation_filter=[a-z-]*'
adb shell am force-stop com.android.mms
echo "BMms $want installed"
