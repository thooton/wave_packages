#!/usr/bin/env python3
"""Repeatable cold/warm inbox launch benchmark (launcher intent -> ConversationList).

usage: inbox_launch_bench.py [--runs N] [--modes cold,warm] [--settle S] [--label TEXT]
                            [--samples FILE] [--round N] [--matched]

cold: force-stop Messages, then launch (new process).
warm: the process stays alive; the inbox activity was finished with BACK, then launch again
      (new activity in an existing process, the usual "open Messages again" case).

Per run it records, from the ActivityManager START line:
  displayed   ActivityManager "Displayed" (first frame of the inbox window)
  rows        WaveLaunch inbox_rows: first nonempty list layout (pre-draw)
  cursor      WaveLaunch inbox_cursor: primary inbox cursor delivered
  app_ready   WaveLaunch app_ready (cold only): MmsApp.onCreate finished
and prints the median, min, max and IQR per mode. --samples appends one JSON line per valid
run ({"label", "mode", "round", marks...}) so several sessions can be pooled (inbox_launch_ab.sh,
inbox_launch_compare.py). --matched redoes left-out runs so each mode gets --runs valid samples.
The screen must be on and unlocked.
Needs adb on PATH (ANDROID_SERIAL selects the device). Only log tags and timings are read;
no names, numbers or message text. Restores the log.tag properties on exit.
"""
import argparse, json, re, statistics, subprocess, sys, time

APP = "com.android.mms"
CMP = APP + "/.ui.ConversationList"
TAGS = ("WaveLaunch",)


def adb(*args, check=True):
    r = subprocess.run(["adb", *args], capture_output=True, text=True, timeout=60)
    if check and r.returncode:
        raise SystemExit("adb %s failed: %s" % (" ".join(args), r.stderr.strip()))
    return r.stdout


def sh(cmd):
    return adb("shell", cmd)


def unlocked():
    return "isStatusBarKeyguard=false" in sh("dumpsys window policy")


def device_time():
    # ADB shell's calendar clock can be UTC while logcat parses calendar timestamps
    # in device-local time. A fractional Unix timestamp has no timezone ambiguity.
    return sh('date +%s').strip() + '.000'


def launch():
    return sh("am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n " + CMP)


def collect(after):
    out = adb("logcat", "-v", "epoch", "-d", "-T", after, "-s",
              "WaveLaunch:D", "ActivityManager:I", "*:S")
    start = None
    marks = {}
    for line in out.splitlines():
        m = re.match(r"\s*(\d+\.\d+)", line)
        if not m:
            continue
        now = float(m.group(1))
        if "START u0" in line and "cmp=" + CMP in line:
            start, marks = now, {}
            continue
        if start is None:
            continue
        if "WaveLaunch: " in line:
            marks.setdefault(line.split("WaveLaunch: ", 1)[1].strip(), now)
        elif "Displayed " + CMP in line:
            marks.setdefault("displayed", now)
    if start is None:
        return None
    return {k: (v - start) * 1000.0 for k, v in marks.items()}


def run_once(mode, settle):
    if mode == "cold":
        sh("am force-stop " + APP)
        time.sleep(1.5)
    else:
        # Make sure a process exists, then finish the activity so the next start creates it anew.
        if not sh("pidof " + APP).strip():
            launch()
            time.sleep(settle)
        sh("input keyevent KEYCODE_BACK")
        # Wait until the inbox activity record is gone, so the launch creates a new activity.
        for _ in range(10):
            time.sleep(0.5)
            if "ConversationList" not in sh("dumpsys activity activities | grep 'Hist #'"):
                break
        time.sleep(0.5)
    after = device_time()
    am = launch()
    time.sleep(settle)
    marks = collect(after) or {}
    t = re.search(r"TotalTime: (\d+)", am)
    if t:
        marks["am_total"] = float(t.group(1))
    # A launch that didn't create the activity (no inbox_start) or, for cold, didn't start the
    # process (no app_start) measured something else: mark it so it's left out of the stats.
    if "inbox_start" not in marks or (mode == "cold") != ("app_start" in marks):
        marks["invalid"] = 1.0
    return marks


def summary(values):
    v = sorted(values)
    if not v:
        return "n=0"
    q = statistics.quantiles(v, n=4) if len(v) >= 4 else [v[0], statistics.median(v), v[-1]]
    return "n=%d median=%.0f min=%.0f max=%.0f iqr=%.0f-%.0f" % (
        len(v), statistics.median(v), v[0], v[-1], q[0], q[2])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=10)
    ap.add_argument("--modes", default="cold,warm")
    ap.add_argument("--settle", type=float, default=2.5)
    ap.add_argument("--label", default="")
    ap.add_argument("--samples", default="")
    ap.add_argument("--round", type=int, default=0)
    ap.add_argument("--matched", action="store_true")
    a = ap.parse_args()
    for tag in TAGS:
        sh("setprop log.tag.%s DEBUG" % tag)
    try:
        sh("svc power stayon true")
        sh("input keyevent KEYCODE_WAKEUP")
        sh("wm dismiss-keyguard")
        time.sleep(1)
        if not unlocked():
            sys.exit("Handset locked; unlock before measuring")
        results = {}
        for mode in a.modes.split(","):
            # One discarded run per mode so the first sample isn't the first launch after a change.
            run_once(mode, a.settle)
            rs = []
            # --matched: redo left-out runs (up to as many again) so every mode has --runs valid
            # samples and A/B arms compare equal counts.
            tries = a.runs * 2 if a.matched else a.runs
            for i in range(tries):
                if a.matched and sum(1 for r in rs if "invalid" not in r) >= a.runs:
                    break
                m = run_once(mode, a.settle)
                rs.append(m)
                print("%s %s run %d: %s" % (a.label, mode, i + 1,
                      " ".join("%s=%.0f" % (k, v) for k, v in sorted(m.items(), key=lambda x: x[1]))),
                      flush=True)
            results[mode] = rs
            if a.samples:
                with open(a.samples, "a") as f:
                    for r in rs:
                        if "invalid" not in r:
                            f.write(json.dumps(dict(r, label=a.label, mode=mode, round=a.round)) + "\n")
        print()
        for mode, rs in results.items():
            bad = sum(1 for r in rs if "invalid" in r)
            if bad:
                print("%s %s %d run(s) left out (activity not recreated / wrong start kind)" % (a.label, mode, bad))
            for key in ("am_total", "displayed", "inbox_cursor", "inbox_rows", "app_ready"):
                vals = [r[key] for r in rs if key in r and "invalid" not in r]
                if vals:
                    print("%s %s %-12s %s" % (a.label, mode, key, summary(vals)))
    finally:
        for tag in TAGS:
            sh('setprop log.tag.%s ""' % tag)
        sh("svc power stayon false")


if __name__ == "__main__":
    main()
