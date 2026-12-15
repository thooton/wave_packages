#!/usr/bin/env bash
# The shared mods/tools/package.sh plus the Messages-only parts: services.jar and libmm_core.so
# (admit_extras), system.prop, removing the old gmsp module, and compiling services.jar on install.
source "$(dirname "$0")/lib/env.sh"
source "$SHARED/admit.sh"
source "$ROOT/tools/lib/admit_extras.sh"
admit
admit_extras
Z="$ROOT/build/zip"; rm -rf "$Z"; mkdir -p "$Z"
mkdir -p "$Z/META-INF/com/google/android"
install -m 0755 "$SHARED/magisk/update-binary" "$Z/META-INF/com/google/android/"
cp "$SHARED/magisk/updater-script" "$Z/META-INF/com/google/android/"
cp -r "$ROOT/out/system" "$Z/system"
cp "$ROOT/module/service.sh" "$ROOT/module/module.prop" "$Z/"
[ -f "$ROOT/module/system.prop" ] && cp "$ROOT/module/system.prop" "$Z/"
ver=$(sed -n 's/^version=//p' "$Z/module.prop")
[[ $ver =~ ^[0-9]+\.[0-9]+\.[0-9]+$ && $(sed -n 's/^id=//p' "$Z/module.prop") == "$MODULE_ID" ]]
cat >"$Z/customize.sh" <<INSTALL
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
            ui_print "- Compiling GmsCompatShim services.jar..."
            mkdir -p "\$MODPATH/system/framework/oat/arm"
            rm -f "\$MODPATH/system/framework/oat/arm/services.art"
            mknod "\$MODPATH/system/framework/oat/arm/services.art" c 0 0 2>/dev/null || true
            if dex2oat --dex-file="\$MODPATH/system/framework/services.jar" --dex-location="/system/framework/services.jar" --oat-file="\$MODPATH/system/framework/oat/arm/services.odex" --boot-image=/system/framework/boot.art --instruction-set=arm --compiler-filter=quicken >/dev/null 2>&1; then
                rm -f /data/dalvik-cache/*/system@framework@services.jar*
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
set_perm_recursive "\$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "\$MODPATH/service.sh" 0 0 0755
INSTALL
out="$ROOT/out/${MODULE_ID//_/-}-$ver.zip"; rm -f "$out"
(cd "$Z" && zip -qr -X "$out" .)
printf 'Packaged %s\n' "$out"
