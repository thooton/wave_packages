#!/usr/bin/env bash
# tools/testing/install_release.sh [version|zip] [--no-reboot]: put a released Messages Improved
# back on the test phone after testing a dev build (tools/deploy.sh). Downloads the GitHub
# release asset (default: the version in module/module.prop), installs its module.prop,
# service.sh and system/ as the Magisk module exactly like a Wave install, drops the stale
# compiled code and reboots. module/service.sh recompiles ~90 s after boot.
set -euo pipefail
source "$(dirname "$0")/../lib/env.sh"
arg=${1:-$(sed -n 's/^version=//p' "$ROOT/module/module.prop")}
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
if [ -f "$arg" ]; then
    cp "$arg" "$tmp/m.zip"
else
    curl -fsSLo "$tmp/m.zip" \
        "https://github.com/thooton/wave_packages/releases/download/messages-improved-$arg/messages-improved-$arg.zip"
fi
mkdir "$tmp/x" && (cd "$tmp/x" && unzip -q ../m.zip)
grep -q "^id=$MODULE_ID$" "$tmp/x/module.prop" || { echo "not a $MODULE_ID module zip"; exit 1; }
STAGE=/data/local/tmp/$MODULE_ID
adb shell "rm -rf $STAGE; mkdir -p $STAGE"
adb push "$tmp/x/module.prop" "$tmp/x/service.sh" "$tmp/x/system" $STAGE/ >/dev/null
adb shell su -c "'
set -e
M=/data/adb/modules/$MODULE_ID
rm -rf \$M; mkdir -p \$M; cp -r $STAGE/module.prop $STAGE/service.sh $STAGE/system \$M/
chown -R 0:0 \$M; find \$M -type d -exec chmod 755 {} +; find \$M -type f -exec chmod 644 {} +; chmod 755 \$M/service.sh
chcon -R u:object_r:system_file:s0 \$M/system
for a in \$(ls \$M/system/*/); do rm -f /data/dalvik-cache/*/system@*@\$a@*; done
rm -rf /data/system/package_cache/*
rm -rf $STAGE
grep ^version \$M/module.prop
'"
[ "${2:-}" = --no-reboot ] || { adb reboot; echo "rebooting"; }
