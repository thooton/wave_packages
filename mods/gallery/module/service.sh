#!/system/bin/sh
# The overlay replaces the stock AOT-compiled dex. Compile after boot, as for
# the other APK mods, so opening Gallery need not wait for idle maintenance.
(
    until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 5; done
    sleep 90
    cmd package compile -m speed com.android.gallery3d >/dev/null 2>&1
) &
