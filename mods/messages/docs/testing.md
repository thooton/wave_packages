# Testing on the phone

These procedures assume an authorized, recoverable test XP3800 with the
signed module already approved for device testing. They are not suitable
for a personal phone's normal SMS/MMS data. Build and run host checks from
`mods/messages/` first (`tools/test.sh`); see [the shared mod guide](../../AGENTS.md)
for packaging and the verification boundary. For simulated network tests,
use a test phone without a SIM or carrier connection. The `debug.*` switches
reset on reboot.

## Prerequisites
* Magisk root granted for the test shell. Confirm the selected device and its
  permission before starting. Do not change root policy for normal use.
* `adb shell svc power stayon true` and `adb shell wm dismiss-keyguard` before UI-driven tests
  (240x320, no touchscreen: `input keyevent` / `input tap`).
* `tools/testing/push.sh`: builds and pushes `/data/local/tmp/smsinject.dex` (SmsInject,
  WapPushInject, ProviderHammer).
* Shell provider writes need `adb shell appops set com.android.shell WRITE_SMS allow`.

## MMS
* `python3 tools/testing/fake_mmsc.py`: fake MMSC on :8098 (OMA MMS 1.2 PDUs). Control API:
  `POST /ctl/new {from,to,cc,text,subject,image,delay,fail}`, `GET /ctl/log` (everything the phone
  posted: M-Send.req with recipients and report flags, NotifyResp/Ack), `GET /ctl/reset`.
* `tools/testing/testnet.sh on|off`: adb reverse :8098, `debug.wave.mms.testnet=1` (skip the
  carrier MMS APN), `debug.wave.mms.mmsc=http://127.0.0.1:8098/mmsc`.
* `tools/testing/mms_inject.sh <from> <to,...> <text> [json extras]`: creates a message at the
  MMSC and delivers its WAP push (prints `MMSC_ID`). `"slides": [{"text", "image"}, ...]` sends a
  multi-slide message (MMS group replies, slideshows).
* Phone reached through `oak adb` (a TCP bridge): don't use `testnet.sh`; `adb reverse` fails there
  ("more than one device/emulator"); on 2026-12-07 the shared XP3800 went offline right after. Use
  `tools/testing/phone_mmsc.sh on|off` (busybox httpd on the phone serves the downloads) and
  `PHONE_MMSC=1 tools/testing/mms_inject.sh ...`. Receive only.
* `tools/testing/mms_suite.sh`: receive regression suite (8 checks, see its header). Spoofs our
  number with `debug.wave.self_number=+15550002`.
* `tools/testing/mms_watch.sh <s>`: samples pdu rows / notification twice a second.
* `tools/testing/mms_latency.sh [n] [warm|cold]`, `tools/testing/mms_trace.sh`,
  `tools/testing/trace_top.py`: latency and method traces (docs/fixes/performance).
* `tools/testing/sms_latency.py [--runs N] [--modes background,inbox,thread,cold] [--burst K]`:
  incoming SMS (SmsInject, no SIM) to stored row, notification enqueue/alert and list or open
  conversation refresh, per phone state; checks each SMS is stored once, in order, with one
  notification (none in the open conversation) and no FATAL/ANR. `--cleanup` deletes the fixture
  sender's SMS: the provider ignores root's delete, so allow shell `WRITE_SMS` for it and reset
  it afterwards (`appops set com.android.shell WRITE_SMS allow|default`).
  `tools/testing/sms_latency_ab.sh A.apk B.apk OUTDIR` interleaves it for two BMms builds and
  `tools/testing/sms_latency_compare.py OUTDIR...` pools the arms (medians, bootstrap 95% interval
  of B-A);
  `tools/testing/sms_trace.sh out.trace [method]` traces one background receive
  (docs/fixes/performance/sms-receive.md).
