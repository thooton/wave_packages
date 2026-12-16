# Cold inbox launch: startup thread priorities (finding, not shipped)

1.9.21 moved the first row bind's one-time work to two warm-up workers started in
`MmsApp.onCreate` ([README.md](README.md#cold-inbox-launch-first-row-bind-1921)): the inbox
showed ~136 ms sooner, but the inbox cursor arrived later (350 -> 453 ms) because more threads
share the 4 cores during startup. This follow-up asked whether giving the first frame's work the
cores first, and speculative work less, helps further.

## Where the CPU goes (scheduler trace)

`tools/testing/inbox_sched.sh OUTDIR [runs]` records a kernel scheduler trace (root ftrace,
`sched_switch`/`sched_wakeup`/task events; no debuggable build needed) around cold launches and
`inbox_sched.py` prints, per Messages thread, the ms it ran and the ms it was runnable but waited
for a core in the first 900 ms of the process, plus the busiest threads of other processes.
XP3800, 1.9.29, 2 cold launches each:

| first 900 ms of the process | 1.9.29 (A) | B2 (below) |
|---|---|---|
| main thread: ran / waited for a core (ms) | 228-315 / 149-178 | 287-304 / 142-168 |
| `wave-time-warm` ran / waited | 137-173 / 367-375 | 158-170 / 395-417 |
| `wave-inbox-warm` ran / waited | 150-157 / 187-275 | 152-154 / 177-214 |
| two `wave-row-pool` threads ran / waited | 114-148 / 237-331 | 111-151 / 254-388 |
| all Messages threads ran / waited | 956-1141 / 1991-2188 | 1061-1151 / 2075-2398 |
| other processes ran; cores idle | 2167-2435; 209-292 | 2187-2279; 260-262 |

The 4 cores are saturated: Messages threads spend about twice as long waiting for a core as
running, and other processes use more than half of the CPU in that window (surfaceflinger,
SystemUI's RenderThread, system_server, the phone process). The single busiest outside thread,
named `Shutdown thread`, belongs to a process that wasn't running at the pre-launch `ps`
snapshot and ran 0.63-0.81 s in every window; it is worth identifying (it may be the `am` client
of the benchmark itself, in which case it inflates every cold-launch measurement equally).
(Raw traces of this session were lost with the VM; the numbers above are from the script's
output.)

## Candidates

* **B1** (`WaveRowPool`): when the inbox opens, the thread inflating the speculative compose root
  (70 views, started in `MmsApp.onCreate` for a later conversation open) drops one priority step
  (`LESS_FAVORABLE`, not background, to keep AssetManager lock waits short): the mirror of
  `composeOpening()`, which demotes the inbox root when a conversation opens first. It gets
  `MORE_FAVORABLE` back as soon as a conversation claims the compose root or the inflation ends.
  No change to pool sizes, the pool structure or refills.
* **W** (`WaveInboxWarm`): the two warm-up workers run at `MORE_FAVORABLE`, like the other
  first-paint workers (inbox query, inbox root, phone map), instead of the default priority.
* **B2** = B1 + W.

## Session 1 (XP3800, 1.9.29, 2026-12-11 17:41-17:58 UTC)

`inbox_launch_ab.sh` (A = the released 1.9.29 `BMms.apk`, byte-identical to a master build, then
B1, B2), 2 rounds (A B C, C B A), 6 cold + 6 warm launches per arm and round, 20 s settle after
each `swap_bmms.sh`, one boot, screen on, same inbox. Warm runs whose activity wasn't recreated
were left out (8-10 of 12 kept). No FATAL/ANR. `inbox_launch_compare.py` (90% bootstrap
interval of the median difference):

| metric (ms, lower is better) | A 1.9.29 | B1 | B2 |
|---|---|---|---|
| `inbox_cold_displayed_ms` | 889 (867-905), n=12 | 875, -14 [-41, +6] | 860, **-29 [-61, -6]** |
| `inbox_cold_am_total_ms` | 844 (831-871) | 834, -10 [-40, +8] | 816, -28 [-56, -3] |
| `inbox_cold_rows_ms` | 759 (737-788) | 737, -22 [-50, +5] | 732, **-27 [-60, -1]** |
| `inbox_cold_cursor_ms` | 465 (446-501) | 473, +8 [-24, +27] | 482, +18 [-24, +37] |
| `inbox_cold_app_ready_ms` | 227 (217-236) | 231, +4 | 226, -0 |
| `inbox_warm_displayed_ms` | 265 (259-273), n=8 | 278, +13 [-4, +21] | 276, +11 [-1, +20] |
| `inbox_warm_rows_ms` | 230 (225-232) | 228, -3 | 235, +4 [+2, +10] |
| `inbox_warm_cursor_ms` | 104 (102-109) | 110, +6 | 113, +9 [+3, +12] |

B2 shows the first frame and rows ~28 ms sooner cold, beyond the noise, but its warm launch may
be slower by up to ~10-20 ms and its cold cursor by up to ~37 ms, so it was not shipped on this
data. Cold numbers are higher than in the 1.9.21 write-up (889 vs 825 ms): the phone's load
average was ~5 and it now holds a 600-message test thread; compare only within a session.

## Decision rule for the confirming session (fixed before measuring)

`inbox_launch_compare.py` applies it per arm against A:
* win: cold displayed and cold rows median difference <= -15 ms with the whole 90% interval below
  0, and cold displayed faster in at least 3 of 4 rounds;
* guards (upper end of the 90% interval, so "not significant" alone never clears a regression):
  warm displayed, rows, `am start` total and cursor <= +10 ms (under one 60 Hz frame of a
  ~265 ms launch), cold cursor <= +25 ms, cold `app_ready` <= +15 ms;
* then a cold conversation open of the same threads (`conversation_open_ab.sh`) no slower than
  +10 ms median with its interval upper end <= +25 ms, and no FATAL/ANR.

Arms A, W and B2 (W separates the warm-up priority from B1's demotion: the workers only run at
process start, so a warm-launch effect can only come from B1), 4 rounds of 6 matched cold and
warm samples (`--matched` redoes left-out runs), two back-to-back locks (`FIRST=3`).

## Session 2: confirming A/B (XP3800, 1.9.30 = 1.9.32 app code, 2026-12-11 22:03-22:19 UTC)

`inbox_launch_ab.sh` A W B2, 2 rounds (A W B2, B2 W A), 6 matched cold + 6 warm launches per arm
and round (n=12 each), one boot at ~35-50 min uptime, 20 s settle after each swap, screen on, same
inbox. No FATAL/ANR. `inbox_launch_compare.py` (90% interval of the median difference to A):

| metric (ms, lower is better) | A 1.9.30 | W | B2 |
|---|---|---|---|
| `inbox_cold_displayed_ms` | 868 (856-875) | 869, +1 [-24, +36] | 866, -2 [-12, +17] |
| `inbox_cold_am_total_ms` | 829 (821-836) | 834, +6 | 828, -0 |
| `inbox_cold_rows_ms` | 742 (732-758) | 752, +10 [-19, +39] | 747, +4 [-15, +15] |
| `inbox_cold_cursor_ms` | 473 (427-492) | 486, +13 [-11, +46] | 484, +12 [-9, +46] |
| `inbox_cold_app_ready_ms` | 223 (210-237) | 228, +5 | 227, +5 |
| `inbox_warm_displayed_ms` | 269 (263-279) | 269, +0 [-12, +13] | 273, +4 [-6, +8] |
| `inbox_warm_rows_ms` | 230 (223-243) | 228, -3 | 234, +3 [-8, +11] |
| `inbox_warm_cursor_ms` | 110 (106-114) | 108, -2 | 110, +0 |

Neither arm meets the win rule: B2's cold gain from session 1 (-29 ms) did not repeat (-2 ms,
slower in both rounds), W shows none, and both slow the inbox cursor by ~12 ms. The two rounds
already rule out the -15 ms win (B2's 90% interval is -12..+17), so the session stopped after
one lock; the conversation-open guardrail was not needed.

## Conclusion

Re-prioritizing startup threads doesn't make the cold inbox faster on the XP3800: the cores are
saturated mostly by other processes (more than half the CPU in the first 900 ms), so raising or
lowering Messages' own threads only reorders its work, and it costs the inbox query ~10-20 ms. Not
shipped. Less total startup work (not priority) is what's left: the speculative compose-root
inflation and the `wave-time-warm` worker each run ~110-170 ms of CPU in that window, and process
start to `MmsApp.onCreate` is ~0.15-0.2 s. Session 1's -29 ms was within session-to-session drift;
compare only paired, interleaved arms.

## Follow-up: removing phone-snapshot timestamp warm-up (1.11.9 candidate)

On XP3800, `inbox_launch_ab.sh` compared the same release candidate with and without
`WaveTimeFormat.warm()` on the phone-snapshot worker. The dedicated timestamp worker was
unchanged. Two interleaved rounds (A B, B A), five matched cold and warm launches per arm
per round, with the same inbox. The APK swaps speed-compiled both arms before measuring.

| Metric | Baseline median | Without warm-up | Difference, 90% interval |
|---|---:|---:|---:|
| Cold displayed | 776 ms | 800 ms | +24 ms [-1, +33] |
| Cold inbox rows | 678 ms | 696 ms | +18 ms [-3, +36] |
| Cold inbox cursor | 475 ms | 503 ms | +28 ms [+11, +43] |
| Warm displayed | 236 ms | 237 ms | +0 ms [-14, +10] |

The candidate was slower cold in both rounds, exceeded the cold cursor guardrail, and did
not ship. The standalone timing from immediately after module installation is not comparable
with these speed-compiled A/B numbers.

## Follow-up: delaying MMS helper initialization (1.11.9 candidate)

On XP3800, `deferDownloadAndRateInit` started before first cold display in four of ten
speed-compiled baseline runs. We compared the existing 350 ms delay with 750 ms, keeping
all other code identical. Two interleaved rounds (A B, B A), ten matched cold and ten warm
launches per arm, no FATAL/ANR in the sampled windows.

| Metric | 350 ms delay | 750 ms delay | Difference, 90% interval |
|---|---:|---:|---:|
| Cold displayed | 799 ms | 786 ms | -13 ms [-16, +8] |
| Cold inbox rows | 694 ms | 688 ms | -7 ms [-13, +7] |
| Warm displayed | 236 ms | 245 ms | +9 ms [-8, +15] |

Neither cold win met the predeclared threshold; warm display and `am` total missed their
guardrails. No change shipped.

## Follow-up: speculative compose-root prewarm (1.11.9 candidate)

`WaveRowPool.prewarmInbox()` inflated both the inbox root and the conversation compose root
at process start. Two variants were tested, each interleaved against the unchanged baseline
with speed-compiled APKs and no FATAL/ANR:

1. Remove the compose-root prewarm from `prewarmInbox()` (compose is still scheduled when a
   conversation opens). Two rounds, five cold and warm launches per arm per round (warm n=10):
   cold displayed 770 -> 747 ms (-23 [-46, -14], faster in 2/2 rounds), cold inbox rows
   670 -> 635 ms (-35 [-58, -21]), cold cursor 469 -> 441 ms (-27 [-40, -13]). Warm guards
   failed: displayed +6 [-10, +24], `am` total +2 [-8, +16], inbox rows +7 [-3, +20].
2. Chain compose-root inflation after inbox rows finish (removing it from `prewarmInbox()` and
   scheduling it from the inbox-rows worker). Three rounds, five cold and warm launches per arm
   per round (warm n=13): cold displayed 813 -> 794 ms (-19 [-37, -8], faster in 3/3 rounds),
   cold inbox rows 707 -> 687 ms (-20 [-44, -12]), cold cursor 516 -> 455 ms (-61 [-70, -31]),
   cold app-ready -7 [-15, +2]. Warm guards failed: displayed +3 upper +18, inbox rows +8 upper
   +13, `am` total +6 upper +13 (bound +10); warm cursor passed.

Warm launches do not rerun `MmsApp.onCreate`, so the compose-prewarm change is cold-only; the
warm rejections come from the predeclared guardrail bounds and two missing warm samples per
round (n=13/15), not a warm code-path change. Neither variant shipped. Source restored to the
baseline; artifacts in `inbox-compose-delay-ab/` (variant 1) and `inbox-compose-chain-ab/`
(variant 2).

## Shipped: replenish inbox pools after first frame (1.11.10)

The cold-start prewarm in `MmsApp.onCreate` filled the inbox-root and inbox-row pools once.
The first inbox open consumed that root and its four rows, and nothing refilled them, so every
later warm open inflated `conversation_list_screen.xml` and rows on the UI thread. Candidate:
after `obtainInboxRoot` (pooled or fallback), post a main-thread task 600 ms later that
replenishes the root pool (which chains its four inbox rows) when the compose flow is not active.
No change to cold-start work, pool sizes, or thread priorities.

`inbox_launch_ab.sh`, XP3800, speed-compiled APK swaps, 4 interleaved rounds (A B, B A, A B,
B A), 5 matched cold and 5 matched warm launches per arm and round (n=20 each), no FATAL/ANR:

| Metric (ms, lower is better) | A 1.11.9 | B candidate | Difference, 90% interval | Rounds |
|---|---:|---:|---|---|
| Warm displayed | 255 | 215 | **-40 [-49, -31]** | -11, -44, -17, -63 |
| Warm `am` total | 214 | 176 | **-38 [-44, -30]** | |
| Warm inbox rows | 219 | 172 | **-47 [-54, -41]** | -15, -48, -36, -62 |
| Warm inbox cursor | 112 | 115 | +3 [-8, +9] | |
| Cold displayed | 815 | 812 | -2 [-11, +5] | |
| Cold inbox rows | 709 | 707 | -2 [-11, +7] | |
| Cold inbox cursor | 514 | 513 | -1 [-23, +14] | |
| Cold `am` total | 777 | 772 | -4 [-10, +11] | |
| Cold app ready | 308 | 307 | -1 [-10, +5] | |

All predeclared warm and cold guardrails pass. `inbox_launch_compare.py` still prints NO-SHIP
because its fixed win rule was written for cold-start candidates and requires a cold displayed
and rows win; this candidate targets the warm path, improves warm displayed/rows/`am` total in
4/4 rounds by 38-47 ms with the whole 90% interval below the guardrail, and leaves cold neutral.
Shipped. Artifacts in `inbox-warm-refill-ab/` (`A.apk`, `B.apk`, `WaveRowPool.before`,
`samples.jsonl`, `console.log`, `console2.log`).

## Tooling notes

* `swap_bmms.sh` used to write `cat staged > BMms.apk`: when an A/B was stopped during a swap,
  the restore and the interrupted swap raced on one staging file and the redirect emptied
  `BMms.apk` for ~30 s (Messages unusable until the release was swapped back by hand). It now
  stages per run, checks the staged checksum before writing, keeps a recovery copy of the
  current APK until the new one verifies (a failed write puts it back, `--recover` restores it
  after a kill), cleans up after a kill and serializes swaps per phone (`flock`).
  `tools/testing/swap_bmms_test.py` checks this against a fake phone. The write stays in place
  (same inode) because Magisk's bind mount only shows the module's file that way.
* `inbox_launch_bench.py --samples/--round/--matched`, `inbox_launch_ab.sh` (`FIRST` to continue
  a session in a second lock), `inbox_launch_compare.py`, `inbox_sched.sh`/`.py`.
