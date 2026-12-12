# Idle wakeups and CPU: measurement and finding (nothing shipped)

## Question
Does Messages wake the CPU or use CPU while nobody touches it, with the inbox in front (screen
on or off) or in the background, and is any of that our own recurring work we could remove?

## Answer
Not in a way worth changing. On the XP3800 test phone, released 1.9.32 BMms used 8-21 ms of CPU
per minute at idle (about 0.02-0.04 % of one core) and its threads ran 32-65 times a minute.
Most measurement windows were completely quiet (0 runs, 0 ms); the rest was bursts. 62-77 % of
the thread runs and every wakeup alarm came from the iMessage client, and on this phone that
client is configured against a local test server that isn't running (see "Test configuration"
below), so it keeps reconnecting. No inbox, conversation or stock UI work repeats while idle.
Nothing was changed: the only recurring app cost is iMessage connection timing, which decides
how fast iMessages arrive, and the one waste seen (below) is inside the noise.

## How it was measured
* `tools/testing/idle_wakeups.py --mode fg|off|bg [--unplug] --windows N --window-s S
  --settle-s T --procs com.android.mms,com.android.phone --json OUT`. Each run force-stops
  Messages, opens the inbox and waits 5 s; `off` then turns the screen off over the inbox,
  `bg` presses HOME first. A root shell script on the phone waits T s, then reads every thread
  of each process N+1 times, S s apart: utime+stime and voluntary+nonvoluntary context switches
  from `/proc/<pid>/task/*`. It reads `dumpsys alarm` (and `dumpsys batterystats <pkg>`) only at
  the start and the end. The host sends no adb command during the windows, so adb itself adds
  nothing to them. `--compare A.json ... -- B.json ...` pools windows of two builds (medians and
  a bootstrap 95 % interval of B-A).
* `tools/testing/idle_session.sh OUTDIR LABEL [modes]`: the three modes for one installed build,
  with a FATAL/ANR logcat check after each. Hold the lock with
  `oak adb connect --idle 15m --ttl 30m` so it survives the silent windows; a session of the
  sizes below takes ~22 min.

**Context switches are a wakeup proxy, not CPU wakeups from suspend.** The kernel has no
schedstat; a context switch counts each time a thread ran and stopped, whether the CPU was
awake for something else or not. Wakeups from suspend that the app caused show up as its wakeup
alarms (`dumpsys alarm`) and partial wakelocks (`batterystats`), reported per run. Times come
from `/proc/uptime`, which includes suspend, so rates are per minute of wall time.

## Baseline (XP3800, 2026-12-11, released 1.9.32 BMms, sha1 a289dae7)
Module 1.9.30/104 with the 1.9.32 BMms swapped in, `speed`-compiled, ~65 min uptime, no reboot,
`ro.debuggable=0`, Wi-Fi on, no SIM, on AC; `--unplug` reported battery power to the system
for every mode. No FATAL or ANR in any mode.

| metric (lower is better) | fg: inbox, screen on, 5 x 60 s | off: inbox, screen off, 5 x 90 s | bg: HOME, screen off, 4 x 90 s |
|---|---|---|---|
| `idle_*_wakeups_per_min` (thread runs, median of windows, range) | 44.7 (0-57.6) | 65.0 (0-140) | 24.5 (0-125) |
| thread runs per minute over the whole run | 31.8 | 65.3 | 43.5 |
| `idle_*_cpu_ms_per_min` (median of windows, range) | 9.9 (0-19.8) | 19.9 (0-53) | 16.6 (0-40) |
| `idle_*_alarm_wakeups` (whole run) | 3 in 302 s | 2 in 452 s | 2 in 362 s |
| share of thread runs in iMessage threads | 77 % | 66 % | 62 % |

Per window (thread runs / CPU ms): fg 50/20, 45/0, 7/10, 58/10, 0/0; off 98/50, 211/80, 0/0,
0/0, 183/30; bg 74/60, 188/50, 0/0, 0/0. iMessage threads: `imsg-main-reader`,
`imsg-watchdog`, `wave-imsg-host` and the connectivity callback threads. Every alarm was
`IMESSAGE_ALARM_WAKEUP`; no other app alarm fired.

