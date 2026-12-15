#!/system/bin/sh
# Shared by the Magisk installer and the development deploy script. Runs on the handset.
compile_services_oat() (
    framework=$1
    oat="$framework/oat/arm"
    mkdir -p "$oat" || exit 1
    # The jar contains the whole system server, not just the RCS setup shim. Quicken
    # leaves the stock ActivityManager/WindowManager/Binder paths interpreted. Compile
    # once at install time so ordinary UI work doesn't pay for RCS on every boot.
    variant=$(getprop dalvik.vm.isa.arm.variant)
    features=$(getprop dalvik.vm.isa.arm.features)
    dex2oat --dex-file="$framework/services.jar" --dex-location=/system/framework/services.jar \
        --oat-file="$oat/services.odex" --boot-image=/system/framework/boot.art \
        --instruction-set=arm --instruction-set-variant="${variant:-default}" \
        --instruction-set-features="${features:-default}" --compiler-filter=speed \
        --compile-pic -j2 || exit 1
    [ -s "$oat/services.odex" ] && [ -s "$oat/services.vdex" ] || exit 1
    # Try to hide the stock app image without replacing the entire framework/oat dir.
    rm -f "$oat/services.art"
    mknod "$oat/services.art" c 0 0 2>/dev/null || true
    # ART may have cached a quickened copy from the old overlay.
    rm -f /data/dalvik-cache/*/system@framework@services.jar*
)
