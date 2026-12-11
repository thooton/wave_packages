# Opening a conversation (cold and warm): measurements and a warm-up that was not shipped

## Symptom

Opening a conversation from a cold start (Messages not running) takes about 0.85-1.25 s on the
XP3800 to Android's `Displayed`, against about 0.25-0.3 s when the process is already running.
Long group threads are the slowest.

## How it was measured

On the shared XP3800 (240x320), screen on, nothing else running, the same threads for every arm:
a 436-message group thread (436), a 32-message thread (32) and a 40-message thread (40).

* `tools/testing/conversation_open_bench.sh THREAD [runs=7] [cold|warm]` repeats
  `conversation_open.sh` (VIEW `content://mms-sms/conversations/<id>` into
  `ComposeMessageActivity`) and prints each `WaveLaunch` stage and `Displayed` as median, range and
  samples. `cold` force-stops Messages before every run (the provider and the file cache stay
  warm); `warm` starts the process once, uncounted, and reopens the conversation in it. It sets
  `log.tag.WaveLaunch=DEBUG` and clears it at the end, and prints only timings.
* Metrics: `conversation_open_displayed_ms` (START -> `Displayed`) and
  `conversation_open_history_revealed_ms` (START -> history rows shown, `WaveLaunch`
  `history_revealed`). Lower is better.
* `tools/testing/conversation_open_ab.sh A.apk B.apk "THREAD..." [rounds] [runs] [warm]`
  alternates the release (A) and the candidate (B) in one session, A B then B A, with
  `tools/testing/swap_bmms.sh` (swaps only the module's Messages APK in place and compiles it
  `speed` as `module/service.sh` does, no reboot) and a FATAL/ANR check per arm, and swaps A back
  at the end. Sessions drift by tens of ms (uptime, load after a reboot), so compare arms of the
  same session only.
* `tools/testing/conversation_trace.sh THREAD OUT.trace` takes an ART sampling trace of one cold
  open and prints the top main-thread methods (`trace_top.py --thread=main`; needs a debuggable
  system for the session, see the script header).

Each arm of 3 cold threads and 1 warm thread at 7 runs takes about 7 minutes, so one lock session
(30 min hard cap, with the swaps, the restore and the checks) fits only one A B round.

## Baseline (released 1.9.20, 7 runs per cell, median and range, ms)

| Thread | Cold `displayed` | Warm `displayed` |
|---|---|---|
| 32 | 918 (889-962) | 250 (224-294) |
| 40 | 847 (797-890) | 259 (250-281) |
| 436 | 1239 (1190-1288) | 286 (279-299) |

`history_revealed` on 436 cold: 1093 ms. Warm opens are already fast; the cost is in cold opens.

## Findings (cold open, main thread, traced)

The main thread parks in `WaveRowPool.obtainComposeRoot` for about 0.2 s (traced 230-436 ms)
waiting for the compose root that is inflating in the background. Once the root is ready, it pays
these one-time first uses before the history is shown:

| What | Traced ms (436 / 32) |
|---|---|
| `WaveStreetAddress$Candidate.<clinit>` (street-address regex), first text row with a digit | 100 / 107 |
| `SmsMessage.calculateLength` -> `GsmAlphabet.<clinit>`, the draft callback between the first layout and draw | ~40 / 41 |
| `PhoneNumberUtils.formatNumberToE164` (libphonenumber metadata), title | 41 / - |
| ICU `PluralRules.forLocale`, group title | 46 / - |

## Candidate tried: run those first uses during the compose-root wait (not shipped)

A `WaveOpenWarmup` helper, called from `WaveRowPool.obtainComposeRoot` just before the wait,
ran the four first uses on the main thread one at a time and stopped as soon as the compose root
was done, once per process, and not at all when the root was already pooled (warm opens). An
earlier version ran them on a worker thread instead. That saved about 75 ms on 436 but nothing
on 32 or 40 (`compose_thread` +50-90 ms), because the worker took CPU from the inflation the
main thread was waiting for.

A/B, cold `conversation_open_displayed_ms`, 7 runs per arm, median (range), ms:

| Session | Thread | A (release) | B (candidate) | Change |
|---|---|---|---|---|
| 1 (earlier release) | 436 | 1142 / 1132 (two A arms) | 1063 | -70 to -80 |
| 2 (on 1.9.22) | 436 | 1151, A2 1129 | 1083 | -46 to -68 |
| 2 | 32 | 1007 | 942 | -65 |
| 2 | 40 | 957 | 921 | -36 |
| 3 (on 1.9.24) | 436 | 1132 (1089-1253) | 1016 (960-1141) | -116 (Mann-Whitney z 2.6) |
| 3 | 32 | 1002 (907-1047) | 958 (923-991) | -44 (z 1.7) |
| 3 | 40 | 911 (852-967) | 960 (920-1023) | **+49** (z -2.1, B slower) |
| 3 | 436 warm | 274 (248-292) | 285 (271-299) | +11 (z -1.5, no change) |

Session 3 samples (displayed, ms):
A 436 [1253, 1103, 1089, 1150, 1101, 1132, 1235], 32 [979, 907, 1002, 985, 1016, 1007, 1047],
40 [967, 955, 861, 911, 890, 852, 949], warm 436 [281, 274, 249, 262, 248, 276, 292];
B 436 [1141, 960, 1016, 1063, 971, 970, 1062], 32 [950, 923, 990, 958, 928, 991, 972],
40 [920, 962, 952, 960, 1023, 976, 956], warm 436 [285, 298, 276, 287, 299, 271, 273].
`history_revealed` in session 3: 436 1018 -> 886, 32 873 -> 817, 40 793 -> 826, warm 436 236 -> 246.

No FATAL or ANR in any arm, and the screen dumps of 436 and 32 were identical between arms.

**Outcome: not shipped.** The long group thread got faster in every session (-46 to -116 ms), but
the short threads did not consistently: 40 went from -36 ms to +49 ms (slower beyond the noise in
the last session). Running more first uses on the main thread inside the wait can delay the
moment the main thread takes the finished root, so short threads, whose wait is shortest, can
lose. Whatever replaces this should be measured per thread size; a gain on 436 alone does not
carry over to short threads.

Ideas not tried: precompiling the street-address regex lazily per row (or a cheaper first-pass
test before the regex) instead of moving its `<clinit>`; deferring the draft `calculateLength`
callback until after the first draw.