* `tools/testing/sms_sched_trace.sh [count] [sender] [gap]`: ftrace `sched_switch`/`sched_wakeup`
  across COUNT background SMS; per incoming-SMS job thread ("Mms", created per job by
  SmsReceiverService) its nice, time on CPU, runqueue wait (runnable, not running) and what ran
  instead. The XP3800 kernel has no schedstat, no background cpuctl group, no schedtune and no
  per-thread cpuset, so the trace is the only way to see the wait, and nice is the only
  scheduling difference. Its `GATE` line says whether stock waits enough for a CPU (median >= 30
  ms) at a background nice for a priority change to be worth an A/B. It leaves tracing off.
  `tools/testing/sms_burst_frames.py`: the foreground's key handling and frame times (Messages
  inbox, Settings) while a burst of SMS arrives; `sms_latency_ab.sh` runs it per arm with
  `FG_RUNS=N` (and `ONLY_ARM=A|B` for one arm per lock window), `--compare A... -- B...` pools
  the arms. KeyInject takes `\D`/`\U` for DPAD down/up
  (docs/fixes/performance/sms-receive-priority.md).

## Conversation history

* `tools/testing/conversation_index_test.py [--db SNAPSHOT]`: index triggers, paging, eligibility
  and address detection; the optional database is opened read-only and copied into memory.
* `tools/testing/recipient_cache_test.py`: batched canonical-address reads, ordering and cache races.
* `tools/testing/inbox_filter_test.py [--db SNAPSHOT]`: stock-equivalent inbox selection with
  and without the optional MMS thread index.
* `tools/testing/inbox_open.sh [samples]`: cold inbox window, contact map, query and first
  nonempty list layout timings. The phone must be unlocked. The script resets its log flags.
* `tools/testing/inbox_launch_bench.py [--runs N] [--modes cold,warm]`: repeated cold and warm
  launcher opens of the inbox; per run the ActivityManager `Displayed` and `TotalTime`, the
  `WaveLaunch` cursor, first-rows and app-ready marks; median, range and IQR per mode. Runs that
  didn't recreate the activity are left out (`--matched` redoes them so each mode gets N valid
  runs). Same conditions for both builds: fresh boot, speed-compiled (`module/service.sh` done),
  the same uptime, screen on. `--samples FILE [--round R]` appends one JSON line per valid run.
* `tools/testing/inbox_launch_ab.sh A.apk B.apk [C.apk ...]` (env `ROUNDS`, `RUNS`, `FIRST`,
  `OUT`): interleaved cold/warm A/B of that bench with `swap_bmms.sh`, FATAL/ANR check per arm;
  `tools/testing/inbox_launch_compare.py SAMPLES` pools the samples and applies a fixed
  win/regression rule (90% bootstrap intervals, warm guard +10 ms). Method and results:
  docs/fixes/performance/inbox-startup-priority.md.
* `tools/testing/inbox_sched.sh OUTDIR [runs]`: kernel scheduler trace (root ftrace) of cold
  inbox launches; `inbox_sched.py` prints per Messages thread the ms run and the ms waited for a
  core in the first 900 ms, and the busiest other threads.
* `tools/testing/inbox_trace.sh out.trace [us]`: ART sampling trace of one cold inbox launch
  (debuggable system, see its header; reboot afterwards). `trace_top.py out.trace METHOD
  --callers --thread=main` shows where a method is called from.
* `tools/testing/inbox_render_hash.sh`: hash of the visible inbox text (not the text), to check
  that two builds show the same inbox; then opens the focused conversation and goes back.
* `tools/testing/install_release.sh [version]`: put the released module back after testing a
  dev build (`tools/deploy.sh`), then reboot. A reboot drops the `oak adb` bridge: connect with
  `--idle 8m` so the lock survives it, and run `oak adb connect` again afterwards.
* `tools/testing/conversation_open.sh THREAD [--cold]`: launch markers, row binds, PDU loads and
  WebView startup. Set `adb shell setprop log.tag.WaveLaunch DEBUG` before a cold launch to time
  app init, conversation view setup, history, and the first nonempty list layout. `rows_ready` is
  pre-draw, not GPU presentation or completion of the media loader. Clear the property after testing.
  Use `log.tag.Mms=VERBOSE` separately for stock markers; it changes the startup workload.
  `trace_top.py` accepts `--thread=main` and ART streaming traces.
* `tools/testing/conversation_open_bench.sh THREAD [runs] [cold|warm]`: repeats
  `conversation_open.sh` and prints each `WaveLaunch` stage and `Displayed` as median and range
  (sets and clears `log.tag.WaveLaunch`). Metrics, method and results:
  docs/fixes/performance/conversation-open.md.
