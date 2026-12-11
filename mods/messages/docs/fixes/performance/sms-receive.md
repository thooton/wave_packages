# Incoming SMS: receive-to-notification latency (measured, not changed)

## What was asked
How long an incoming SMS takes to be stored, notified (sound/vibration) and shown in the inbox or
the open conversation on the XP3800, and whether a measured bottleneck can be removed without
losing, duplicating, reordering or delaying messages or notifications.

## How it was measured
No SIM: `SmsInject` delivers a real SMS PDU through `SMS_DELIVER` from the fixture sender
+15550071 and logs `SmsInject: deliver <text>` as the timing anchor. `tools/testing/sms_latency.py`
reads `logcat -v epoch` and the provider and reports, per SMS, the ms from that anchor to:

| Metric | What | Better |
|---|---|---|
| `sms_rx_stored` | the row is in `content://sms` (its `date`) | lower |
| `sms_rx_notify_<mode>` | `NotificationManager` enqueue for the message | lower |
| `sms_rx_alert_<mode>` | the notification's sound/vibration | lower |
| `sms_rx_list_<mode>` | the inbox list or the open conversation redrawn with it | lower |

Modes: `bg` (HOME, process alive), `inbox` (ConversationList in front), `thread` (its conversation
open: no notification expected), `cold` (process killed first). Before each run the fixture
sender's earlier SMS are marked seen and read, one warm-up run per mode is not counted, screen on,
nothing else running. Every run checks the SMS is stored exactly once, in order, with exactly one
notification (none in the open conversation), and no FATAL/ANR. `--burst 5 --gap 300` sends five
SMS 300 ms apart and checks all five land once, in order, with one notification update each.

`tools/testing/sms_latency_ab.sh` swaps the Messages APK only (`swap_bmms.sh`, speed-compiled, no
reboot) and runs A and B in ABBA rounds; `sms_latency_compare.py` pools them.
`tools/testing/sms_trace.sh` takes an ART method trace of one background receive (debuggable
session, as in [README.md](README.md)).

## Baseline (1.9.26, normal boot, 7 counted runs per mode)

| Metric | Median ms | Range |
|---|---|---|
| `sms_rx_notify_bg` | 453 | 426-469 |
| `sms_rx_alert_bg` | 462 | 431-476 |
| `sms_rx_notify_inbox` | 372 | 356-435 |
| `sms_rx_list_inbox` | 255 | 238-293 |
| `sms_rx_list_thread` | 282 | 224-305 |
| `sms_rx_notify_cold` | 1070 | 472-1285 |

All checks passed. In 1.9.26 an SMS that arrives in the open conversation stays unread until the
conversation is reopened (stock behaviour; the script records it as `read_in_thread`).

## Where the time goes (one traced background receive; tracing roughly doubles times)
`SmsReceiverService.saveMessageToPhone`: storing ~250 ms traced (`getOrCreateThreadId`, the insert,
re-reading the stored thread id), then `MessagingNotification.blockingUpdateNewMessageIndicator`
~270 ms traced (unseen SMS and unseen MMS queries, building the notification ~145 ms). Each provider
query also acquires and releases its provider reference (~40 ms traced over the receive), and the
thread id is read twice in a row with the same query (~26 ms traced).

## Tried: hold the provider references and reuse the thread id (not shipped)
A `WaveSmsReceive` helper held one stable and one unstable reference to the sms, mms and mms-sms
providers for the whole of `saveMessageToPhone`, and `saveMessageToPhone` reused the thread id
`storeMessage` had just read instead of querying it again (3 smali hooks). Same queries otherwise,
same order, same notification logic.

A/B, XP3800, 2 ABBA rounds of 7 counted runs per mode (14 per build), one boot, A = released
1.9.26 BMms (b4eea06d; a local build of the same tree is byte-identical), B = the change:

| Metric | A median (range) | B median (range) | B-A, bootstrap 95% |
|---|---|---|---|
| `sms_rx_notify_bg` | 414 (351-509) | 438 (352-466) | +23 [-42, +62] |
| `sms_rx_alert_bg` | 422 (355-513) | 442 (356-475) | +20 [-46, +59] |
| `sms_rx_notify_inbox` | 366 (221-448) | 350 (327-411) | -16 [-38, +103] |
| `sms_rx_list_inbox` | 244 (125-280) | 254 (234-304) | +10 [-5, +108] |
| `sms_rx_list_thread` | 236 (180-324) | 290 (239-323) | +54 [-24, +104] |
| `sms_rx_notify_cold` | 1036 (336-1163) | 1048 (368-1202) | +12 [-96, +107] |
| `sms_rx_stored` (thread) | 30 (24-40) | 42 (31-53) | +12 [+6, +15] |

No metric got faster beyond the noise, and the store step got ~6-12 ms slower (taking six
provider references up front costs more than the per-query acquire/release it saves). All checks
and bursts passed in both builds. The change was dropped; the measurement tools were kept.

## Lessons for the next A/B
* The phone drifts: the first arm after a reboot (A1, uptime 2-11 min) was ~15-20% faster than the
  same build 20 minutes later (A2). Compare only pooled ABBA rounds from one boot, or reboot and
  settle before every arm as `composer_ab.sh` does.
* `sms_latency_ab.sh` now starts every arm from an empty fixture thread, so thread size is the same
  for both builds.
* What's left to win is the notification build itself (~145 ms traced) and the unseen-message
  queries, not the provider plumbing.
