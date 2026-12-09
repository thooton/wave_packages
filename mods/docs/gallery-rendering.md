# XP3800 Gallery rendering investigation

The reported failure occurs when Gallery opens or scrolls, including when an
app opens Gallery's **Select item** screen. The screenshot shows colored lines
across the Gallery content while the title and status bars still render. That
makes the shared Gallery content renderer a better starting point than the
LCD or the calling app. It does not distinguish a corrupt surface from
corrupt textures or establish an EGL driver bug.

## Capture the stock baseline

Use a reserved XP3800 and record the firmware fingerprint and the unmodified
Gallery APK's hash. The stock Gallery is `com.android.gallery3d`. On the lab handset (11.20.00,
build 22) it is `/system/priv-app/BorqsGallery/BorqsGallery.apk`; the pinned
copy is in `mods/firmware/gallery/`. For any other firmware, check the path
on the handset and pull only the APK, not app data or a system dump.

```sh
adb -s "$ADDR" shell getprop ro.build.fingerprint
adb -s "$ADDR" shell pm path com.android.gallery3d
# Use the system APK path returned above (without the package: prefix).
adb -s "$ADDR" pull "$STOCK_APK_PATH" /tmp/gallery-stock.apk
sha256sum /tmp/gallery-stock.apk
```

The stock launcher and `GET_CONTENT` handler both use `GLRootView`, a
`GLSurfaceView` whose EGL chooser and `SurfaceHolder` request the 16-bit
RGB565 path. On the lab handset the stock chooser logged `R5 G6 B5 A0 D0 S8`.
When checking an affected phone, capture the chosen bits from
`adb logcat -d -s GalleryEGLConfigChooser GLRootView`. Check whether
corruption affects the empty background as well as thumbnails. A full-surface failure points toward EGL or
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
2. From a test caller, launch `ACTION_GET_CONTENT` with type `*/*` and
   component `com.android.gallery3d/.app.Gallery` for **Select item**. The
   `image/*` filter shows **Select photo**. Repeat the open/scroll checks,
   then select a known photo. Confirm the caller can read and decode the
   returned URI with its normal MediaStore permissions. Reopen and cancel
   to check that no item is returned.
3. Repeat on the same device and data with the candidate systemless overlay.
   Verify the expected Gallery APK is mounted before drawing any conclusions.
   Include the number of stock and patched runs; if stock never reproduced,
   report successful smoke checks separately from proof of the fix. An
   emulator does not exercise the XP3800 graphics driver.
4. Remove the test overlay and synthetic media and release the device lock.

## Gallery Improved 1.0.0 handset result

On 11.20.00 build 22, the mounted overlay logged `R8 G8 B8 A8 D0 S8`
(compared with `R5 G6 B5 A0 D0 S8` on stock). D-pad browsing, scrolling
in both directions, opening and returning from a photo, and selecting or
canceling in **Select item** worked with 48 synthetic JPEGs and PNGs. The
caller decoded the selected fixture from the returned URI. Six **Select
item** cold opens and scroll runs on stock and six on the overlay showed no
colored lines in the captured frames. The intermittent stock failure was
not reproduced, so this verifies the workaround and normal behavior, not
that the workaround eliminates the reported failure. Removing the overlay
and rebooting restored the original APK hash.

## Gallery Improved 1.0.1 compatibility check

The 1.0.0 Magisk message `requires the supported XP3800 firmware` meant the
fingerprint differed from the lab build's. The installer had not inspected
the stock APK. Wave only uses its firmware list for a “Not tested on this
firmware” note. Version 1.0.1 instead verifies the XP3800 device, Android
8.1, stock package path, and SHA-256 of the original BorqsGallery APK
before accepting the overlay. The pinned APK is Gallery `1.1.30682` (30682).

A different carrier or firmware can pass these checks if it has the same
stock APK at the same path. The stock code and packaged overlay are then
identical to the tested baseline; this does not prove equivalent graphics
drivers or rendering behavior. Gallery from XP3800 firmware 11.17.00 is
not among the pinned inputs; other mods' compatibility with that build is
not evidence that Gallery matches. The affected phone's firmware, stock
APK hash and rendering behavior on 1.0.1 have not been verified. The
fingerprint, package path and stock checksum above are enough to determine
whether its build qualifies, without collecting other phone data.

On the lab XP3800 (11.20.00 build 22, Magisk 24.0), the same Magisk command
Wave uses accepted both a fresh install and an upgrade from a mounted
1.0.0. After reboot the mounted APK matched the new ZIP and Gallery and
**Select item** logged `R8 G8 B8 A8 D0 S8`. With 32 synthetic JPEGs and
PNGs, Gallery drew and scrolled the album and opened a full-screen photo;
a caller with normal media access decoded the picked 240×240 fixture, and
cancel returned no data. This was a smoke test, not a reproduction of the
intermittent failure. Host tests cover an unlisted fingerprint with the
matching APK, and rejection for the wrong device, SDK, APK path or digest.
