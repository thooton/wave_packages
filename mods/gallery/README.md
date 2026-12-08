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

Use Wave on firmware `3A.0.1-02-8.1.0-11.20.00` (build 22), with Magisk and
Android 8.1. Both Wave and the module installer check the exact firmware
fingerprint. Reboot after installing. To restore the original Gallery, remove
Gallery Improved in Wave or Magisk and reboot again. No media or app data is
migrated or cleared.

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
