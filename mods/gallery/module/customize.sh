# Magisk runs this before staging any system overlay. A carrier/build
# fingerprint doesn't determine which Gallery APK is on the phone.
[ "$(getprop ro.product.device)" = XP3800 ] && [ "$(getprop ro.build.version.sdk)" = 27 ] ||
    abort "! Gallery Improved requires a Sonim XP3800 running Android 8.1."
[ "${BOOTMODE:-false}" = true ] ||
    abort "! Install Gallery Improved from Wave or Magisk while Android is running."

apk=system/priv-app/BorqsGallery/BorqsGallery.apk
live=/$apk
if [ "$(pm path com.android.gallery3d 2>/dev/null)" != "package:$live" ]; then
    abort "! Gallery Improved needs the built-in BorqsGallery APK at its stock path."
fi

gallery_stock_matches() {
    [ -f "$1" ] || return 1
    gallery_sum=$(sha256sum "$1" 2>/dev/null) || return 1
    [ "${gallery_sum%% *}" = @STOCK_SHA256@ ]
}

# Check the underlying system APK, not an already-mounted module during an
# update. If this Magisk has no mirror, only accept a matching live stock APK.
magisk_tmp=$(magisk --path 2>/dev/null) || magisk_tmp=
stock="$live"
if [ -n "$magisk_tmp" ] && [ -f "$magisk_tmp/.magisk/mirror/$apk" ]; then
    stock="$magisk_tmp/.magisk/mirror/$apk"
fi
gallery_stock_matches "$stock" ||
    abort "! Stock Gallery does not match this release. If Gallery is already modified, disable its mod and reboot before retrying."

# Don't try to install over some other module's Gallery, but allow upgrades
# when our prior copy is mounted. A stock mirror alone doesn't detect this.
gallery_stock_matches "$live" || [ "$live" -ef "/data/adb/modules/gallery_improved/$apk" ] ||
    abort "! Another mod has replaced Gallery. Disable it and reboot before retrying."

set_perm_recursive "$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "$MODPATH/service.sh" 0 0 0755
