# Composer typing: the counter's per-keystroke SMS format check (1.9.26)

## Symptom
Typing in a conversation's message box felt sluggish on the XP3800, more so in long threads and
long drafts: each key took a visible moment to appear.

## How it was measured
On the phone, `tools/testing/composer_typing.py` (one conversation open, cursor in the box):
KeyInject types `hello world how are you ` (24 keys, one every 150 ms, each injected with
WAIT_FOR_FINISH), then the script reads `dumpsys gfxinfo com.android.mms framestats` and the
app's thread CPU from `/proc`, and deletes what it typed (untimed), so every run starts from the
same draft. Per key:

* `composer_handle_ms`: key-down injection until the app finished handling it (IME, edit, TextWatchers).
* `composer_frame_ms` (and `_frame90_ms`, p90): key-down injection until the first frame drawn after it.
* `composer_main_cpu_ms`: the app's main thread CPU per key (10 ms ticks summed over the run).

Fixtures (`tools/testing/composer_ab.sh fixtures`, synthetic text, +1555 numbers): a long thread
(300 SMS with an 800-character SMS draft) and a short one (5 SMS, no draft). In the A/B below the
long thread held 900 SMS and the short one 15 (earlier seeds had not been cleaned up; fixed in
`composer_setup.sh clean`), the same for both builds. `composer_ab.sh
install` installs each build as the Magisk module, reboots, and waits until it is speed-compiled
**and** the phone's uptime has reached the same `SETTLE` (300 s), so both builds are measured
after identical compile and post-boot settling; then `composer_ab.sh timing` runs 7 runs (after
one warm-up run) per thread, screen on, nothing else running. `tools/testing/composer_trace.sh`
takes an ART method trace of a typing burst (`trace_top.py`).

## Findings
Every key runs the body TextWatcher (`ComposeMessageActivity$14.onTextChanged`):
`WorkingMessage.setText`, `updateSendButtonState`, `updateCounter`, `ensureCorrectButtonHeight`.
Two of them ask the phone process about the radio, by binder, on the main thread, every key:

| Where | What it asks the phone process |
|---|---|
| `updateSendButtonState` -> `isPreparedForSending` | SIM/IMS gate: `getActivatedIccCardCount` (per slot), `isCdmaNVMode`, `isImsRegistered` |
| `updateCounter` -> `SmsMessage.calculateLength` | `useCdmaFormatForMoSms`: default SMS subscription, IMS SMS support/format, voice phone type, only to pick the GSM or the CDMA length calculator |

The length math itself is pure Java and cheap even for long drafts.

## Fix (`apps/BMms/java/com/android/mms/ui/WaveComposeTyping.java`, smali hooks `PERF(composer typing)`)
Only the counter changes, and only while the body TextWatcher's stock updates run (main thread):
both framework calculators (`gsm.SmsMessage.calculateLength` and `cdma.SmsMessage.calculateLength`,
the two that stock `SmsMessage.calculateLength` chooses between) run, and their result is used
only when they agree, so it is exactly what stock returns under either format. When they differ
(some non-ASCII text), on any error, on any other thread and for every other caller, stock is
called with the live format. Nothing is cached, so the counter, the segment count and the
SMS-to-MMS length decision (`setLengthRequiresMms`) never follow a stale format. The shortcut
turns on only after it matched stock on probe texts in this process (GSM, extension table,
Latin-1, Turkish, UCS-2, emoji, CJK, 160/161, 306/307, 70/71 boundaries); a mismatch or an
error turns it off for good.

Not changed: the send button and the SIM/IMS gate (`isPreparedForSending`, stock and live on every
key), send, draft save/load, recipients, attachments, the draft-loaded callback on conversation
open, `ensureCorrectButtonHeight`.

