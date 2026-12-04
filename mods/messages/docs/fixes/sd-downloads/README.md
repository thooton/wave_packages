# Save Messages exports on the SD card

The conversation menu and the stock attachment, full-screen playback, and
inline contact viewers all use `WaveIMessageSave`. A small platform Fragment
receives the Android 8.1 whole-card grant result, without adding an Activity
or replacing stock `onActivityResult` handlers. The mod compiles the shared
`Card` and `CardGrant` sources directly. Writes go through DocumentsContract,
not plain writes into shared storage; the provider's actual filename is used
for scanning. Local parts are streamed directly; original iMessage files use
MediaClient's resumable, private cache staging, removed after each attempt.

Stock language template mirrors, when active and a card is already granted,
use SD card/Templates. The app's working template XML remains private, and
old shared phone copies can be imported but won't be updated.

## XP3800 smoke test (reserved device)

1. With no card, try Save attachment and Download file. Nothing should
   appear in the phone's Download or Pictures folders.
2. Insert a card with no Download folder, refuse the first prompt, then
   retry and allow access. The original action should continue and create
   Download on the card. The next save should not prompt again.
3. Save carrier MMS from the conversation, Save / Save all from the viewer,
   an inline contact card, and an item from the full-screen player. Save an
   original iMessage photo and a non-preview file (for example a sample PDF).
   Compare the bytes, and check that repeated filenames are numbered.
4. Replace the card and verify the grant does not carry over. Remove the
   card during a transfer and check for a failure, not internal fallback.
