#!/usr/bin/env python3
"""Idle wakeups and CPU of Messages (com.android.mms) over fixed idle windows, with no ADB traffic
inside the windows (low perturbation). Run it on each build of an A/B (only BMms differs).

usage: idle_wakeups.py [--mode fg|off|bg] [--windows 5] [--window-s 90] [--settle-s 60]
                       [--label L] [--json OUT] [--procs com.android.mms[,com.android.phone]]
                       [--no-batterystats]
       idle_wakeups.py --compare A.json [A2.json ...] -- B.json [B2.json ...]

Modes (each starts from a force-stopped Messages, launched to the inbox and left there 5 s):
  fg   inbox in front, screen on (svc power stayon true), keypad untouched.
  off  inbox in front, then the screen is turned off (KEYCODE_SLEEP): a closed flip.
  bg   HOME, then the screen off: Messages in the background (process cached/alive).
A root shell script on the phone (/data/local/tmp/wave_idle.sh) sleeps SETTLE s, then takes
WINDOWS+1 snapshots WINDOW s apart: for every thread of each process its name, utime+stime
(10 ms ticks) and voluntary+nonvoluntary context switches (a switch = the thread ran and went
back to sleep, so their sum is the wakeup proxy; the kernel has no schedstat). Shell builtins
only between snapshots. `dumpsys alarm` (and `dumpsys batterystats <pkg>` unless
--no-batterystats) are read at the first and last snapshot only: the app's wakeup alarms and
partial wakelocks over the whole run. The host sends nothing while it runs; hold the phone lock
with `oak adb connect --idle 15m` so it survives the silence. Times use /proc/uptime (includes
suspend), so rates are per minute of wall time. Reads counters and alarm/wakelock tags only, no
message content. Leaves the screen on (stayon) and removes its script and output.
"""
import argparse, json, os, re, statistics, subprocess, sys, time

APP = "com.android.mms"
INBOX = APP + "/.ui.ConversationList"
DEV_SH = "/data/local/tmp/wave_idle.sh"
DEV_OUT = "/data/local/tmp/wave_idle.out"

SAMPLER = r"""
# wave_idle.sh SETTLE WINDOW N BSTATS PKG PID...
settle=$1; win=$2; n=$3; bs=$4; pkg=$5; shift 5
snap() {
  read -r up _ < /proc/uptime
  echo "SNAP $1 $up"
  for p in "$@"; do
    [ -d /proc/$p ] || { echo "GONE $p"; continue; }
    for t in /proc/$p/task/*; do
      tid=${t##*/}; st=; vc=0; nv=0
      read -r st < $t/stat 2>/dev/null
      while read -r k v; do
        case $k in voluntary_ctxt_switches:) vc=$v;; nonvoluntary_ctxt_switches:) nv=$v;; esac
      done < $t/status 2>/dev/null
      echo "T $p $tid $vc $nv $st"
    done
  done
}
dump() {
  echo "ALARM_BEGIN $1"; dumpsys alarm 2>/dev/null | grep -A30 "[: ]$pkg +" ; echo "ALARM_END $1"
  if [ "$bs" = 1 ]; then echo "BS_BEGIN $1"; dumpsys batterystats $pkg 2>/dev/null | grep -iE "wake lock|wakeup alarm|Wakeup reason|  Uid " ; echo "BS_END $1"; fi
}
sleep $settle
dump start
i=0
while [ $i -le $n ]; do
  snap $i "$@"
  [ $i -lt $n ] && sleep $win
  i=$((i+1))
done
dump end
echo DONE
"""


