#!/usr/bin/env python3
"""Per-thread CPU use and run-queue waits during a cold inbox launch, from a kernel sched trace
taken by inbox_sched.sh (ftrace sched_switch/sched_wakeup/task_newtask/task_rename).

usage: inbox_sched.py TRACE.txt PS_BEFORE.txt [--window MS] [--top N]

The window starts at the first event of the new com.android.mms process (zygote fork) and lasts
--window ms (default 900, about the cold Displayed time). For each Messages thread it prints the
ms it ran and the ms it was runnable but waiting for a core ("wait"); then the busiest threads of
other processes. Thread names only; no message data is in a sched trace.
"""
import argparse, collections, re, sys

LINE = re.compile(r"^\s*(.+?)-(\d+)\s+(?:\(\s*[\d-]+\)\s+)?\[(\d+)\]\s+(?:\S{4,5}\s+)?([\d.]+):\s+(\w+):\s+(.*)$")
SWITCH = re.compile(r"prev_comm=(.*?) prev_pid=(\d+) prev_prio=(\d+) prev_state=(\S+) ==> next_comm=(.*?) next_pid=(\d+) next_prio=(\d+)")
WAKE = re.compile(r"comm=(.*?) pid=(\d+) prio=(\d+)")
NEWTASK = re.compile(r"pid=(\d+) comm=(.*?) clone_flags=([0-9a-fx]+)")
RENAME = re.compile(r"pid=(\d+) oldcomm=(.*?) newcomm=(.*?) oom_score_adj")
CLONE_THREAD = 0x10000


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("trace")
    ap.add_argument("ps")
    ap.add_argument("--window", type=float, default=900.0)
    ap.add_argument("--top", type=int, default=10)
    a = ap.parse_args()

    tgid, pname = {}, {}
    for l in open(a.ps, errors="replace"):
        f = l.split()
        # toybox ps -A -T: USER PID TID PPID VSZ RSS WCHAN ADDR S CMD
        if len(f) >= 10 and f[1].isdigit() and f[2].isdigit():
            tgid[int(f[2])] = int(f[1])
            if f[1] == f[2]:
                pname[int(f[1])] = f[-1]
    events = []
    for l in open(a.trace, errors="replace"):
        m = LINE.match(l)
        if m:
            events.append((float(m.group(4)) * 1000.0, int(m.group(2)), m.group(5), m.group(6)))
    if not events:
        sys.exit("no trace events parsed")

    comm = {}
    mms = None
    t0 = None
    for ts, cur, ev, body in events:
        if ev == "task_newtask":
            m = NEWTASK.search(body)
            if m:
                child, flags = int(m.group(1)), int(m.group(3), 16)
                tgid[child] = tgid.get(cur, cur) if flags & CLONE_THREAD else child
                comm[child] = m.group(2)
        elif ev == "task_rename":
            m = RENAME.search(body)
            if m:
                pid = int(m.group(1))
                comm[pid] = m.group(3)
                if m.group(3).startswith("com.android.mms") and tgid.get(pid, pid) == pid and mms is None:
                    mms = pid
        elif ev == "sched_switch":
            m = SWITCH.search(body)
            if m:
                comm.setdefault(int(m.group(6)), m.group(5))
    if mms is None:
        cands = [p for p, c in comm.items() if c.startswith("com.android.mms") and tgid.get(p, p) == p]
        if not cands:
            sys.exit("new com.android.mms process not found in the trace (needs task_newtask/task_rename)")
        mms = cands[0]
    for ts, cur, ev, body in events:
        if ev == "task_newtask" and NEWTASK.search(body) and int(NEWTASK.search(body).group(1)) == mms:
            t0 = ts
            break
    if t0 is None:
        t0 = min(ts for ts, cur, ev, body in events if cur == mms)
    t1 = t0 + a.window

    run = collections.Counter()
    wait = collections.Counter()
    since_run, since_ready = {}, {}

    def clip(s, e):
        return max(0.0, min(e, t1) - max(s, t0))

    for ts, cur, ev, body in events:
        if ts > t1 + 1:
            break
        if ev in ("sched_wakeup", "sched_wakeup_new"):
            m = WAKE.search(body)
            if m:
                pid = int(m.group(2))
                if pid not in since_run:
                    since_ready.setdefault(pid, ts)
        elif ev == "sched_switch":
            m = SWITCH.search(body)
            if not m:
                continue
            prev, state, nxt = int(m.group(2)), m.group(4), int(m.group(6))
            if prev in since_run:
                run[prev] += clip(since_run.pop(prev), ts)
            if prev and state.startswith("R"):
                since_ready[prev] = ts
            if nxt in since_ready:
                wait[nxt] += clip(since_ready.pop(nxt), ts)
            if nxt:
                since_run[nxt] = ts
    for pid, s in since_run.items():
        run[pid] += clip(s, t1)
    for pid, s in since_ready.items():
        wait[pid] += clip(s, t1)

    print("window %.0f ms from the com.android.mms fork (pid %d)" % (a.window, mms))
    print("%-18s %7s %7s" % ("messages thread", "run ms", "wait ms"))
    mine = [p for p in set(run) | set(wait) if tgid.get(p) == mms or p == mms]
    tot_r = tot_w = 0.0
    for p in sorted(mine, key=lambda p: -run[p]):
        name = "main" if p == mms else comm.get(p, "?")
        print("%-18s %7.1f %7.1f" % (name[:18], run[p], wait[p]))
        tot_r += run[p]
        tot_w += wait[p]
    print("%-18s %7.1f %7.1f" % ("(all messages)", tot_r, tot_w))
    others = [p for p in run if p and p not in mine]
    print("busiest other threads:")
    for p in sorted(others, key=lambda p: -run[p])[:a.top]:
        proc = pname.get(tgid.get(p, -1), comm.get(tgid.get(p, -1), "?"))
        print("  %-16s %-28s %7.1f %7.1f" % (comm.get(p, "?")[:16], proc[-28:], run[p], wait[p]))
    print("all other run ms %.1f, cores idle ms %.1f" % (
        sum(run[p] for p in others), max(0.0, 4 * a.window - tot_r - sum(run[p] for p in others))))


if __name__ == "__main__":
    main()
