#!/usr/bin/env python3
"""tools/testing/sms_burst_frames.py: what an incoming SMS burst costs the user's foreground UI.

  sms_burst_frames.py [--runs 7] [--targets inbox,settings] [--burst 10] [--gap 200]
                      [--keys 12] [--keygap 120] [--from +15550079] [--label L] [--out F.json]
                      [--control] [--cleanup]
  sms_burst_frames.py --compare A.json... -- B.json...

Per run: the target is put in front (inbox = Messages' ConversationList, settings = the Settings
list, another app), its frame stats are reset, then KeyInject presses DPAD down/up KEYS times each
(KEYGAP ms apart; WAIT_FOR_FINISH, so each key's time is until the app has handled it) while
SmsInject delivers a burst of BURST SMS GAP ms apart from the fixture sender, starting 300 ms after
the first key. Recorded per run:
  key_ms      per key: injection to the app having handled KEY_DOWN (input dispatch + handling)
  frame_ms    per frame (framestats, flags 0): IntendedVsync to FrameCompleted
  slow        frames over 33 ms (two 60 Hz vsyncs); gfx: gfxinfo's janky count and percentiles
Checks: all BURST SMS stored exactly once and in order; no FATAL/ANR for com.android.mms.
--control adds a run with no burst per run (same keys) to show what the burst itself costs.
Only the fixture sender's rows are touched; --cleanup deletes them (via sms_latency.py --cleanup).
--compare pools runs of each arm (e.g. A1+A2 vs B1+B2 of an ABBA session) and prints medians,
p90, slow-frame share and B-A of the per-run p90 with a bootstrap 95% interval.
Needs ANDROID_SERIAL, root, tools/testing/push.sh, screen on and unlocked.
"""
import argparse, json, os, random, re, shlex, statistics, subprocess, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sms_latency as L  # noqa: E402

PKG = "com.android.mms"
TARGETS = {
    "inbox": (PKG, f"am start -W -f 0x10008000 -n {PKG}/.ui.ConversationList"),
    "settings": ("com.android.settings", "am start -W -f 0x10008000 -a android.settings.SETTINGS"),
}


def framestats(pkg):
    out = L.adb("shell", f"dumpsys gfxinfo {pkg} framestats")
    rows, cols, on = [], None, False
    for line in out.splitlines():
        line = line.strip()
        if line == "---PROFILEDATA---":
            on = not on
            continue
        if not on or not line:
            continue
        parts = line.rstrip(",").split(",")
        if parts[0] == "Flags":
            cols = parts
            continue
        if cols and parts[0] == "0":
            try:
                rows.append(dict(zip(cols, map(int, parts))))
            except ValueError:
                pass
    gfx = {}
    for key, pat in (("total", r"Total frames rendered: (\d+)"), ("janky", r"Janky frames: (\d+)"),
                     ("p50", r"50th percentile: (\d+)ms"), ("p90", r"90th percentile: (\d+)ms"),
                     ("p99", r"99th percentile: (\d+)ms")):
        m = re.search(pat, out)
        if m:
            gfx[key] = int(m.group(1))
    return rows, gfx


def device_ms():
    return float(L.adb("shell", "date +%s.%N").strip()) * 1000


def fatal_since(t0):
    return sum(1 for t, _, m in L.logs() if t >= t0 and ("FATAL EXCEPTION" in m or f"ANR in {PKG}" in m))