* `tools/testing/conversation_trace.sh THREAD OUT.trace`: ART sampling trace of one cold open and
  its top main-thread methods (debuggable session, see the script header; reboot or
  `resetprop ro.debuggable 0` + soft restart afterwards).
* `tools/testing/swap_bmms.sh APK` (`--save OUT.apk` first, `--recover` after a killed swap):
  checksum-checked, keeps a recovery copy until the new APK verifies, one swap per phone at a
  time (`swap_bmms_test.py` checks it on a fake phone). Swap only the module's Messages APK
  and compile it `speed`, without a reboot, for A/B timing of Messages-only changes. Swap the
  saved release APK back afterwards.
* `tools/testing/conversation_open_ab.sh A.apk B.apk "THREAD..." [rounds] [runs] [warm_threads]`:
  interleaved A/B (A B, then B A, ...) of those benches with swap_bmms.sh and a FATAL/ANR check
  per arm; swaps A back at the end. Hold the phone lock around it.

## Scrolling a long conversation
Method, metrics and results: docs/fixes/performance/scroll.md.
* `tools/testing/scroll_fixture.sh create|check|delete`: a synthetic 400-message conversation with
  +15558886006 (SMS both ways, a text MMS every 9th, a photo MMS every 40th; bodies start with a tag
  `sf0000`... for order checks). Runs `ScrollFixture` as root with root's `WRITE_SMS` app op allowed
  for the run (reset on exit); `delete` removes the thread only when every message in it is a
  fixture message, and `check`/`delete` never create a thread.
* `tools/testing/scroll_bench.py --thread T [--mode hold|press] [--arms new,stock] [--cold]`:
  keypad UP then DOWN passes (`KeyScroll`), per-key handling ms, keys/s, per-frame ms and janky
  share from `gfxinfo`; `--arms new,stock` alternates ABBA in one boot through
  `debug.wave.scroll.stock`; `--check-order ADDRESS` checks the visible rows' order, that the
  arms end on the same selected row and that they show the same layout after each pass (every
  Messages view's id, class and bounds, so bubble grouping).
* `tools/testing/scroll_trace.sh OUT.trace T [keys] [us] [UP|DOWN]`: ART sampling trace of a held
  key and the top main-thread methods (debuggable soft restart, see its header; it drops the
  `oak adb` bridge, so run `oak adb connect` again; reboot afterwards).
* `tools/testing/link_check.sh [fuzz] [country...]`: with the dev build installed, compares stock
  Linkify's links with the `WaveScroll` phone-pass skip (`LinkCheck`: international, local, short
  and Unicode numbers, the fixture's bodies and random fuzz; mask WEB|EMAIL|PHONE and PHONE) for
  the phone's SIM country and each given `gsm.sim.operator.iso-country` value (set as root, `-` =
  empty, restored on exit). Prints `LINKCHECK_OK` or the differing texts.
* `tools/testing/scroll_links_test.py` (host): the phone-link check (every country Linkify could
  use, no subscription state) and the grouping order in `MessageItem.canClusterWithMessage`.

## Search
* `tools/testing/search_typing.py [--rounds 5] WORD...`: types each word into the inbox Search
  screen a letter at a time and times text change to result list (`log.tag.WaveSearch`),
  alternating stock and new code with `debug.wave.search.stock` (docs/fixes/performance/search.md).
* `SearchBench [b]<runs> <text>...` (root `app_process`, in `smsinject.dex`): the screen's contact
  lookup (`b`: batched) and provider query through the live providers, with row digests to
  compare `debug.wave.search.stock` 1 and 0.
* `tools/testing/search_ids_test.py`: host equivalence of the batched contact thread lookup with
  stock's per-number SQL.

## Attachment viewer

* `java tools/testing/attachments/AttachmentFixtures.java [outdir]`: synthetic photo JPEGs
  (1600x1200 stored sideways with EXIF orientation 6, a landscape and a portrait one) with
  colored corner blocks, so a screenshot shows whether orientation was applied. Send them with
  `PHONE_MMSC=1 tools/testing/mms_inject.sh +15550071 +15550002 "" '"image": "<path>"'` (or
  `"slides": [{"image": "<path>"}, ...]`); `"image"` takes a host JPEG path as well as `true`.
