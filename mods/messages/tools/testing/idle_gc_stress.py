#!/usr/bin/env python3
"""Does an idle GC after closing conversations (WaveIdleGc) ever run during user work, or on
every quick cycle, and what does it cost? Run it on each build (A/B: only BMms differs).

usage: idle_gc_stress.py [--label TEXT] [--json OUT] [--trials N] [--skip SCENARIO,...]

Scenarios (each trial starts from a stopped Messages: launch the inbox, wait 8 s):
  scroll   open the top conversation 3 s, BACK, wait T s (T cycles through OFFSETS, around the
           3 s quiet deadline), then scroll the inbox (8 x DPAD_DOWN, 8 x DPAD_UP) and wait 6 s.
           Reports GCs (explicit / logged) whose run overlaps the scroll, and gfxinfo janky frames.
  reopen   open the top conversation 3 s, BACK, wait T s, reopen it and type 10 keys and erase
           them (KeyInject, no draft left), BACK, wait 6 s. Reports GCs overlapping reopen+typing.
  quick    10 open (2 s) / BACK / 1 s inbox cycles, then 6 s: idle GCs per cycle.
  paced    8 open (2 s) / BACK / 4.5 s inbox cycles, then 6 s: idle GCs per cycle (rate limit).
  idle     open 3 s, BACK, then 30 s in the inbox: app CPU ms and thread context switches
           (wakeup proxy) over those 30 s.
GC lines come from ART's own log (explicit GCs are always logged, others only when slow): cause,
pause and total time. WaveIdleGc's own line needs log.tag.WavePerf DEBUG (set here, reset at the end).
Needs adb (ANDROID_SERIAL), root, the screen on, and push.sh's smsinject.dex for `reopen`.
Reads only timings, counters and log lines of the app process; no message content.
"""
import argparse, json, re, statistics, subprocess, time

APP = "com.android.mms"
INBOX = APP + "/.ui.ConversationList"
COMPOSE = APP + "/.ui.ComposeMessageActivity"
OFFSETS = [2.0, 2.6, 2.9, 3.1, 3.4]
DX = "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin"


def sh(cmd, timeout=120):
    r = subprocess.run(["adb", "shell", cmd], capture_output=True, text=True, timeout=timeout)
    return r.stdout


def su(cmd, timeout=120):
    return sh("su -c '%s'" % cmd, timeout)


def resumed():
    m = re.search(r"(com\.android\.mms/\S+)", sh("dumpsys activity activities | grep -m1 mResumedActivity"))
    return m.group(1).rstrip("}") if m else None


def wait_resumed(cmp, secs=8.0):
    end = time.time() + secs
    while time.time() < end:
        if resumed() == cmp:
            return
        time.sleep(0.25)
    raise RuntimeError("expected %s resumed, got %s" % (cmp, resumed()))


def pid():
    return sh("pidof " + APP).strip().split(" ")[0]


def fresh():
    sh("am force-stop " + APP)
    time.sleep(1.5)
    sh("am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n " + INBOX)
    wait_resumed(INBOX)
    time.sleep(8)
    for _ in range(3):
        sh("input keyevent KEYCODE_DPAD_UP")
    sh("logcat -c")
    return pid()


def open_top(dwell):
    sh("input keyevent KEYCODE_DPAD_CENTER")
    wait_resumed(COMPOSE)
    time.sleep(dwell)


def device_script(body):
    """Run a /system/bin/sh script on the phone (marks with log -t WaveStress, one clock)."""
    with open("/tmp/wave_stress.sh", "w") as f:
        f.write(body + "\n")
    subprocess.run(["adb", "push", "/tmp/wave_stress.sh", "/data/local/tmp/wave_stress.sh"],
                   capture_output=True, timeout=60)
    out = sh("sh /data/local/tmp/wave_stress.sh", timeout=180)
    sh("rm -f /data/local/tmp/wave_stress.sh")
    return out


UNIT = {"s": 1000.0, "ms": 1.0, "us": 0.001}
LINE_RE = re.compile(r"^\s*(\d+\.\d+)\s+(\d+)\s+\d+\s+[VDIWEF]\s+([^:]*?)\s*:\s?(.*)$")
GC_RE = re.compile(r"(\w+) (?:\w+ )*?(?:concurrent copying|mark sweep|marksweep|semispace)[^:]*GC freed .*?"
                   r"paused ([\d.]+)(ms|us|s)(?:,([\d.]+)(ms|us|s))? total ([\d.]+)(ms|us|s)", re.I)


