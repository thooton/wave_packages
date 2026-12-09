# UI lag when a message arrives

## Cause

SMS receive callbacks on the application main thread start a wake-locked service and hand
work to its `HandlerThread`. It parses and stores the PDU and builds the notification on that
worker. MMS WAP push already uses a dedicated executor and the download, persistence and
notification run in the transaction worker. Moving these paths to yet another executor would
not remove the work seen in the foreground.

An SMS insert publishes both the `mms-sms` root and `mms-sms/conversations` changes. Both
can reach a cursor observing the root. The post-receive attachment-label write then published
another root change, even when the label was already `SMS`. Each callback could result in a
fresh query. Queries run asynchronously, but the returned cursor is swapped on the main
thread, which schedules another list layout and row binds. The same thing could happen while
viewing a different conversation, since the notifications are not scoped to the open thread.

## Change

Adjacent cursor-observer requests now share a fixed 16 ms dispatch window per started list.
Further changes do not reset the deadline, and a change after dispatch can still schedule the
next refresh. The activities cancel pending dispatches at `onStop` and query normally when
started again. Explicit queries, provider notifications, and the message delivery, seen/read
and new-message notification paths keep their existing behavior.

The attachment-label write compares against the stored value in the same SQL update. A
changed label still updates and notifies; an identical label no longer forces a second list
refresh. This uses the stock provider's selection parameter, which it honors on thread-label
updates even though it ignores selection arguments there.

## XP3800 measurements

On the physical Android 8.1 XP3800, inject six ordinary SMS, 1.8 s apart, into already seeded
synthetic threads. Keep the inbox or chat on screen. Compare logcat `WaveLaunch` (`inbox_cursor`,
`history_requested`) and `WaveHistory` (`rows=…`) and Android `dumpsys gfxinfo` before and after
(`dumpsys gfxinfo com.android.mms reset` before each run). Use `tools/testing/push.sh` and
`SmsInject` as in [testing.md](../../testing.md); to enable the markers, set `log.tag.WaveLaunch`,
`log.tag.WaveHistory` and `log.tag.Mms` to `DEBUG` and restart the app. Clear the properties
and remove the synthetic threads after testing.

| Screen during receive | Cursor swaps, 1.9.17 → fixed | Janky frames, 1.9.17 → fixed |
|---|---:|---:|
| Inbox | 18 → 6 | 27 → 9–16 across fixed runs |
| Chat, SMS for another thread | 18 → 6 | 6 → 6 |
| Chat, SMS for the open thread | 17 → 6 (18 → 6 requests) | 13 → 6–8 across fixed runs |

These are workload frame counts, not input-to-display latency. The inbox 95th-percentile
frame time varied between fixed runs (26–36 ms vs 34 ms before), and occasional slow frames
remained. The cursor-swap reduction was repeatable.

All six SMS in the final inbox run were stored unread and the stock sound-post path was
called once per SMS. All six SMS for the visible chat were stored and marked read and seen,
with no new status-bar sound-post path, as before. A fake-MMSC group photo and a group
reply both downloaded into the same group and each took the sound-post path once; the
reply's inbox label including its apostrophe was stored correctly. No Messages crash or ANR
was observed. These were synthetic SMS and loopback MMS, not carrier-radio tests.

`tools/testing/receive_refresh_test.py` runs the shipped dispatcher against a fake main
queue and checks identical, changed, quoted, empty and null attachment values in SQLite.
