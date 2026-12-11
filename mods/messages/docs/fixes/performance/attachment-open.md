# Opening an MMS photo from a conversation

## Symptom

Pressing OK on an MMS photo in a conversation paused before the viewer opened, and the viewer
then stayed blank for a while before the photo appeared. Going right to the next photo of a
multi-photo message paid the decode again.

## How it was measured

On the shared XP3800 (240x320 screen), with synthetic fixtures sent through the fake MMSC:
`java tools/testing/attachments/AttachmentFixtures.java <dir>` writes three 1600x1200 JPEGs with
colored corner blocks (`rot90.jpg`, stored sideways with EXIF orientation 6, ~400 KB; `land.jpg`
and `port.jpg`, ~200 KB), and `PHONE_MMSC=1 tools/testing/mms_inject.sh` delivers F1 (one photo,
`rot90.jpg`) and F2 (two slides, `land.jpg` then `port.jpg`) as received MMS (docs/testing.md).

`tools/testing/attachment_open_bench.py --thread T` presses OK on the conversation's bottom row
like a user and reads opt-in markers (`log.tag.WaveAttach=DEBUG`, read when the process starts;
counts and times only) with `logcat -v epoch`: click (the hook), ActivityManager START and
`Displayed`, viewer created, parts listed, photo decoded, drawn and **frame** (posted after the
first `onDraw` of the photo, i.e. after that frame's sync). Arms alternate ABBA in one boot via
the development switch `debug.wave.attach.stock` (`1` = stock open path and stock decode), so
both arms run the same build, data and uptime. `warm` keeps the process and conversation open
between runs (the row is reselected after each BACK and checked against a screenshot); `first`
force-stops Messages and reopens the conversation before every run (first viewer open of a
process); `--nav` also times DPAD_RIGHT to the next photo's frame.

## Findings (stock)

| Where | What happened |
|---|---|
| `MessageUtils.viewMmsMessageAttachment` | Before starting the viewer, it rebuilt the message as a `PduBody` from the row's `SlideshowModel` and **rewrote all its parts** in the provider (`PduPersister.updateParts`: delete and re-insert every part, copying each photo's bytes, with a regenerated SMIL) on `AsyncDialog`'s background task, which shows a "building slideshow" progress dialog after 500 ms. That step exists for slideshow drafts being edited; a conversation row is never a draft (the compose list excludes `msg_box=3`), and the Wave viewer reads the parts table directly, so nothing used the rewritten copy. |
| `WaveAttachmentViewer.showImage` | Decoded with a 960 px floor: a 1600x1200 photo was decoded at full size (1.9 MP) on a 240x320 screen, then, when EXIF said rotate, copied once more into a rotated bitmap. |
| `WaveAttachmentViewer.loadParts` / thumbnail strip | Measured every part's byte size (one provider open each) before listing the parts, and started every thumbnail decode (each reads and decodes the whole JPEG) at the same time as the main photo's decode, competing with it for the phone's 4 cores. |

## Changes (hook `PERF(attachment open)` in `MessageUtils.smali`; `ui/WaveAttachOpen.java`, `ui/WaveAttachmentViewer.java`)

* Rows of `ComposeMessageActivity` start `AttachmentViewActivity` directly
  (`MessageUtils.launchSlideshowActivity`, same intent, flags and request code). Every other
  caller (slide editor, mailbox list), non-`content://mms` URIs, the vCard/vCalendar shortcut
  (`viewSimpleSlideshow`) and any exception keep the stock path.
* The photo is decoded only as large as the screen needs at full zoom (longest screen edge x
  the viewer's 2.2x zoom, at most the old 960 px: 704 px on the XP3800). The sample size still
  rounds so the decoded photo is never smaller than that, so neither the fitted nor the zoomed
  photo is upscaled.
* EXIF orientation is applied in the draw matrix instead of copying the bitmap (same five
  orientations as before; 5 and 7 stay ignored as before). Fit, zoom and pan use the upright
  size.
* Part sizes and strip thumbnails load after the first photo is on screen (or failed); a
  non-photo first part starts them at once.

`debug.wave.attach.stock` (`1`, `open`, `decode`) switches back to stock for A/B in one boot; it
resets on reboot. No schema, layout, resource or manifest changes.

## Results

Same phone and data, one boot of the development build (1.9.24 code on 1.9.23), speed-compiled,
screen on, arms alternating ABBA through `debug.wave.attach.stock`; ms from the click, lower is
better, median (IQR, range):

| metric | stock (`=1`) | 1.9.24 | n |
|---|---|---|---|
| `attach_open_frame_warm_ms`, F1 (one 1600x1200 photo, EXIF 6, + text) | 1000 (931-1024, 880-1139) | **230** (226-255, 216-258) | 8 / 7 |
| `attach_open_displayed_warm_ms`, F1 (START -> `Displayed`, from the click) | 561 (542-642) | 163 (154-173) | 8 / 7 |
| click -> viewer START, F1 | 429 (402-493) | 2 (2-3) | 7 / 7 |
| `attach_open_frame_warm_ms`, F2 (two slides, first 1600x1200 landscape) | 352 (334-372) | 254 (233-280) | 4 / 3 |
| `attach_nav_frame_ms`, F2 (DPAD_RIGHT -> next photo's frame) | 110 (104-120) | 105 (93-117) | 4 / 3, within noise |

Attribution on F1 (`=open`: stock open path only, `=decode`: stock decode only): frame 660 ms
(n=3) and 554 ms (n=4), so the parts rewrite costs ~0.4 s and the full-size decode, rotated copy
and concurrent thumbnail decodes ~0.3 s. F2's stock open path was already quick (click ->
START 12 ms, so its rewrite was skipped or cheap); its gain is the decode.

Correctness, screenshots of both arms (`fast` and `stock`) on F1 and F2: the sideways-stored
photo shows its corner blocks upright (red, green, blue, yellow clockwise from the top left) in
the fitted, full-screen, zoomed and panned views, F2's DPAD_RIGHT/LEFT go to the other photo and
back, BACK returns to the conversation; the screens differ from stock by resampling only (mean
pixel difference 0.4-4.2 of 255, fewer than 0.9% of pixels by more than 48). No FATAL or ANR in
logcat over the session; the released 1.9.23 reinstalled afterwards opened the same photo with no
FATAL or ANR. Host checks: `tools/testing/attachment_open_test.py` (the hook's routing: rows go
direct; editors, mailbox list, vCard/vCalendar, non-MMS URIs, launch failures and the switch go
stock) and the mod's other host tests.

Not measured enough to report: the first viewer open of a fresh process (one run, 333 ms in this
build). The switch and markers ship, so it can be measured on the released build without a
development install.