def one_run(target, sender, token, a, burst):
    pkg, start = TARGETS[target]
    L.su(start)
    time.sleep(1.5)
    L.adb("shell", f"dumpsys gfxinfo {pkg} reset")
    keys = "\\D\\U" * (a.keys // 2)
    inj = None
    kp = subprocess.Popen(["adb", "shell", "CLASSPATH=/data/local/tmp/smsinject.dex app_process "
                           f"/system/bin KeyInject '{keys}' {a.keygap}"],
                          stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
    if burst:
        time.sleep(0.3)
        inj = subprocess.Popen(["adb", "shell", "su -c " + shlex.quote(
            f"CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SmsInject {sender} "
            f"{shlex.quote(token)} {a.burst} {a.gap}")],
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    out, _ = kp.communicate(timeout=120)
    if inj:
        inj.wait(timeout=120)
    time.sleep(2.5)  # let the last receives and list refreshes draw
    rows, gfx = framestats(pkg)
    ks = []
    for line in out.splitlines():
        p = line.split()
        if len(p) == 6 and p[0] == "KEY":
            ks.append((int(p[3]), int(p[4])))
    first_key = ks[0][0] if ks else 0
    frames = [(r["FrameCompleted"] - r["IntendedVsync"]) / 1e6 for r in rows
              if r.get("FrameCompleted", 0) > 0 and r.get("IntendedVsync", 0) >= first_key]
    r = {"target": target, "burst": burst, "keys": len(ks),
         "key_ms": [round((e - s) / 1e6, 2) for s, e in ks],
         "frame_ms": [round(f, 2) for f in frames], "slow": sum(1 for f in frames if f > 33.4),
         "gfx": gfx, "ok": len(ks) == a.keys}
    if burst:
        got = L.query(f"address='{sender}' AND body LIKE {shlex.quote(token + '%')}", "_id:body:date")
        bodies = [g.get("body") for g in got]
        r["stored"] = len(got)
        # SmsInject numbers burst bodies "<token> #<n>": each stored once, in delivery order.
        r["ok"] = r["ok"] and bodies == [f"{token} #{n}" for n in range(1, a.burst + 1)]
        L.mark_seen(sender)
    return r


def pct(v, q):
    v = sorted(v)
    return v[min(len(v) - 1, int(round(q * (len(v) - 1))))] if v else None


def summary(runs):
    keys = [k for r in runs for k in r["key_ms"]]
    fr = [f for r in runs for f in r["frame_ms"]]
    return {"runs": len(runs), "key_med": pct(keys, .5), "key_p90": pct(keys, .9), "key_max": max(keys, default=None),
            "frame_med": pct(fr, .5), "frame_p90": pct(fr, .9), "frame_p99": pct(fr, .99),
            "frames": len(fr), "slow_pct": round(100.0 * sum(r["slow"] for r in runs) / max(1, len(fr)), 1),
            "run_key_p90": [pct(r["key_ms"], .9) for r in runs],
            "run_frame_p90": [pct(r["frame_ms"], .9) for r in runs if r["frame_ms"]]}


def boot_ci(a, b, n=4000):
    rnd = random.Random(7)
    d = []
    for _ in range(n):
        d.append(statistics.median(rnd.choices(b, k=len(b))) - statistics.median(rnd.choices(a, k=len(a))))
    d.sort()
    return round(statistics.median(b) - statistics.median(a), 1), round(d[int(.025 * n)], 1), round(d[int(.975 * n)], 1)


def compare(argv):
    i = argv.index("--")
    arms = {"A": argv[:i], "B": argv[i + 1:]}
    data = {k: [r for f in v for r in json.load(open(f))["runs"]] for k, v in arms.items()}
    for target in sorted({r["target"] for v in data.values() for r in v}):
        for burst in (True, False):
            sa = [r for r in data["A"] if r["target"] == target and bool(r["burst"]) == burst]
            sb = [r for r in data["B"] if r["target"] == target and bool(r["burst"]) == burst]
            if not sa or not sb:
                continue
            A, B = summary(sa), summary(sb)
            tag = f"{target} {'burst' if burst else 'quiet'}"
            for k in ("key_med", "key_p90", "key_max", "frame_med", "frame_p90", "frame_p99", "slow_pct", "frames"):
                print(f"{tag:16} {k:10} A {A[k]!s:>7}  B {B[k]!s:>7}")
            for k in ("run_key_p90", "run_frame_p90"):
                if A[k] and B[k]:
                    print(f"{tag:16} {k:14} B-A of per-run medians {boot_ci(A[k], B[k])} (n={len(A[k])}/{len(B[k])})")
            bad = [r for r in sa + sb if not r["ok"]]
            print(f"{tag:16} checks: {'OK' if not bad else f'{len(bad)} runs FAILED'}")


def main():
    if "--compare" in sys.argv:
        argv = sys.argv[sys.argv.index("--compare") + 1:]
        return compare(argv)
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=7)
    ap.add_argument("--targets", default="inbox,settings")
    ap.add_argument("--burst", type=int, default=10)
    ap.add_argument("--gap", type=int, default=200)
    ap.add_argument("--keys", type=int, default=12)
    ap.add_argument("--keygap", type=int, default=120)
    ap.add_argument("--from", dest="sender", default="+15550079")
    ap.add_argument("--label", default="")
    ap.add_argument("--out")
    ap.add_argument("--control", action="store_true")
    ap.add_argument("--cleanup", action="store_true")
    a = ap.parse_args()
    if a.cleanup:
        here = os.path.dirname(os.path.abspath(__file__))
        return subprocess.run([sys.executable, f"{here}/sms_latency.py", "--cleanup", "--from", a.sender]).returncode
    L.adb("shell", "input keyevent KEYCODE_WAKEUP")
    t0 = device_ms()
    runs = []
    tag = f"{a.label or 'x'}{int(time.time()) % 100000}"
    for target in a.targets.split(","):
        for i in range(a.runs + 1):  # run 0 is a warm-up, not counted
            r = one_run(target, a.sender, f"fg {tag} {target} {i}", a, True)
            if a.control:
                c = one_run(target, a.sender, "", a, False)
            if i == 0:
                continue
            runs.append(r)
            print(json.dumps({k: r[k] for k in ("target", "keys", "slow", "gfx", "ok")} | {
                "key_med": pct(r["key_ms"], .5), "frame_p90": pct(r["frame_ms"], .9), "stored": r.get("stored")}))
            if a.control:
                runs.append(c)
    L.su(f"input keyevent KEYCODE_HOME")
    fatal = fatal_since(t0)
    res = {"label": a.label, "runs": runs, "fatal_anr": fatal, "args": vars(a)}
    if a.out:
        json.dump(res, open(a.out, "w"))
    for target in a.targets.split(","):
        s = summary([r for r in runs if r["target"] == target and r["burst"]])
        print(f"{a.label} {target}: key med {s['key_med']} p90 {s['key_p90']} ms, frame p90 {s['frame_p90']} "
              f"ms, slow {s['slow_pct']}% of {s['frames']}")
    bad = [r for r in runs if not r["ok"]]
    print(f"{a.label} checks: {'OK' if not bad and not fatal else f'{len(bad)} failed runs, {fatal} FATAL/ANR'}")
    return 1 if bad or fatal else 0


if __name__ == "__main__":
    sys.exit(main())