def logs(p):
    """(epoch_s, kind, data) for the app's GC lines, WaveIdleGc lines and WaveStress marks."""
    ev = []
    for line in sh("logcat -d -v epoch", timeout=120).splitlines():
        # "<epoch> <pid> <tid> <level> <tag>: <message>" (the tag is its own field)
        m = LINE_RE.match(line)
        if not m:
            continue
        t = float(m.group(1))
        lpid, tag, msg = m.group(2), m.group(3).strip(), m.group(4)
        if tag == "WaveStress":
            ev.append((t, "mark", msg.strip()))
        elif lpid == p and "idle gc" in msg:
            ev.append((t, "idle", msg.strip()))
        elif lpid == p:
            m = GC_RE.search(msg)
            if m:
                pause = float(m.group(2)) * UNIT[m.group(3)]
                if m.group(4):
                    pause += float(m.group(4)) * UNIT[m.group(5)]
                total = float(m.group(6)) * UNIT[m.group(7)]
                ev.append((t, "gc", {"cause": m.group(1), "pause_ms": round(pause, 2),
                                     "total_ms": round(total, 1), "start": t - total / 1000.0}))
    return ev


def overlap(ev, a, b, slack=0.2):
    """GCs whose [start, end] overlaps marks a..b (+slack)."""
    marks = {d: t for t, k, d in ev if k == "mark"}
    if a not in marks or b not in marks:
        return None
    lo, hi = marks[a], marks[b] + slack
    return [d for t, k, d in ev if k == "gc" and d["start"] <= hi and t >= lo]


def janky():
    out = sh("dumpsys gfxinfo " + APP)
    m = re.search(r"Janky frames: (\d+)", out)
    n = re.search(r"Total frames rendered: (\d+)", out)
    return (int(m.group(1)) if m else -1, int(n.group(1)) if n else -1)


def cpu(p):
    st = su("cat /proc/%s/stat" % p).split(")")[-1].split()
    ticks = int(st[11]) + int(st[12])
    cs = su("cat /proc/%s/task/*/status | grep ctxt_switches" % p)
    return ticks * 10, sum(int(x) for x in re.findall(r"(\d+)\s*$", cs, re.M))


def scroll_trial(off):
    p = fresh()
    open_top(3)
    sh("dumpsys gfxinfo %s reset >/dev/null" % APP)
    keys = " ".join(["input keyevent 20;"] * 8 + ["input keyevent 19;"] * 8)
    device_script("input keyevent 4; log -t WaveStress back; sleep %s; log -t WaveStress work_start; %s "
                  "log -t WaveStress work_end; sleep 6; log -t WaveStress done" % (off, keys))
    j = janky()
    ev = logs(p)
    return {"offset": off, "overlap": overlap(ev, "work_start", "work_end"), "janky": j[0],
            "frames": j[1], "gcs": [d for t, k, d in ev if k == "gc"],
            "idle": [d for t, k, d in ev if k == "idle"], "same_pid": pid() == p}


def reopen_trial(off):
    p = fresh()
    open_top(3)
    device_script("input keyevent 4; log -t WaveStress back; sleep %s; log -t WaveStress work_start; "
                  "input keyevent 23; sleep 1.5; %s KeyInject 'wavetest12\\b\\b\\b\\b\\b\\b\\b\\b\\b\\b' 150 >/dev/null; "
                  "log -t WaveStress work_end; input keyevent 4; sleep 6; log -t WaveStress done" % (off, DX))
    ev = logs(p)
    return {"offset": off, "overlap": overlap(ev, "work_start", "work_end"),
            "gcs": [d for t, k, d in ev if k == "gc"], "idle": [d for t, k, d in ev if k == "idle"],
            "same_pid": pid() == p}


