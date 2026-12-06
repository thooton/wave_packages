# Large outgoing iMessage attachments

The XP3800 composer uses the stock MMS slideshow model to hold outgoing media, even when the
recipient uses iMessage. The slideshow's carrier check rejected large videos and songs and made
photo selection take the stock MMS downscale path. The send-time size check had the same problem.

The composer now checks its live iMessage route during media selection. The async video picker
captures that choice for its specific draft. Only that attachment operation substitutes the phone's
30 MiB iMessage budget for the MMS size check; carrier size and resizing rules stay in place for
MMS. The transport validates the actual combined stored part lengths and streams each part over
TLS. The bridge's separate 100 MiB limit is per upload, not a promise of Apple delivery. The bridge
can still refuse a particular file, and stock type and capture restrictions remain in effect.

An iMessage-only slideshow saves its send intent in `m_cls`, an existing local provider column.
Draft reload, retry and the final carrier-PDU boundary all honor it. If sending fails or iMessage
becomes unavailable, the composer keeps the attachment or the transaction shows a failed send. An
ACKed send whose result is late is not replaced by a carrier send. The stock pending MMS size
budget excludes iMessage-only rows so a large iMessage does not block ordinary MMS.

## Verification

`tools/test.sh` exercises production attachment selection and marker code against a stock-model
stand-in with a 300 KiB MMS budget, including async video, an exact-limit attachment, a combined
attachment above 30 MiB, and a reopened draft. With `ffmpeg` installed it generates a JPEG, MP4 and
MP3 over 300 KiB; the production `MediaClient` streams all three to a local TLS protocol fixture,
which verifies the bytes and simulates a server refusal. The test also checks the stock smali hook
locations. A full module build resolves the spliced APK hooks and checks the stock signer. Neither
the real handset/carrier nor Apple delivery is covered by those tests.