`com.android.phone` (the telephony provider's process) was sampled too: ~196 runs/min and
~50 ms/min with the screen on, and bursts of 470-640 runs and 540-730 ms in the screen-off
windows in which the phone re-associated with Wi-Fi (the iMessage log shows network changes a few
minutes apart with the screen off, e.g. Wi-Fi to loopback and back). Messages makes almost no provider calls at idle, so
these look like the system's own network work, not ours, but this is unconfirmed (see below).

## Code inventory (what could repeat)
No periodic app-owned work outside iMessage: start-up jobs run once (0.75-2 s after the app
starts, plus a held-MMS sweep at 200 s that did not show in the windows); the idle GC (1.9.30)
runs at most once after a conversation closes; the stock inbox runnables only loop while a draft
is being saved; the voice-player tick, attachment viewer timers and iMessage send waiters only
run during use; no marquee text or infinite animations; the TelephonyProvider thread repair is
one-shot. The iMessage client (`wave/imsg/PushClient`, `wave/WaveIMessageHost`) is the only
recurring work: AlarmManager keepalives with brief partial wakelocks while connected, and
backoff reconnects (the log shows 1.5, 4, 8, 16, 32, 64 s apart) plus a reconnect on every network change while
not connected.

## Test configuration vs real-world idle
On the test phone iMessage is enabled and paired against `localhost:4443` (a test client id),
and nothing listens there: every connect is refused at once. The numbers above are therefore
**an unreachable-server idle**, not what a paired phone with a reachable imsg-server does. With
a live server the client holds one connection and wakes on its learned keepalive interval (the
log shows 2880 s on Wi-Fi), so its idle cost should be lower than measured here; with iMessage
off it should be ~0. Neither was measured. Without the iMessage share, Messages' own idle work
is a few thread runs per minute (main thread and Binder) and a few ms of CPU.

The one waste seen: while not connected, a network change starts a reconnect at once, also over
loopback (`Network changed to loopback:ipv4`), on top of the backoff. Skipping that would save
about one burst per network change, which is within the 0-200-run spread between windows, so
it would not show beyond the noise; it only happens with an unreachable server, and connection
timing affects how fast iMessages arrive. Not changed.

## Not done / limitations
* **No force-stopped control.** A run with Messages force-stopped (or iMessage off) would show
  how much of the `com.android.phone` bursts and of the phone's idle Messages causes. The test
  phone was taken out of service for decommissioning before it could run.
* No run with a reachable imsg-server, so the real-world iMessage idle cost isn't measured.
* No A/B: there was no change to test. Windows of one build are not independent (bursts follow
  network changes and backoff timers), so compare builds over several runs, interleaved, with
  `--compare`, and expect wide intervals.
* The thread run counts include runs while the CPU was awake anyway; the tool can't tell those
  from runs that woke it. Thread names are truncated to 15 characters by the kernel.
* `--unplug` only makes the system report battery power; the phone stays on AC, so charging-
  dependent behaviour of the kernel or radio isn't reproduced.
* The `dumpsys alarm` parser reads the package's "Alarm Stats" block; another firmware's format
  may need a change there.

## Restoring the phone after a run
The tool restores what it changes: it removes `/data/local/tmp/wave_idle.sh` and its output,
runs `dumpsys battery reset` after `--unplug`, turns the screen back on and leaves
`svc power stayon true` (the test setup in docs/testing.md). After an interrupted run:
```
adb shell dumpsys battery reset
adb shell svc power stayon true; adb shell input keyevent KEYCODE_WAKEUP
adb shell su -c "'pkill -f wave_idle.sh; rm -f /data/local/tmp/wave_idle.sh /data/local/tmp/wave_idle.out'"
```
It does not change iMessage settings. A future control run with iMessage off must note the
setting first (Settings > Advanced settings > Apple (iMessage) settings) and turn it back on the
same way afterwards, then check the client reconnects (`adb logcat -s WaveIMsg`).
