# Exceptionally long messages

## Problem

A received message with a very long, multiline, link-heavy body (a pasted
summary with bullet lists of sources) broke the conversation on the XP3800:
the bubble lost its blue fill, leaving light text on the grey list
background, and opening the conversation, moving through it and receiving in it
lagged.

A conversation row is one ListView child, so the whole body is laid out,
linkified and drawn as one bubble. The synthetic test body (10,861 characters,
76 link-like strings) originally made a 204×7,451 px bubble.

* **Missing bubble.** The stock bubble is a `<shape>` with three rounded
  corners, which HWUI draws as a path rasterized into a GPU texture. The
  texture limit on this phone is 4096x4096, so HWUI logged `Shape too large to
  be rendered into a texture (204x7451, max=4096x4096)` on every frame and drew
  no bubble.
* **Lag** (ART sampling trace of opening the conversation): the row's bind
  linkified the whole body on the main thread, twice; 85% of that was
  `Linkify.gatherTelLinks` (libphonenumber trying every digit run of the
  rule numbers and URLs), ~0.8 s per pass. Measuring a `wrap_content` TextView
  measured every paragraph's width (~0.1 s per measure), building the
  `DynamicLayout` took ~0.1 s, and each draw recorded every one of the
  ~600 lines (~0.1 s per draw, repeated whenever the row was selected, rebound
  or invalidated).

1.9.19 replaced the body in the conversation with a preview and a separate
paged reader. That was rejected: a long message must be shown whole, inline
and behave like any other message. 1.9.20 removes the preview and reader and
fixes the causes instead.

## Change

The text in the bubble is the whole body, never cut, paged or moved elsewhere.
Long body text (at least 2,000 characters) takes the links and measuring
paths below. Drawing uses the actual height so it also handles shorter text
with many line breaks or a large font.

* **Bubble** (`WaveTallBubble`): the rows' `message_block` is created by the
  row inflater (`WaveComposePerf.rowInflater`) as `WaveTallBubble.Block`, a
  plain vertical `LinearLayout`. While it is taller than 2,048 px its
  background (the stock drawable, with the stock tint and state) is drawn by
  `Sliced` as 1,024 px horizontal slices of the same drawable: the top slice
  shows the top corners, the bottom slice the bottom corners and the middle
  slices only the straight sides, each clipped and well under the texture
  limit. It looks the same as the stock bubble.
* **Links** (`WaveLongBody.findLinks`): the body is shown at once and the
  same links stock autoLink would add (web, e-mail, phone, plus our street
  addresses) are found on a background thread and cached for the eight most
  recently used bodies. The row uses `StaticLayout` for the full body and
  applies the links once they are ready, only if it still shows that body.
  Identical rebinds keep the existing text, links, and layout.
* **Measure** (`WaveLongBody.exactWidth`): when the longest paragraph alone
  already reaches the bubble's maximum width, the body is measured with that
  width exactly, which is what TextView would compute, without measuring
  every paragraph.
* **Draw** (`WaveLongBody.Window`): a body taller than 2,048 px records only
  the lines from one screen above to one screen below what is visible. A
  pre-draw check records again before scrolling would show anything outside,
  so the text always looks whole.

## Lab verification

On the physical Android 8.1 XP3800, compare the released 1.9.18 and the
packaged 1.9.20 with the original synthetic 10,861-character body and six
ordinary messages. Cold-stop Messages, open the chat, wait three seconds,
then press Up six times and Down six times. Use `am start -W`, `dumpsys gfxinfo`
and the OpenGLRenderer and Choreographer logs. The baseline exceeded the
4,096 px texture limit again (204×8,283 px with this lab configuration).

The 1.9.20 conversation exposes all 10,861 characters in the ordinary
message body, matching the fixture, and the stock OK action offers its
links. Forward opens the usual composer with the same 1,530-character SMS
compose limit observed in 1.9.18; this is not a limit on the inline bubble.
An additional run delivered six synthetic SMS into the open chat while
moving the d-pad: all six appeared and the refresh log showed separate
refreshes for the spaced deliveries, not a storm of observer callbacks.
This was synthetic PDU delivery, not a carrier send/receive test.

## Host regression

`tools/testing/long_message_test.py` checks that no preview/reader hooks
remain. It runs the shipped helpers against Android stubs to check the
stock-width measurement, texture-safe tiling without seams, viewport
redraw when the recorded area is left, and preserving the full body and
its link targets when styling is applied.
