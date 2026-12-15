#!/usr/bin/env bash
# The shared mods/tools/package.sh plus the Messages-only parts: services.jar and libmm_core.so
# (admit_extras), system.prop, removing the old gmsp module, and compiling services.jar on install.
source "$(dirname "$0")/lib/env.sh"
source "$SHARED/admit.sh"
source "$ROOT/tools/lib/admit_extras.sh"
mock_build=$(cat "$ROOT/build/BMms/rcs-mock-build" 2>/dev/null || true)
if [[ $mock_build == true && ${WAVE_RCS_MOCK_BUILD:-0} != 1 ]]; then
    echo 'Refusing to package a mock BMms APK as a release' >&2
    exit 1
fi
if [[ ${WAVE_RCS_MOCK_BUILD:-0} == 1 && $mock_build != true ]]; then
    echo 'Build BMms with WAVE_RCS_MOCK_BUILD=1 before packaging a mock build' >&2
    exit 1
fi
admit
admit_extras
Z="$ROOT/build/zip"; rm -rf "$Z"; mkdir -p "$Z"
mkdir -p "$Z/META-INF/com/google/android"
install -m 0755 "$SHARED/magisk/update-binary" "$Z/META-INF/com/google/android/"
cp "$SHARED/magisk/updater-script" "$Z/META-INF/com/google/android/"
[[ $mock_build != true ]] || touch "$Z/rcs-mock-build"
cp -r "$ROOT/out/system" "$Z/system"
cp "$ROOT/module/service.sh" "$ROOT/module/module.prop" "$Z/"
[ -f "$ROOT/module/system.prop" ] && cp "$ROOT/module/system.prop" "$Z/"
ver=$(sed -n 's/^version=//p' "$Z/module.prop")
[[ $ver =~ ^[0-9]+\.[0-9]+\.[0-9]+$ && $(sed -n 's/^id=//p' "$Z/module.prop") == "$MODULE_ID" ]]
# Embed the same on-device compiler used by deploy.sh.
cat "$ROOT/tools/lib/compile_services.sh" >"$Z/customize.sh"
cat >>"$Z/customize.sh" <<INSTALL
# Module handover; never touch app data. Magisk handles the overlay at boot.
for old in $LEGACY_MODULE_IDS gmsp; do
    [ ! -d /data/adb/modules/\$old ] || touch /data/adb/modules/\$old/remove
done
# FEAT(rcs-gmsp): Compile patched services.jar against this device's boot image so
# the privacy-preserving GmsCompatShim activates cleanly without shipping prebuilt odex.
if [ -f "\$MODPATH/system/framework/services.jar" ]; then
    CUR_FP=\$(getprop ro.build.fingerprint)
    CUR_SDK=\$(getprop ro.build.version.sdk)
    case "\$CUR_FP:\$CUR_SDK" in
        Sonim/*/XP3800:8.1.0/*:27)
            ui_print "- Optimizing GmsCompatShim services.jar (once per update)..."
            if compile_services_oat "\$MODPATH/system/framework"; then
                ui_print "- GmsCompatShim compiled cleanly"
            else
                ui_print "! dex2oat failed for services.jar; skipping OS shim to keep boot safe"
                rm -rf "\$MODPATH/system/framework"
            fi
            ;;
        *)
            ui_print "! Unsupported device/firmware for GmsCompatShim (\$CUR_FP); skipping services.jar"
            rm -rf "\$MODPATH/system/framework"
            ;;
    esac
fi
# FEAT(rcs): RCS setup hides root from the temporary Google apps with Magisk's DenyList, which
# only takes effect with Zygisk. Turn both on here; the reboot that finishes this install
# activates them. Install-time only, so a later manual change in Magisk is left alone.
if [ "\${MAGISK_VER_CODE:-0}" -ge 24000 ] && command -v magisk >/dev/null 2>&1; then
    if magisk --sqlite "REPLACE INTO settings (key,value) VALUES('zygisk',1)" >/dev/null 2>&1 &&
       magisk --sqlite "REPLACE INTO settings (key,value) VALUES('denylist',1)" >/dev/null 2>&1; then
        ui_print "- Enabled Zygisk and DenyList (active after reboot)"
    else
        ui_print "! Could not enable Zygisk; turn it on in Magisk for RCS setup"
    fi
fi
set_perm_recursive "\$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "\$MODPATH/service.sh" 0 0 0755
INSTALL
suffix=
[[ $mock_build != true ]] || suffix=-mock
out="$ROOT/out/${MODULE_ID//_/-}-$ver$suffix.zip"; rm -f "$out"
(cd "$Z" && zip -qr -X "$out" .)
printf 'Packaged %s\n' "$out"
