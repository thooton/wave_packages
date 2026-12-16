# Receive latency (MMS especially): measurements and fixes

## Symptom
Messages, MMS in particular, took long to show up / ring. The delay grew the more unread MMS there
were.

## How it was measured
Everything on the phone, with the fake MMSC (no SIM, `tools/testing/testnet.sh on`):

* `tools/testing/mms_latency.sh [n] [warm|cold]`: injects n MMS (WAP push -> download from the
  fake MMSC -> store -> notification) and prints, per message, the ms from the push to: push handled,
  message stored, notification posted. `cold` kills the app first.
* `tools/testing/mms_trace.sh <out.trace> [method]`: ART method trace of one MMS receive and the
  top methods under `method` (`tools/testing/trace_top.py`, also `--children` for a call-order
  breakdown). Needs a debuggable system for the session:
  `adb shell su -c "'resetprop ro.debuggable 1; setprop sys.boot_completed 0; stop; start'"`.

The fake MMSC is local (adb reverse), so radio/network time is ~0 here. On the real network the
download and the M-NotifyResp round trip are 0.3-2 s each and the MMS PDN bring-up 1-3 s; that
part of the fixes (2, 4) can't be measured on the test phone.

## Findings

| Where | What happened | Cost |
|---|---|---|
| `MessagingNotification.addMmsNotificationInfos` | On **every** new message (SMS too) it re-loaded **every unseen MMS**: an `addr` query for the sender, `PduPersister.load`, a SMIL parse + `SlideshowModel`, and a 360 dp bitmap decode for each picture, although the notification shows a few lines and one picture. | ~70 ms per unread MMS per update; 4.4 s of a 6 s traced receive with 15 unread MMS |
| `NotificationTransaction.run` | Stored the message, then sent M-NotifyResp.ind (HTTP round trip over the MMS APN), trimmed old messages, and only then let `TransactionService.update` notify. | one carrier HTTP round trip before every MMS notification |
| `PushReceiver` | `ReceivePushTask.execute()` = AsyncTask's app-wide serial executor; a push waited behind any other AsyncTask in the process (contact/conversation loading). | variable |
| `TransactionService` | Releases the MMS network request as soon as its queue is empty; the next MMS a second later pays a new PDN activation. AOSP's MmsService keeps it 5 s. | 1-3 s per MMS in a burst (real network) |
| `DownloadManager.markState` | Loads and parses the whole M-Notification.ind PDU to read its expiry before each download. | ~30 ms |
| ART | The patched APKs don't match the firmware's AOT code, so after install the app runs interpreted/JIT until an idle-maintenance dexopt. | app cold start 1.3 s vs 0.85 s compiled |

Not changed: the SMS receive path (inject -> notification ~0.5 s, mostly the notification itself,
which got cheaper with the first fix), `MessageUtils.updateThreadAttachTypeByThreadId` (runs after
the notification), cold process start (~0.4 s before the push is handled). SMS receive latency was
measured later and a provider-plumbing change tried and dropped: [sms-receive.md](sms-receive.md).
Running the incoming-SMS job at default thread priority was also tried; its A/B is incomplete and
it was not shipped: [sms-receive-priority.md](sms-receive-priority.md).

## Fixes (`apps/BMms/java/com/android/mms/transaction/WavePerf.java`, smali hooks marked `PERF(...)`)

1. **Notification content cache** (`MessagingNotification.smali`, `addMmsNotificationInfos`):
   sender (`mmsFrom`, replaces `AddressUtils.getFrom`), text and attachment type are cached per
   message (key `_id/date`, 100 entries). Rows are newest first: row 0 is always loaded in full
   (its picture may be shown); later rows use the cache, are loaded once if not cached, and rows
   past the newest 8 are not loaded at all unless the pop-up alert preference is on (it lists every
   message). Pictures are decoded for row 0 only.
2. **Early MMS notification** (`NotificationTransaction.smali`): `WavePerf.notifyEarly(uri)` right
   after the message is stored; `TransactionService.update` calls `updateAfterTransaction`, which
   skips its own notification once for a thread that was notified early (no second sound). Entries
   expire after 5 min.
