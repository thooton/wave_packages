#!/usr/bin/env python3
"""Repeatable "open several conversations, return to the inbox" memory cycle.

usage: memory_cycle.py [--runs N] [--convs K] [--dwell S] [--settle S] [--label TEXT] [--json OUT]
                       [--dump DIR]

Per run (independent, cold process each time):
  1. force-stop Messages, launch the inbox from the launcher intent, wait --settle s
     -> sample "inbox" (dumpsys meminfo of com.android.mms)
  2. from the top row, open K conversations one after another with the keypad
     (row 0: OK; then DPAD_DOWN + OK for the next row), keep each open --dwell s,
     BACK to the inbox; each step checks the resumed activity
  3. wait --settle s in the inbox -> sample "settled" (no GC)
  4. force a GC (SIGUSR1 to the app process, root), wait 3 s -> sample "gc"
Prints per run and the median, min..max and IQR of each metric (KB unless counts):
  pss          TOTAL PSS              private_dirty  TOTAL private dirty
  java_heap    App Summary Java Heap  native_heap    App Summary Native Heap
  graphics     App Summary Graphics   dalvik_alloc   Dalvik heap allocated
  native_alloc Native heap allocated  views / activities / app_contexts (Objects)
and the gc - inbox growth of pss, private_dirty, java_heap, native_heap.
Lower is better for every memory metric. The same inbox rows must be on top for both builds:
don't receive messages during or between runs. The screen must be on and unlocked.
Needs adb on PATH (ANDROID_SERIAL selects the device). Reads only memory counters and
activity class names: no names, numbers or message text.
"""
import argparse, json, re, statistics, subprocess, sys, time

APP = "com.android.mms"
INBOX = APP + "/.ui.ConversationList"
COMPOSE = APP + "/.ui.ComposeMessageActivity"


def adb(*args, check=True, timeout=90):
    r = subprocess.run(["adb", *args], capture_output=True, text=True, timeout=timeout)
    if check and r.returncode:
        raise SystemExit("adb %s failed: %s" % (" ".join(args), r.stderr.strip()))
    return r.stdout


def sh(cmd, **kw):
    return adb("shell", cmd, **kw)


def key(code):
    sh("input keyevent " + code)


def resumed():
    out = sh("dumpsys activity activities | grep -m1 mResumedActivity")
    m = re.search(r"(com\.android\.mms/\S+)", out)
    return m.group(1).rstrip("}") if m else out.strip()


def wait_resumed(cmp, secs=6.0):
    end = time.time() + secs
    got = None
    while time.time() < end:
        got = resumed()
        if got == cmp:
            return True
        time.sleep(0.3)
    raise RuntimeError("expected %s resumed, got %s" % (cmp, got))


def pid():
    return sh("pidof " + APP).strip().split(" ")[0]


NUM = r"(\d+)"


def meminfo():
    out = sh("dumpsys meminfo " + APP)
    v = {}

    def grab(name, pat, group=1):
        m = re.search(pat, out, re.M)
        if m:
            v[name] = int(m.group(group))

    # Table rows: Pss Total, Private Dirty, Private Clean, Swap Dirty, Heap Size, Heap Alloc, Heap Free
    grab("pss", r"^\s*TOTAL\s+" + NUM + r"\s+" + NUM)
    grab("private_dirty", r"^\s*TOTAL\s+" + NUM + r"\s+" + NUM, 2)
    grab("native_alloc", r"^\s*Native Heap\s+" + r"\s+".join([NUM] * 7), 6)
    grab("dalvik_alloc", r"^\s*Dalvik Heap\s+" + r"\s+".join([NUM] * 7), 6)
    grab("java_heap", r"^\s*Java Heap:\s+" + NUM)
    grab("native_heap", r"^\s*Native Heap:\s+" + NUM)
    grab("graphics", r"^\s*Graphics:\s+" + NUM)
    grab("views", r"Views:\s+" + NUM)
    grab("activities", r"Activities:\s+" + NUM)
    grab("app_contexts", r"AppContexts:\s+" + NUM)
    if "pss" not in v:
        raise RuntimeError("no meminfo for " + APP)
    return v


def dumpheap(stage, outdir):
    """am dumpheap (no -g: no GC first, so unreachable objects stay in the dump) of the app into
    OUTDIR/<stage>.hprof; needs a debuggable system."""
    dev = "/data/local/tmp/memory_cycle-%s.hprof" % stage
    sh("su -c 'rm -f %s'" % dev)
    sh("am dumpheap %s %s" % (APP, dev))
    size = -1
    for _ in range(60):
        time.sleep(1.0)
        s = sh("su -c 'stat -c %%s %s 2>/dev/null'" % dev).strip()
        if s and s == size:
            break
        size = s
    sh("su -c 'chmod 644 %s'" % dev)
    adb("pull", dev, "%s/%s.hprof" % (outdir, stage), timeout=600)
    sh("su -c 'rm -f %s'" % dev)


