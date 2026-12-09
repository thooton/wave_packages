# Gallery Improved

Gallery Improved is a systemless Magisk overlay for the stock Gallery on the
Sonim XP3800. It changes the shared rendering surface used for Gallery albums
and for **Select item** when an app requests a photo. It does not replace the
Gallery interface or change stored images.

The stock app requests a 16-bit RGB565 EGL config and holds an RGB565
`SurfaceView`. The overlay uses RGBA8888 for both, keeping the existing GLES 1
renderer and its stencil-selection policy. This avoids using the legacy
16-bit rendering path without modifying the rest of Gallery.

## Compatibility and removal

Install from Wave or Magisk while Android is running. The installer requires an
XP3800 with Android 8.1 and a byte-for-byte match to the stock BorqsGallery APK
at `/system/priv-app/BorqsGallery/BorqsGallery.apk`. A different firmware
fingerprint does not by itself make the phone incompatible, but a different
APK or package path is rejected. Gallery version `1.1.30682` alone is not
proof of a match. Wave's firmware note marks builds not tested on hardware;
`3A.0.1-02-8.1.0-11.20.00` (build 22) is the only build tested so far.

If Gallery is already modified, disable the existing mod and reboot before
retrying. An active Gallery Improved install can be upgraded directly if
Magisk exposes the stock system mirror. Reboot after installing. To restore
original Gallery, remove Gallery Improved in Wave or Magisk and reboot.
Remove the mod before switching firmware. No media or app data is migrated
or cleared.

## Build

From the package repository root:

```sh
mods/gallery/tools/setup.sh
mods/gallery/tools/test.sh
mods/gallery/tools/build.sh
mods/gallery/tools/package.sh
```

The ZIP is in `mods/gallery/out/`. The input in `mods/firmware/gallery/` is
`/system/priv-app/BorqsGallery/BorqsGallery.apk` pulled from the enrolled XP3800
running that firmware, with the on-phone SHA-256 checked against the pulled
copy. The build changes only dex; the stock certificate, signed manifest and
resources remain in the output APK. See [the investigation](../docs/gallery-rendering.md)
for the device test procedure.