3. **Push executor** (`PushReceiver.smali`): `ReceivePushTask.executeOnExecutor(WavePerf.PUSH_EXECUTOR)`,
   a dedicated single thread (still serial among pushes, which stock duplicate detection expects).
4. **MMS network linger** (`TransactionService.smali`, `releaseNetworkRequest`): when the MMS
   network is connected, `lingerMmsNetwork` files its own request for it before stock releases its
   own, and drops it 5 s later (like AOSP `MmsNetworkManager.NETWORK_RELEASE_TIMEOUT_MILLIS`). A
   following MMS finds the network up. Never when the test network is on; never more than one.
5. **Expiry query** (`DownloadManager.smali`, `markState`): `WavePerf.expiry` reads the `exp`
   column (same semantics: missing row throws like `PduPersister.load`, missing value = -1).
6. **Compiled code** (`module/service.sh`, Magisk late-start): 90 s after boot,
   `cmd package compile -m speed` for `com.android.mms` and `com.android.providers.telephony`
   (no-op once done; a new deploy re-installs the APKs and it runs again).

## Results (fake MMSC, warm process)

| | before | after |
|---|---|---|
| push -> notification, 0 unread MMS | ~1.0 s | ~0.87 s |
| push -> notification, 8-15 unread MMS | 1.4-1.75 s, +~70 ms per unread MMS | ~0.9 s, flat |
| app cold start (ConversationList) | 1.3 s | 0.85 s |

Cold-process receive stays ~2 s (process start + first-use class loading). On the real network,
fixes 2 and 4 additionally remove one MMSC round trip before every notification and the PDN
bring-up for MMS arriving within 5 s of each other.

## Cold inbox launch: first row bind (1.9.21)

Measured with `tools/testing/inbox_launch_bench.py` (launcher intent, `am start -W`; cold =
force-stopped, warm = activity finished with BACK, process alive) and traced with
`tools/testing/inbox_trace.sh` (ART sampling, 500 us; `trace_top.py --callers` for who calls
what). On the XP3800 test phone with its inbox (~250 contacts), the primary inbox cursor arrived
at ~0.35-0.43 s but the first nonempty list layout only at ~0.82-0.9 s: almost all of it was
binding row 0, which paid one-time costs on the main thread:

| What (main thread, before the first draw) | Traced ms (sampling inflates ~2.3x; first layout 647) |
|---|---|
| `ContactList.removeLocalNumber` -> `MessageUtils.isLocalNumber` -> `getLocalNumber`: 5 telephony Binder calls, for every recipient of every row, and again in `onPrepareOptionsMenu` before the first draw | 215 (11 calls) |
| ICU `DateIntervalFormat` set-up for the row's date style (`WaveTimeFormat.warm` only warmed "today") | 255 |
| `android.util.Patterns` / `Telephony.Mms` class init (`Telephony.Mms.isEmailAddress` in the Contact cache) | 119 |
| `WaveMmsReplyText.<clinit>` (three `Pattern.compile`) | 110 |

Fix (`ui/WaveInboxWarm.java`, hooks `PERF(inbox first bind)` in `MmsApp.smali` and
`MessageUtils.smali`): `MmsApp.onCreate` starts two daemon workers right after the app instance
is published. One looks up the own number, runs the e-mail check once and initializes
`WaveMmsReplyText`; the other formats one timestamp of each style (today, this week, this year,
other years) through the stock `WaveTimeFormat` path. `isLocalNumber` reuses the own number for
2 s (`WaveInboxWarm.localNumberForCompare`); a number learned from an MMS invalidates it at once
(`WaveSelf.learn`). Other `getLocalNumber` callers (sending, MMS persistence) are unchanged, and
so is what the inbox shows: the same calls, cached by the same code.

Results, same phone and data, each build freshly booted and speed-compiled, measured at ~9 min
uptime, 12 runs per mode (median, IQR):

| metric (ms, lower is better) | 1.9.20 | 1.9.21 |
|---|---|---|
| `inbox_cold_displayed_ms` (START -> `Displayed`) | 961 (942-983) | 825 (769-874), n=11 |
| `inbox_cold_am_total_ms` (`am start -W` TotalTime) | 920 (907-945) | 788 (734-834) |
| `inbox_cold_rows_ms` (START -> first nonempty layout) | 820 (799-847) | 703 (648-729) |
| `inbox_warm_displayed_ms` | 287 (278-315), n=9 | 273 (263-286), n=10 (within noise) |