def adb(*a, timeout=120):
    try:
        r = subprocess.run(["adb"] + list(a), capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return ""
    return r.stdout


def sh(cmd, timeout=120):
    return adb("shell", cmd, timeout=timeout)


def su(cmd, timeout=120):
    return sh("su -c '%s'" % cmd, timeout)


def resumed():
    m = re.search(r"(com\.android\.mms/\S+|\S+/\S+)\s", sh("dumpsys activity activities | grep -m1 mResumedActivity"))
    return m.group(1).rstrip("}") if m else None


def pidof(p):
    out = sh("pidof " + p).split()
    return out[0] if out else None


def screen_on():
    sh("input keyevent KEYCODE_WAKEUP")
    sh("svc power stayon true")
    sh("wm dismiss-keyguard")


def prepare(mode, unplug=False):
    screen_on()
    if unplug:
        sh("dumpsys battery unplug")  # battery-powered behavior; `dumpsys battery reset` after
    sh("am force-stop " + APP)
    time.sleep(1.5)
    sh("am start -W -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n " + INBOX)
    end = time.time() + 10
    while time.time() < end and resumed() != INBOX:
        time.sleep(0.3)
    if resumed() != INBOX:
        raise RuntimeError("inbox not resumed: %s" % resumed())
    time.sleep(5)
    if mode == "bg":
        sh("input keyevent KEYCODE_HOME")
        time.sleep(2)
    if mode in ("off", "bg"):
        sh("svc power stayon false")
        sh("input keyevent KEYCODE_SLEEP")


def tick_name(comm):
    n = re.sub(r"^Binder:\d+_\w+$", "Binder", comm)
    n = re.sub(r"[-_:#]?\d+$", "", n)
    return n or comm


def parse(out):
    snaps, alarms, bstats, cur, sect = [], {}, {}, None, None
    for line in out.splitlines():
        if sect:
            if line.startswith(("ALARM_END", "BS_END")):
                sect = None
            else:
                sect[1].append(line)
            continue
        if line.startswith("ALARM_BEGIN"):
            sect = (None, alarms.setdefault(line.split()[1], []))
        elif line.startswith("BS_BEGIN"):
            sect = (None, bstats.setdefault(line.split()[1], []))
        elif line.startswith("SNAP"):
            _, i, up = line.split()[:3]
            cur = {"i": int(i), "up": float(up), "threads": {}, "gone": []}
            snaps.append(cur)
        elif line.startswith("GONE") and cur is not None:
            cur["gone"].append(line.split()[1])
        elif line.startswith("T ") and cur is not None:
            parts = line.split(" ", 5)
            if len(parts) < 6 or ")" not in parts[5]:
                continue
            p, tid, vc, nv, st = parts[1], parts[2], int(parts[3]), int(parts[4]), parts[5]
            comm = st[st.index("(") + 1:st.rindex(")")]
            f = st[st.rindex(")") + 2:].split()
            cur["threads"][(p, tid)] = {"comm": comm, "ctx": vc + nv, "vol": vc, "ticks": int(f[11]) + int(f[12])}
    return snaps, alarms, bstats


def windows(snaps, pids):
    """Per window and process: wakeups (ctx switch delta), CPU ms, per thread-name wakeups."""
    res = []
    for a, b in zip(snaps, snaps[1:]):
        mins = (b["up"] - a["up"]) / 60.0
        w = {"secs": round(b["up"] - a["up"], 1), "procs": {}}
        for p in pids:
            ctx = cpu = 0
            names = {}
            newthreads = 0
            for k, tb in b["threads"].items():
                if k[0] != p:
                    continue
                ta = a["threads"].get(k)
                if ta is None:
                    newthreads += 1
                    ta = {"ctx": 0, "ticks": 0}
                d = tb["ctx"] - ta["ctx"]
                ctx += d
                cpu += (tb["ticks"] - ta["ticks"]) * 10
                if d:
                    n = tick_name(tb["comm"])
                    names[n] = names.get(n, 0) + d
            w["procs"][p] = {"wakeups": ctx, "wakeups_per_min": round(ctx / mins, 2) if mins else None,
                             "cpu_ms": cpu, "cpu_ms_per_min": round(cpu / mins, 1) if mins else None,
                             "new_threads": newthreads, "by_thread": names, "alive": p not in b["gone"]}
        res.append(w)
    return res


def alarm_counts(lines):
    # The package's "Alarm Stats" block: its header ("  u0a52:com.android.mms +1s running, 3
    # wakeups:") and the deeper-indented per-alarm lines under it.
    keep = []
    for i, l in enumerate(lines):
        if i and not l.startswith("    "):
            break
        keep.append(l)
    txt = "\n".join(keep)
    m = re.search(r"(\d+) wakeups?:", txt)
    al = sum(int(x) for x in re.findall(r"(\d+) alarms?,", txt))
    wk = sum(int(x) for x in re.findall(r"(\d+) wakes? ", txt))
    return {"pkg_wakeups": int(m.group(1)) if m else 0, "alarms": al, "alarm_wakes": wk}


def wakelock_counts(lines):
    n = 0
    for x in re.findall(r"Wake lock .*?\((\d+) times?\)", "\n".join(lines)):
        n += int(x)
    return n


def med(xs):
    xs = [x for x in xs if x is not None]
    if not xs:
        return "n=0"
    q = statistics.quantiles(xs, n=4) if len(xs) >= 2 else [xs[0], xs[0], xs[0]]
    return "median %.2f range %.2f..%.2f IQR %.2f..%.2f n=%d" % (
        statistics.median(xs), min(xs), max(xs), q[0], q[2], len(xs))


def run(a):
    if a.mode == "fg":
        pass
    prepare(a.mode, a.unplug)
    names = a.procs.split(",")
    pids = []
    for n in names:
        p = pidof(n)
        if not p:
            raise RuntimeError("no process " + n)
        pids.append(p)
    with open("/tmp/wave_idle.sh", "w") as f:
        f.write(SAMPLER)
    adb("push", "/tmp/wave_idle.sh", DEV_SH)
    os.remove("/tmp/wave_idle.sh")
    su("rm -f %s; nohup sh %s %d %d %d %d %s %s > %s 2>&1 &" % (
        DEV_OUT, DEV_SH, a.settle_s, a.window_s, a.windows, 0 if a.no_batterystats else 1, APP,
        " ".join(pids), DEV_OUT))
    total = a.settle_s + a.windows * a.window_s
    t0 = time.time()
    print("sampler started, pids %s; silent for %d s" % (" ".join(pids), total), flush=True)
    time.sleep(total + 15)
    if a.mode != "fg":
        sh("input keyevent KEYCODE_WAKEUP")  # the sampler is done; its counters are final
    while True:
        out = su("cat %s" % DEV_OUT)
        if "DONE" in out:
            break
        if time.time() - t0 > total * 3 + 120:
            raise RuntimeError("sampler did not finish")
        time.sleep(20)
    su("rm -f %s %s" % (DEV_OUT, DEV_SH))
    top = resumed()
    screen_on()
    if a.unplug:
        sh("dumpsys battery reset")
    snaps, alarms, bstats = parse(out)
    ws = windows(snaps, pids)
    al = {k: alarm_counts(v) for k, v in alarms.items()}
    wl = {k: wakelock_counts(v) for k, v in bstats.items()}
    res = {"label": a.label, "mode": a.mode, "settle_s": a.settle_s, "window_s": a.window_s,
           "pids": dict(zip(names, pids)), "windows": ws, "alarms": al, "wakelocks": wl,
           "alarm_raw": alarms, "resumed_at_end": top, "same_pid": pidof(names[0]) == pids[0]}
    return res


def summarize(res):
    print("== %s mode=%s windows=%d x %ds settle %ds" % (res["label"], res["mode"], len(res["windows"]),
                                                        res["window_s"], res["settle_s"]))
    for n, p in res["pids"].items():
        ws = [w["procs"][p] for w in res["windows"]]
        print("  %s per window (wakeups, cpu ms): %s" % (n, " ".join("%d/%d" % (w["wakeups"], w["cpu_ms"]) for w in ws)))
        print("  %s wakeups/min: %s" % (n, med([w["wakeups_per_min"] for w in ws])))
        print("  %s cpu ms/min:  %s" % (n, med([w["cpu_ms_per_min"] for w in ws])))
        tot = {}
        for w in ws:
            for k, v in w["by_thread"].items():
                tot[k] = tot.get(k, 0) + v
        mins = sum(w["secs"] for w in res["windows"]) / 60.0
        top = sorted(tot.items(), key=lambda kv: -kv[1])[:8]
        print("  %s top threads (wakeups/min): %s" % (n, ", ".join("%s %.1f" % (k, v / mins) for k, v in top)))
    for k in ("start", "end"):
        if k in res["alarms"]:
            print("  alarms %s: %s  wakelocks(times) %s" % (k, res["alarms"][k], res["wakelocks"].get(k)))
    if "start" in res["alarms"] and "end" in res["alarms"]:
        s, e = res["alarms"]["start"], res["alarms"]["end"]
        print("  over the run: pkg wakeups +%d, alarms +%d" % (e["pkg_wakeups"] - s["pkg_wakeups"], e["alarms"] - s["alarms"]))
    print("  same pid at end: %s, resumed at end: %s" % (res["same_pid"], res["resumed_at_end"]))


def compare(a_files, b_files):
    def pool(files):
        out = {"wakeups_per_min": [], "cpu_ms_per_min": []}
        for f in files:
            r = json.load(open(f))
            p = r["pids"][APP]
            for w in r["windows"]:
                for k in out:
                    out[k].append(w["procs"][p][k])
        return out
    A, B = pool(a_files), pool(b_files)
    import random
    rnd = random.Random(1)
    for k in A:
        a, b = A[k], B[k]
        diffs = sorted(statistics.median(rnd.choices(b, k=len(b))) - statistics.median(rnd.choices(a, k=len(a)))
                       for _ in range(2000))
        lo, hi = diffs[50], diffs[1949]
        print("%s  A %s\n%s  B %s\n%s  B-A median %.2f, 95%% bootstrap %.2f..%.2f" % (
            k, med(a), " " * len(k), med(b), " " * len(k), statistics.median(b) - statistics.median(a), lo, hi))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--mode", default="fg", choices=["fg", "off", "bg"])
    ap.add_argument("--windows", type=int, default=5)
    ap.add_argument("--window-s", type=int, default=90)
    ap.add_argument("--settle-s", type=int, default=60)
    ap.add_argument("--label", default="")
    ap.add_argument("--json")
    ap.add_argument("--procs", default=APP)
    ap.add_argument("--no-batterystats", action="store_true")
    ap.add_argument("--unplug", action="store_true", help="simulate battery power during the run")
    ap.add_argument("--compare", nargs="+")
    a = ap.parse_args()
    if a.compare:
        if "--" not in a.compare:
            sys.exit("--compare A.json ... -- B.json ...")
        i = a.compare.index("--")
        compare(a.compare[:i], a.compare[i + 1:])
        return
    res = run(a)
    summarize(res)
    if a.json:
        with open(a.json, "w") as f:
            json.dump(res, f, indent=1)


if __name__ == "__main__":
    main()