def run_once(convs, dwell, settle, dump=None):
    sh("am force-stop " + APP)
    time.sleep(1.5)
    sh("am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n " + INBOX)
    wait_resumed(INBOX)
    time.sleep(settle)
    first_pid = pid()
    samples = {"inbox": meminfo()}
    if dump:
        dumpheap("inbox", dump)
    for _ in range(3):
        key("KEYCODE_DPAD_UP")
    time.sleep(0.5)
    for i in range(convs):
        if i:
            key("KEYCODE_DPAD_DOWN")
            time.sleep(0.6)
        key("KEYCODE_DPAD_CENTER")
        wait_resumed(COMPOSE)
        time.sleep(dwell)
        key("KEYCODE_BACK")
        wait_resumed(INBOX)
        time.sleep(1.0)
    time.sleep(settle)
    if pid() != first_pid:
        raise RuntimeError("Messages restarted during the run")
    samples["settled"] = meminfo()
    if dump:
        dumpheap("settled", dump)
    sh("su -c 'kill -10 %s'" % first_pid)
    time.sleep(3.0)
    samples["gc"] = meminfo()
    if dump:
        dumpheap("gc", dump)
    return samples


def stats(xs):
    xs = sorted(xs)
    if len(xs) >= 4:
        q = statistics.quantiles(xs, n=4)
        iqr = "%d-%d" % (round(q[0]), round(q[2]))
    else:
        iqr = "-"
    return "median %7.0f  range %d..%d  IQR %s  n=%d" % (statistics.median(xs), xs[0], xs[-1], iqr, len(xs))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=7)
    ap.add_argument("--convs", type=int, default=5)
    ap.add_argument("--dwell", type=float, default=4.0)
    ap.add_argument("--settle", type=float, default=8.0)
    ap.add_argument("--label", default="")
    ap.add_argument("--json")
    ap.add_argument("--dump", help="also write inbox.hprof, settled.hprof and gc.hprof of the first run here "
                    "(debuggable system: resetprop ro.debuggable 1 + soft restart, see "
                    "conversation_trace.sh; heap_summary.py reads them)")
    a = ap.parse_args()
    sh("svc power stayon true")
    sh("input keyevent KEYCODE_WAKEUP")
    sh("wm dismiss-keyguard")
    runs = []
    for r in range(a.runs):
        try:
            s = run_once(a.convs, a.dwell, a.settle, a.dump if r == 0 else None)
        except (RuntimeError, subprocess.TimeoutExpired) as e:
            print("run %d skipped: %s" % (r + 1, e), flush=True)
            continue
        runs.append(s)
        print("run %d: " % (r + 1) + "; ".join(
            "%s pss %d pd %d java %d native %d gfx %d act %d views %d" % (
                k, v["pss"], v.get("private_dirty", -1), v.get("java_heap", -1),
                v.get("native_heap", -1), v.get("graphics", -1), v.get("activities", -1),
                v.get("views", -1)) for k, v in s.items()), flush=True)
    sh("input keyevent KEYCODE_HOME")
    if not runs:
        sys.exit("no complete runs")
    print("\n%s memory cycle: %d conversations, %d runs (KB; counts for views/activities)"
          % (a.label, a.convs, len(runs)))
    for stage in ("inbox", "settled", "gc"):
        for m in ("pss", "private_dirty", "java_heap", "native_heap", "graphics",
                  "dalvik_alloc", "native_alloc", "activities", "views", "app_contexts"):
            xs = [r[stage][m] for r in runs if m in r[stage]]
            if xs:
                print("  %-8s %-14s %s  %s" % (stage, m, stats(xs), xs))
    for m in ("pss", "private_dirty", "java_heap", "native_heap"):
        xs = [r["gc"][m] - r["inbox"][m] for r in runs if m in r["gc"] and m in r["inbox"]]
        print("  growth   %-14s %s  %s" % (m, stats(xs), xs))
    if a.json:
        with open(a.json, "w") as f:
            json.dump({"label": a.label, "convs": a.convs, "dwell": a.dwell,
                       "settle": a.settle, "runs": runs}, f, indent=1)


if __name__ == "__main__":
    main()