The cursor itself now arrives a little later (median 453 vs 350 ms) because the workers share
the 4 cores with the main thread during `MmsApp`/`ConversationList.onCreate`; the bind saves
more than that. `tools/testing/inbox_render_hash.sh` gave the same hash of the visible inbox text
on both builds; opening a conversation from the inbox and going back logged no FATAL or ANR.

Left for later: the inbox root inflation still waits ~45 ms on its background inflation (it
competes with the compose-root prewarm), RenderThread's EGL set-up (~140 ms) overlaps the
first layout, and process start to `MmsApp.onCreate` is ~0.15-0.2 s.

Follow-up (finding, not shipped): startup thread priorities. A scheduler trace shows the 4
cores saturated during a cold launch, more than half by other processes. Running the warm-up
workers at first-paint priority, alone or with the speculative compose-root inflation one step
lower, didn't make the inbox faster in a confirming A/B (cold displayed -2/+1 ms, cursor ~+12 ms);
see
[inbox-startup-priority.md](inbox-startup-priority.md).

## Warm inbox launch

The startup prewarm filled the inbox root and row pools once; the first open consumed them and
nothing refilled them, so later warm opens inflated `conversation_list_screen.xml` and rows on
the UI thread. Replenishing the pools 600 ms after the first frame cut warm displayed 255 -> 215
ms and warm rows 219 -> 172 ms across four interleaved rounds, with cold launch neutral and all
guardrails passing; shipped in 1.11.10. Measurements in
[inbox-startup-priority.md](inbox-startup-priority.md).

## Inbox search

Typing in Menu > Search: one Phone query for all matching contacts and a batched contact thread
lookup in the provider, same rows. A first letter matching 101 contacts went from 16.6 s to
1.0 s before the result list changed; see [search.md](search.md).

## Opening an MMS photo

Rows of a conversation start the viewer without rewriting the message's parts first, and the
viewer decodes photos at the size the screen needs, rotates them while drawing and loads the
thumbnail strip afterwards. A 1600x1200 sideways photo went from 1.0 s to 0.23 s between OK and
its first frame; see [attachment-open.md](attachment-open.md).

## Idle wakeups (finding, not shipped)

At idle (inbox in front with the screen on or off, or in the background) released 1.9.32 used
8-21 ms of CPU and 32-65 thread runs (context switches, a wakeup proxy) per minute on the
XP3800; 62-77 % of it was the iMessage client retrying against the phone's unreachable local
test server, and no other app work repeats. Nothing to change beyond the noise; no
force-stopped control yet. Tools `idle_wakeups.py` / `idle_session.sh`; see
[idle-wakeups.md](idle-wakeups.md).

## Opening a conversation (finding, not shipped)

Cold conversation opens take 0.85-1.25 s to `Displayed` on the XP3800, against 0.25-0.3 s warm.
On the main thread, a ~0.2 s wait for the background compose root is followed by one-time first
uses: the street-address regex, `GsmAlphabet`, libphonenumber metadata and ICU `PluralRules`.
Running those first uses inside the wait sped up the 436-message thread by 46-116 ms but made a
40-message thread 49 ms slower in the last A/B, so it was not shipped. For the method
(`conversation_open_bench.sh`, `conversation_open_ab.sh`, `swap_bmms.sh`,
`conversation_trace.sh`), baselines and every A/B, see
[conversation-open.md](conversation-open.md).

## Composer typing

Typing in the message box: while a key is handled, the counter takes the GSM and CDMA length
calculators' common answer instead of asking the phone process which SMS format to use (stock,
live, whenever they differ). Matched A/B vs 1.9.24, 7 runs: per-key handling 29.5 -> 20.9 ms on a
900-message thread with an 800-character draft and 23.5 -> 15.7 ms on a short one; key to frame
47.3 -> 33.9 ms (long). Counter and SMS/MMS state identical at every tested boundary; see
[composer-typing.md](composer-typing.md).

## Verification
`tools/testing/mms_suite.sh` 8/8 and the historical Argon RCS suite 13/13 on the build with all of
the above; one notification (sound) per MMS checked in logcat (`updateNotification: new message`
once per message).
