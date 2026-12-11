# Memory after closing conversations: measurements and fix

## Symptom
After a few conversations were opened and closed, Messages sat at the inbox holding the closed
conversation screens: on the XP3800, 5 open/close cycles left 6 `ComposeMessageActivity`
instances and ~1030 views alive (the inbox alone has 1 and 407) and ~2-4.5 MB more PSS than after a
GC. None of it was referenced any more: an idle inbox allocates too little for ART to collect, and
Android's own trimming (`ActivityThread`'s GC idler, `onTrimMemory`) only runs in the background or
under memory pressure, so the garbage stayed until the next conversation was opened.

## How it was measured
* `tools/testing/memory_cycle.py --runs 7 --convs 5`: each run force-stops Messages, opens the
  inbox and waits 8 s ("inbox" sample), opens the top 5 conversations one after another with the
  keypad (4 s each, then BACK), waits 8 s ("settled" sample: the metric), then forces a GC ("gc"
  sample). Samples are `dumpsys meminfo` counters only (PSS, private dirty, Java/native/graphics,
  allocated heaps, activity and view counts); medians, ranges and IQRs per point.
  `--dump DIR` also writes heap dumps (debuggable session), read with
  `tools/testing/heap_summary.py` (largest classes, live activities and their holders, bitmaps,
  dominators, a diff between two dumps).
* `tools/testing/idle_gc_stress.py`: whether a collection can land on user work. scroll: close a
  conversation, scroll the inbox 2.0/2.6/2.9/3.1/3.4 s later (around the 3 s quiet deadline);
  reopen: reopen and type at the same offsets; GCs whose [start, end] overlaps the work are
  counted from the app's ART GC log lines. quick/paced: 10 cycles with 1 s, 8 cycles with 4.5 s in
  the inbox (idle GCs per cycle, CPU, context switches). idle: CPU, context switches and GC
  pause/total in the 30 s after a close.

XP3800, one boot, only the Messages APK swapped (`swap_bmms.sh`), screen on, same inbox (247
conversations), order candidate -> release -> candidate, 7 runs each.

## Findings
| Point (KB, median of 7) | Release | Idle GC (run 1 / run 2) |
|---|---|---|
| settled PSS | 32328 (32253-32465) | 30417 (30372-30582) / 30201 (30125-30269) |
| settled private dirty | 22988 | 21056 / 20916 |
| settled Java heap | 6976 | 5108 / 5104 |
| settled activities / views | 6 / 1034 | 1 / 407 |
| after a forced GC, PSS | 28719 | 27373 / 27350 |

Settled PSS is 2.0 MB (6 %) lower (pooled candidate median 30320 vs 32328; the ranges don't
overlap). A forced GC shows the retained screens were garbage, not leaks: with the release, the
closed activities and their views go after one GC, as with the candidate.

The other candidates (row pool, `WaveMessageUi` caches, stock thumbnails, prefetched history) were
ruled out by the same counters, not by heap dumps (none were taken): after the GC the app is back
to 1 activity and the inbox's 407 views and below the inbox's own PSS, so nothing keeps a closed
conversation alive; what stays reachable is the deliberate pre-inflated rows and compose root.
Not changed.

## Fix (`apps/BMms/java/com/android/mms/ui/WaveIdleGc.java`, hooks marked `PERF(close memory)`)
`ComposeMessageActivity.onCreate` calls `WaveIdleGc.composeCreated`, `onDestroy` calls
`composeDestroyed`. When the last conversation screen is destroyed, one `Runtime.gc()` runs on a
background-priority thread, only when it can't get in the way:
* no conversation is open and one of our screens is resumed (in the background ART trims anyway);
* that screen has drawn no frame for 3 s (scrolling, typing, list updates and animations draw, so
  each pushes it back); opening a conversation or leaving the screen cancels it;
* at most one per 60 s: closes within that time don't arm it at all;
* it gives up if the screen isn't quiet within 20 s of the close.

## Verification
| Check | Release | Idle GC |
|---|---|---|
| GCs overlapping inbox scrolling (10 trials, 2.0-3.4 s after the close) | 0 | 0 (the idle GC gave up in all 10: no quiet 3 s) |
| GCs overlapping reopen + typing (5 trials) | 0 | 0 (it ran 5.0-5.1 s after the final close) |
| janky frames while scrolling, median | 11.0 | 10.0 / 10.5 |
| idle GCs, 10 quick cycles (1 s inbox) | 0 | 1 |
| idle GCs, 8 paced cycles (4.5 s inbox) | 0 | 2 (>= 60 s apart) |
| CPU / context switches, 30 s after a close (5 trials) | 140 ms / 206 | 260 ms / 258 |
| the idle GC itself | - | pause 0.29 ms (concurrent), 104 ms total, off the main thread |
| CPU, quick / paced cycle runs (1 run each) | 8160 / 6780 ms | 8760 / 7350 ms |
| warm reopen, thread 549, displayed (7 runs) | 233 ms | 233 ms |
| inbox launch displayed, cold / warm (7 runs) | 882 / 265 ms | 848 / 266 ms |
| inbox render hash | c25cf6a8 | c25cf6a8 |

Synthetic thread (+15550081): a typed draft survives the close and the idle GC and is in the box
on reopen; an SMS injected after the GC is stored once and notified. No FATAL/ANR from Messages.

Cost: at most one ~0.1-0.2 s background collection per minute, only after a conversation closes,
only with the inbox (or another of our screens) idle in front.