* `tools/testing/attachment_open_bench.py --thread T [--runs N] [--mode warm|first] [--nav]`:
  presses OK on the conversation's bottom row and times click -> viewer start -> photo decoded ->
  first frame (opt-in `WaveAttach` markers), alternating this build and the stock open path and
  decode (`debug.wave.attach.stock=1`) in ABBA order in one boot. `--nav` also times DPAD_RIGHT
  to the next photo's frame. The script sets and clears the switch and `log.tag.WaveAttach`.

## Composer
* `tools/testing/composer_ab.sh fixtures|install|timing|lengths|clean`: the composer typing A/B
  (docs/fixes/performance/composer-typing.md); `install` waits for the speed compile and the same
  phone uptime (`SETTLE`, 300 s) for every build. `composer_typing.py`: per-key handle, frame and
  main-thread CPU (KeyInject). `composer_setup.sh`: synthetic fixture threads and drafts.
* `tools/testing/composer_lengths.py THREAD ADDR`: counter, SMS/MMS button and composer length after
  each key at the GSM/extension/UCS-2/emoji/multipart boundaries; diff its LEN lines between builds.
* `ComposerDraft` (in `smsinject.dex`): sets and clears a test conversation's SMS draft (as shell,
  WRITE_SMS allowed) and reads it back as length and digest only (root, from the database: the
  provider hides drafts from other apps); `sent`/`purge` list and delete rows stored since a time.

## Memory
* `tools/testing/memory_cycle.py [--runs 7] [--convs 5] [--label L] [--json OUT] [--dump DIR]`:
  inbox -> open/close the top N conversations -> settle 8 s -> forced GC, `dumpsys meminfo`
  counters at each point with medians/ranges (docs/fixes/performance/close-memory.md).
  `--dump` adds heap dumps (debuggable session); `tools/testing/heap_summary.py` reads them.
* `tools/testing/idle_gc_stress.py [--label L] [--json OUT] [--skip scroll,reopen,quick,paced,idle]`:
  GCs overlapping scrolling/typing near the idle-GC deadline, idle GCs per quick/paced cycle, CPU,
  context switches and GC pauses.

## Idle
* `tools/testing/idle_wakeups.py --mode fg|off|bg [--unplug] [--windows N] [--window-s S]
  [--settle-s T] [--procs P1,P2] [--json OUT]`: thread runs (context switches, a wakeup proxy)
  and CPU per thread of each process over fixed idle windows, sampled by a root script on the
  phone with no adb traffic during the windows, plus the app's wakeup alarms and wakelocks per
  run. `--compare A.json ... -- B.json ...` pools two builds. `tools/testing/idle_session.sh
  OUTDIR LABEL [modes]` runs the modes for one build with a FATAL/ANR check; connect with
  `oak adb connect --idle 15m --ttl 30m`. Method, limitations and restoring the phone:
  docs/fixes/performance/idle-wakeups.md.

## SMS
* `SmsInject <from> <body> [count] [delayMs]` (root `app_process`, see `push.sh`): a real
  SMS-DELIVER through the radio's broadcast path.
* `race.sh`, `ProviderHammer`, `dumpdb.sh`, `orphans.py`: orphaned-thread race
  (docs/fixes/sms-orphaned-threads).

## Helpers
* `tools/testing/db.sh "<sql>"`: sqlite3 on a fresh copy of the phone's `mmssms.db` (root; copy in
  `build/testdb/`).
* `tools/testing/ui_dump.sh`: visible UI nodes (text, bounds) of the current screen.

## Test numbers
`+155500xx` (MMS suite), `+1555888xxxx` (large groups). 9-digit numbers like `+15550010` count as short codes, which compose refuses in group
messages.

## Cleaning up the phone
```
tools/testing/testnet.sh off
adb shell su -c "'setprop debug.wave.self_number \"\"'"
# delete test threads (Messages UI or content delete on content://mms-sms/conversations/<id>)
adb shell appops set com.android.shell WRITE_SMS default
adb shell rm -f /data/local/tmp/smsinject.dex /data/local/tmp/race.sh /sdcard/ui.xml
```
