# Incoming SMS at default thread priority (study incomplete, not shipped)

Stock `SmsReceiverService` stores each incoming SMS and builds its notification on its "Mms"
handler thread, created at `THREAD_PRIORITY_BACKGROUND` (nice 10). The question: does running only
the `SMS_DELIVER` job at `THREAD_PRIORITY_DEFAULT` (nice 0, then back to the thread's own priority)
show an SMS sooner without costing the foreground? **Answer so far: no evidence that it helps, a
possible cold-start regression, and the A/B is unfinished. The change is not in the source tree and
was never released; Messages Improved 1.9.31 and 1.9.32 (which adds the tools below) have the
same app code as 1.9.30.**

## The candidate (dropped, described for the record)

A `PERF(sms receive priority)` hook in `SmsReceiverService$ServiceHandler.handleMessage`: a static
`enter()` before the `handleSmsReceived` call, the call inside a catch-all, and `exit()` on the
normal path and before the rethrow. Same thread, same job order, same work; only the nice value of
the job changes. On this kernel nice is the only scheduling difference it can make: the XP3800
(msm8909, Android 8.1) has no schedstat, no background cpuctl group, no schedtune and no
per-thread cpuset, so a background-priority thread is not also confined to a background group.

## Gate: does the job wait for a CPU? (`tools/testing/sms_sched_trace.sh`)

Root ftrace (`sched_switch`/`sched_wakeup`) over 7 background SMS, per job thread: time on CPU,
runqueue wait (runnable, not running) and what ran instead. The gate, fixed before the A/B, was a
stock median wait of at least 30 ms at a background nice.

| XP3800, same boot, 2026-12-11 ~20:13-20:18 UTC | jobs | median runqueue wait | per-job waits (ms) |
|---|---|---|---|
| A: 1.9.30 (stock priority) | 9 | 41.4 ms (GO) | 0.8-304, nice 10 |
| B: candidate | 10 | 29.8 ms | 0.1-236, nice 0 during the job |

The wait is real but dominated by a few long jobs and by RenderThread, systemui and binder threads
of the same or higher priority, so a nice change can only take part of it. An earlier version of
the gate parser printed all zeros (`NO-GO median_wait_ms 0`); that line is a parser fault, not a
measurement, and the script was fixed before the runs above.

## Latency A/B (`tools/testing/sms_latency_ab.sh`, `FG_RUNS=7`)

Planned: two interleaved ABBA rounds on one settled boot (A1 B1, then B2 A2 in the next lock
window), 7 runs per mode per arm, a 5-SMS burst check and the foreground frame check per arm.
**Done: round 1 (A1, B1) and B2 only. A2 was never recorded** (its one attempt stopped after the
APK swap with no output; the cause was not found) and the study was stopped, so round 2 has no A
arm. B2 is from a later lock window than A1 and the script's rule is not to compare across
sessions, so the only clean comparison is round 1. Ms from injection, medians of 7, B-A with the
bootstrap 95% interval of `sms_latency_compare.py`:

| mode | metric | A1 (1.9.30) | B1 | B-A | 95% CI |
|---|---|---|---|---|---|
| background | alert | 459 | 461 | +2 | -34..+30 |
| inbox | alert | 380 | 393 | +13 | -33..+34 |
| inbox | list refresh | 256 | 235 | -21 | -30..+6 |
| thread | list refresh | 301 | 296 | -5 | -37..+11 |
| cold | alert | 1062 | 1117 | **+55** | -160..+221 |

B2 for reference (not comparable): background alert 459, inbox alert 373, inbox list 235, cold
alert 1148. Pooling B1+B2 against A1 alone gives cold alert +66 (-83..+234). Every arm passed its
checks (each SMS stored once, in order, one notification, no FATAL/ANR) and all burst checks were
OK. Foreground during a 10-SMS burst (`sms_burst_frames.py`, A1 vs B1): inbox key handling p90
13.2 vs 13.3 ms, frame p90 23.2 vs 24.2 ms, slow frames 0.4% vs 0.3%; Settings likewise unchanged.

## Decision

Not shipped, and the app change is dropped. The only movement in the right direction (inbox list
-21 ms) has an interval that includes zero; the background alert, the case the change targets, did
not move; and cold alerts were slower in both B arms (+55 ms in round 1). A finished ABBA would be
needed before revisiting it, and the gate margin (41 ms stock against a 30 ms threshold, carried by
a few long jobs) suggests there is little to win.

Not verified: notification content A/B. A notification comparison tool was tried but its first
version mixed rows from earlier scenarios into later ones and compared unnormalized PendingIntent
hashes, so it reported differences that were tool faults; it was not rerun and is not in the tree.

## Tooling kept

* `tools/testing/sms_sched_trace.sh [count] [sender] [gap]`: the runqueue-wait gate above.
* `tools/testing/sms_burst_frames.py`: foreground key and frame timing while an SMS burst arrives;
  `--compare A... -- B...` pools arms. `KeyInject` takes `\D`/`\U` for DPAD down/up for it.
* `sms_latency_ab.sh`: `FG_RUNS=N` runs `sms_burst_frames.py` per arm; `ONLY_ARM=A|B` runs one arm
  of a round per lock window (an arm with `FG_RUNS=7` is ~14 min). `sms_latency_compare.py` skips
  the `-fg.json` files that puts in the output folder.
