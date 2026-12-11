#!/usr/bin/env python3
"""Composer typing latency on the phone (docs/fixes/performance/composer-typing.md).

  tools/testing/composer_typing.py [--runs 7] [--text "hello world "] [--gap 150] [--label X]

Open the conversation first with the composer focused (cursor in the text box). Each run types
TEXT with KeyInject (one key every GAP ms, each injected with WAIT_FOR_FINISH), reads
`dumpsys gfxinfo com.android.mms framestats`, then deletes what it typed (untimed), so every run
starts from the same draft. Per key:
  handle_ms  key-down injection until the app finished handling it (IME, edit, TextWatchers)
  frame_ms   key-down injection until the first frame drawn after it completed (key -> pixels)
  main_cpu   CPU time of the app's main thread per key while typing (/proc stat, 10 ms ticks
             summed over the run)
  render_cpu the same for its RenderThread
Prints per-run medians and the median/min/max over runs. Needs push.sh (smsinject.dex). Prints
no message content. The draft text is left as it was.
"""
import argparse, statistics as st, subprocess, sys

APP = "com.android.mms"

def sh(cmd):
    return subprocess.run(["adb", "shell", cmd], capture_output=True, text=True).stdout

def inject(text, gap):
    out = sh("CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyInject '%s' %d" % (text, gap))
    keys = []
    for line in out.splitlines():
        p = line.split()
        if len(p) == 6 and p[0] == "KEY":
            keys.append((int(p[2]), int(p[3]), int(p[4]), int(p[5])))
    return keys

def frames():
    out = sh("dumpsys gfxinfo %s framestats" % APP)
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
        if cols and parts[0] == "0":   # skip flagged (e.g. first) frames
            rows.append(dict(zip(cols, map(int, parts))))
    return rows

def cpu():
    """CPU ns (utime + stime, 10 ms ticks) of the app's main thread and its RenderThread."""
    out = sh("su -c 'p=$(pidof %s); echo PID $p; cat /proc/$p/task/*/stat'" % APP)
    main = render = 0
    pid = None
    for line in out.splitlines():
        if line.startswith("PID "):
            pid = line.split()[1]
            continue
        if "(" not in line or ")" not in line:
            continue
        tid, rest = line.split(" (", 1)
        name, fields = rest.rsplit(") ", 1)
        f = fields.split()
        ns = (int(f[11]) + int(f[12])) * 10000000
        if tid == pid:
            main = ns
        elif name == "RenderThread":
            render = ns
    return main, render

def pct(v, q):
    v = sorted(v)
    return v[min(len(v) - 1, int(round(q * (len(v) - 1))))]

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=7)
    ap.add_argument("--text", default="hello world how are you ")
    ap.add_argument("--gap", type=int, default=150)
    ap.add_argument("--label", default="")
    ap.add_argument("--warmup", type=int, default=1)
    a = ap.parse_args()
    if any(c in a.text for c in "'\\"):
        sys.exit("TEXT must not contain quotes or backslashes")
    erase = "\\b" * len(a.text)
    per_run = []
    for r in range(a.warmup + a.runs):
        sh("dumpsys gfxinfo %s reset" % APP)
        c0 = cpu()
        keys = inject(a.text, a.gap)
        c1 = cpu()
        fr = frames()
        inject(erase, 30)
        if r < a.warmup:
            continue
        handle, k2f = [], []
        for start, down, up in [(k[1], k[2], k[3]) for k in keys]:
            handle.append((down - start) / 1e6)
            nxt = [f for f in fr if f["IntendedVsync"] > start]
            if nxt:
                k2f.append((min(nxt, key=lambda f: f["IntendedVsync"])["FrameCompleted"] - start) / 1e6)
        if not handle:
            sys.exit("no keys injected (is smsinject.dex pushed?)")
        res = dict(handle=st.median(handle), handle90=pct(handle, .9),
                   frame=st.median(k2f) if k2f else float("nan"), frame90=pct(k2f, .9) if k2f else float("nan"),
                   n=len(handle), nf=len(k2f),
                   main_cpu=(c1[0] - c0[0]) / 1e6 / len(handle), render_cpu=(c1[1] - c0[1]) / 1e6 / len(handle))
        per_run.append(res)
        print("run %d: keys %d (framed %d)  handle_ms median %.1f p90 %.1f  frame_ms median %.1f p90 %.1f"
              "  main_cpu_ms/key %.2f  render_cpu_ms/key %.2f" % (
            r - a.warmup + 1, res["n"], res["nf"], res["handle"], res["handle90"], res["frame"], res["frame90"],
            res["main_cpu"], res["render_cpu"]))
    for k in ("handle", "handle90", "frame", "frame90", "main_cpu", "render_cpu"):
        v = [x[k] for x in per_run]
        print("%s %s_ms: median %.1f (min %.1f, max %.1f, %d runs)" % (a.label, k, st.median(v), min(v), max(v), len(v)))

if __name__ == "__main__":
    main()
