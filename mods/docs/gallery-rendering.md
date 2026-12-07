# XP3800 Gallery rendering investigation

The reported failure occurs when Gallery opens or scrolls, including when an
app opens Gallery's **Select item** screen. The screenshot shows colored lines
across the Gallery content while the title and status bars still render. That
makes the shared Gallery content renderer a better starting point than the
LCD or the calling app. It does not distinguish a corrupt surface from
corrupt textures or establish an EGL driver bug.

## Capture the stock baseline

Use a reserved XP3800 and record the firmware fingerprint and the unmodified
Gallery APK's hash. The stock Messages code references `com.android.gallery3d`;
confirm the actual path on the handset. Gallery is not in the pinned build
inputs of the existing mods. Pull only the APK, not app data or a system dump.

```sh
adb -s "$ADDR" shell getprop ro.build.fingerprint
adb -s "$ADDR" shell pm path com.android.gallery3d
# Use the system APK path returned above (without the package: prefix).
adb -s "$ADDR" pull "$STOCK_APK_PATH" /tmp/gallery-stock.apk
sha256sum /tmp/gallery-stock.apk
```

Decode that APK and trace both the launcher activity and the `GET_CONTENT`
handler for `image/*` to their content views. In upstream Android 8.1 Gallery2,
`GLRootView` uses a `GLSurfaceView` with separately selected EGL color bits and
`SurfaceHolder` format. If Sonim uses that renderer, check both settings
against the live surface. Also check whether corruption affects the empty
background as well as thumbnails. A full-surface failure points toward EGL or
buffer initialization; corruption confined to thumbnails points toward texture
upload, stride, or decode. Test one change at a time and do not change the
system graphics settings.

## Before/after handset check

1. Use a disposable album of synthetic, visually distinct JPEGs and PNGs,
   with enough images to fill multiple rows beyond one screen. Cold-open
   Gallery, enter the album, page through it with the D-pad, open a photo,
   go back, and scroll in both directions. Repeat after closing and reopening
   the app. Record whether the colored lines appear, including during the
   transition into an album or only after a scroll settles.
2. From a test caller, launch `ACTION_GET_CONTENT` with type `image/*` and
   package `com.android.gallery3d`. Repeat the open/scroll checks in **Select
   item**, then select a known photo. Confirm the caller can read and decode
   the returned URI. Reopen and cancel to check that no result is returned.
3. Repeat on the same device and data with the candidate systemless overlay.
   Verify the expected Gallery APK is mounted before drawing any conclusions.
   Include the number of stock and patched runs; if stock never reproduced,
   report successful smoke checks separately from proof of the fix. An
   emulator does not exercise the XP3800 graphics driver.
4. Remove the test overlay and synthetic media and release the device lock.