### Abandoned candidate: SIM/IMS gate cache for the send button
A first version also reused the send button's SIM/IMS gate reading while typing (up to 5 s old,
re-read in the background after 0.5 s). Measured together with the counter change (one A/B, 7
runs per build, released 1.9.23 vs the candidate; the candidate build settled ~12 min after boot
and the baseline ~2 min, so the settling was not matched) it gave `composer_handle_ms` long
29.5 -> 15.4, short 23.8 -> 9.5; `composer_frame_ms` long 47.2 -> 30.9, short 33.2 -> 27.4.
It was not shipped: the button's enabled state could briefly disagree with the live SIM/IMS state
(offering or blocking sending incorrectly), and SIM/IMS transitions could not be tested.

## Correctness checks
* `tools/testing/composer_typing_test.py` (host, in `tools/test.sh`): stock outside typing, on other
  threads and before the probe check; the calculators' common answer only when they agree, stock
  with the live format otherwise, also right after a format change; errors and a stock mismatch
  fall back to stock and turn the shortcut off.
* `tools/testing/composer_lengths.py` (phone, both builds): drafts just below the GSM 7-bit,
  extension-table, Latin-1, Turkish, UCS-2, emoji, CJK and multipart boundaries, one key typed at a
  time; the visible counter, the SMS/MMS send button and the composer length after each key must
  be identical to stock.
* `tools/testing/composer_ab.sh timing`: counter, composer length and send button after typing;
  draft persistence (provider digest after leaving, the reopened composer, restored digest);
  logcat free of FATAL/ANR.

## Results
Matched A/B on the XP3800, one lock session: this change (1.9.25 dev build, identical app code
to 1.9.26) first, then released 1.9.24 (stock counter); each installed, rebooted, speed-compiled
and measured from the same uptime (305 and 317 s; 312 and 317 s at the first key). 7 runs per
build and thread, ms per key, lower is better, median (min-max):

| metric | thread | 1.9.24 | this change | change |
|---|---|---|---|---|
| `composer_handle_ms` | long | 29.5 (28.6-30.5) | 20.9 (19.7-22.1) | -29% |
| `composer_handle_ms` | short | 23.5 (22.8-24.7) | 15.7 (15.2-16.4) | -33% |
| `composer_frame_ms` | long | 47.3 (46.6-48.5) | 33.9 (33.1-37.3) | -28% |
| `composer_frame_ms` | short | 33.7 (31.8-38.3) | 30.6 (30.1-32.0) | -9% |
| `composer_frame90_ms` | long | 50.4 | 44.2 | -12% |
| `composer_frame90_ms` | short | 47.6 | 33.9 | -29% |
| `composer_main_cpu_ms` | long | 19.2 (18.3-20.4) | 17.1 (16.2-17.9) | -11% |
| `composer_main_cpu_ms` | short | 12.9 (12.9-13.3) | 11.2 (11.2-11.7) | -13% |

The handle ranges do not overlap on either thread, nor do the long thread's frame ranges; the
short thread's frame ranges overlap (its -9% is at the edge of the noise, its p90 is not).

Correctness on the phone, both builds:
* `composer_lengths.py`: 12 boundary drafts (GSM 160/161, 306/307, 1071/1072; euro and bracket
  extension characters at 160; Latin-1 at 160; Cyrillic UCS-2 at 70/71 and 134/135; emoji at
  70/71; Turkish; CJK at 70/71; mixed long), 48 states after each typed key: identical
  counter, segment count, send button and composer length on both builds (same digest).
  The change logged `composer length shortcut on (36 probes)`.
* After typing on the 800-character draft: counter `115 / 6`, composer 803, send enabled on both;
  leaving and reopening shows the typed draft (803) on both. Logcat: no FATAL/ANR in the app
  (the only FATALs were the old draft read helper as shell, fixed in `ComposerDraft`).
* Not verified: a real send. The test phone has no cell service and no approved recipient; a
  radio-off send attempt from the composer could not be driven by keys/taps on this keypad UI.
  Sending is stock code; what this change can influence before it (the counter's segment count,
  hence `setLengthRequiresMms` and the SMS/MMS state) was identical at every boundary above.