def cycles(n, dwell, inbox):
    p = fresh()
    c0 = cpu(p)
    for _ in range(n):
        open_top(dwell)
        sh("input keyevent KEYCODE_BACK")
        wait_resumed(INBOX)
        time.sleep(inbox)
    time.sleep(6)
    c1 = cpu(p)
    ev = logs(p)
    idle = [d for t, k, d in ev if k == "idle" and d.startswith("idle gc after")]
    return {"cycles": n, "inbox_s": inbox, "idle_gcs": len(idle),
            "explicit": sum(1 for t, k, d in ev if k == "gc" and d["cause"].lower() == "explicit"),
            "logged_gcs": [d for t, k, d in ev if k == "gc"], "idle": [d for t, k, d in ev if k == "idle"],
            "cpu_ms": c1[0] - c0[0], "ctx": c1[1] - c0[1], "same_pid": pid() == p}


def idle_trial():
    p = fresh()
    open_top(3)
    sh("input keyevent KEYCODE_BACK")
    wait_resumed(INBOX)
    c0 = cpu(p)
    time.sleep(30)
    c1 = cpu(p)
    ev = logs(p)
    return {"cpu_ms": c1[0] - c0[0], "ctx": c1[1] - c0[1],
            "gcs": [d for t, k, d in ev if k == "gc"], "idle": [d for t, k, d in ev if k == "idle"],
            "same_pid": pid() == p}


def med(xs):
    return "median %s range %s..%s n=%d" % (statistics.median(xs), min(xs), max(xs), len(xs)) if xs else "n=0"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--label", default="")
    ap.add_argument("--json")
    ap.add_argument("--trials", type=int, default=10, help="scroll trials (reopen/idle use half)")
    ap.add_argument("--skip", default="")
    a = ap.parse_args()
    skip = set(a.skip.split(","))
    sh("svc power stayon true")
    sh("input keyevent KEYCODE_WAKEUP")
    sh("wm dismiss-keyguard")
    sh("setprop log.tag.WavePerf DEBUG")
    res = {"label": a.label}
    try:
        if "scroll" not in skip:
            res["scroll"] = [scroll_trial(OFFSETS[i % len(OFFSETS)]) for i in range(a.trials)]
        if "reopen" not in skip:
            res["reopen"] = [reopen_trial(OFFSETS[i % len(OFFSETS)]) for i in range(max(5, a.trials // 2))]
        if "quick" not in skip:
            res["quick"] = cycles(10, 2, 1.0)
        if "paced" not in skip:
            res["paced"] = cycles(8, 2, 4.5)
        if "idle" not in skip:
            res["idle"] = [idle_trial() for _ in range(5)]
    finally:
        sh("setprop log.tag.WavePerf \"\"")
        sh("svc power stayon false")
        sh("input keyevent KEYCODE_HOME")
        if a.json:
            with open(a.json, "w") as f:
                json.dump(res, f, indent=1)
    print("%s idle-GC stress" % a.label)
    for name in ("scroll", "reopen"):
        if name in res:
            tr = res[name]
            ov = [len(t["overlap"]) for t in tr if t["overlap"] is not None]
            print("  %-6s trials %d, GCs overlapping the work: %d (per trial %s); idle gc lines %d" % (
                name, len(tr), sum(ov), ov, sum(len(t["idle"]) for t in tr)))
            if name == "scroll":
                print("         janky frames %s" % med([t["janky"] for t in tr]))
            for t in tr:
                print("         T=%.1f overlap=%s idle=%s" % (t["offset"], t["overlap"], t["idle"]))
    for name in ("quick", "paced"):
        if name in res:
            r = res[name]
            print("  %-6s %d cycles (%.1f s inbox): idle GCs %d, explicit GC lines %d, cpu %d ms, ctx %d; %s" % (
                name, r["cycles"], r["inbox_s"], r["idle_gcs"], r["explicit"], r["cpu_ms"], r["ctx"], r["idle"]))
    if "idle" in res:
        tr = res["idle"]
        print("  idle   30 s after a close: cpu ms %s; ctx switches %s" % (
            med([t["cpu_ms"] for t in tr]), med([t["ctx"] for t in tr])))
        pauses = [g["pause_ms"] for t in tr for g in t["gcs"] if g["cause"].lower() == "explicit"]
        totals = [g["total_ms"] for t in tr for g in t["gcs"] if g["cause"].lower() == "explicit"]
        print("         explicit GC pause ms %s; total ms %s" % (med(pauses), med(totals)))


if __name__ == "__main__":
    main()
