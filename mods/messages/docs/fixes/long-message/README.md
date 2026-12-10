# Exceptionally long messages

## Problem

A received iMessage with a very long, multiline, link-heavy body (a pasted
summary with bullet lists of sources) broke the conversation on the XP3800:
the bubble lost its blue fill, leaving light text on the grey list
background, and scrolling and opening the conversation lagged.

A conversation row is one ListView child, so the whole body was laid out,
linkified and drawn as one bubble. A synthetic 10,861-character body made a
204x7451 px bubble. The GPU's texture limit on this phone is 4096x4096, so
HWUI logged `Shape too large to be rendered into a texture (204x7451,
max=4096x4096)` on every frame and drew no rounded bubble background. The row's
first bind and measure took one ~950 ms frame, and each rebind linkified
the whole body again.

## Change

`WaveLongText` (plain Java) estimates a body's height in display rows. Each line
break starts a row, and a line wraps at 26 characters in a bubble or 32 in the
reader at the stock 14 sp size. Wide CJK characters count twice, and the
widths scale with the Messages zoom setting. A body over 60 bubble rows (about
1,500 characters of prose, or 60 short lines) is long. Shorter messages are
unchanged.

* The conversation's row `TextView` (`WaveComposePerf.RowTextView`) displays
  a long body as a 12-row preview. The cut prefers a line break and otherwise
  falls at a space. The preview ends with `…` and a bold `Read full message`.
  The conversation lays out and draws only the preview, without linkifying
  or paginating the body on each bind. The row keeps the
  whole text: `WaveMessageUi` parses edits, inline-reply quotes and file lines
  from the full body.
* Pressing OK on the message opens `WaveLongMessage`'s full-screen reader.
  It shows the full text in pages of about 40 rows. Page boundaries prefer
  whitespace and never cut a UTF-16 surrogate pair. A token that cannot fit
  on a page can continue on the next one, but URL fragments do not become
  clickable. D-pad up and down scroll, continuing to the next or previous
  page at either end. Left and right turn pages, and the title bar shows
  `2 of 9`. OK lists the links on the current page, including the same web,
  e-mail, phone and street-address links as the conversation, and opens the
  chosen one. Back returns to the conversation. A failed outgoing message
  keeps the stock resend action, and the reader takes priority over the
  tapback list for a long message.
* Copy message text, Forward and the select-text activity still use the whole
  body. Search highlighting applies only to the preview.

## Verification

`tools/testing/long_message_test.py` runs `WaveLongText` on synthetic
bodies. Ordinary short messages, 1,200-character texts, 30 lines and one
link list stay unchanged. Long prose, many short lines, CJK and a 12-section
link-heavy reply are detected. The test bounds the preview and checks that
pages are contiguous, cover the whole text, keep ordinary web links and surrogate pairs
whole, handle an overlong URL, and account for zoom. It also checks the smali and Java hooks.

On the lab XP3800, the same synthetic 10,861-character body rendered as a
normal blue preview bubble with the fix. In one cold-process open plus the
same 12 up/down keypresses per build, Android `gfxinfo` frame-time p99 fell
from 850 ms to 300 ms (42 vs. 38 rendered frames), with 49 skipped frames
logged before and none afterward. The oversized-texture warning disappeared.
This is a small sample, not a cold-start benchmark; the patched sample was
the first measured run after a reboot. D-pad navigation through all 11 pages
reconstructed the body byte-for-byte, and the reader offered the current
page's links.
