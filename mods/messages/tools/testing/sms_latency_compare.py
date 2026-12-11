#!/usr/bin/env python3
"""Compare sms_latency_ab.sh arms: pools every counted (non-warm-up) run of the A*.json and B*.json
files in OUTDIR per mode and metric, and prints n, median, min-max and B-A with a bootstrap 95%
interval of the difference of medians (B faster beyond the noise when the whole interval is < 0).
usage: sms_latency_compare.py OUTDIR [OUTDIR...]   (several dirs: rounds from separate lock windows)
"""
import glob, json, os, random, statistics, sys

METRICS = ("stored", "enqueue", "alert", "list")


def load(dirs, arm):
    runs = {}
    for d in dirs:
        for f in sorted(glob.glob(os.path.join(d, arm + "[0-9]*.json"))):
            if "burst" in f or f.endswith("-fg.json"):  # burst checks, sms_burst_frames.py output
                continue
            for r in json.load(open(f))["results"]:
                if r.get("warmup") or not r.get("ok"):
                    continue
                for m in METRICS:
                    if r.get(m) is not None:
                        runs.setdefault((r["mode"], m), []).append(r[m])
    return runs


def boot(a, b, n=4000, seed=7):
    rnd = random.Random(seed)
    d = sorted(statistics.median(rnd.choices(b, k=len(b))) - statistics.median(rnd.choices(a, k=len(a)))
               for _ in range(n))
    return d[int(0.025 * n)], d[int(0.975 * n)]


def main():
    dirs = sys.argv[1:] or ["."]
    a, b = load(dirs, "A"), load(dirs, "B")
    print("%-10s %-8s %4s %14s %4s %14s %7s %16s" % ("mode", "metric", "nA", "A med (range)", "nB",
                                                    "B med (range)", "B-A", "95% CI"))
    for key in sorted(set(a) & set(b)):
        xa, xb = a[key], b[key]
        ma, mb = statistics.median(xa), statistics.median(xb)
        lo, hi = boot(xa, xb)
        print("%-10s %-8s %4d %5.0f (%.0f-%.0f) %4d %5.0f (%.0f-%.0f) %+7.0f [%+.0f, %+.0f]%s" % (
            key[0], key[1], len(xa), ma, min(xa), max(xa), len(xb), mb, min(xb), max(xb), mb - ma,
            lo, hi, "  *" if hi < 0 or lo > 0 else ""))
    for d in dirs:
        for f in sorted(glob.glob(os.path.join(d, "*-burst.json"))):
            rs = [r for r in json.load(open(f))["results"] if not r.get("warmup")]
            print("burst %s: ok=%s problems=%s last_after_last=%s" % (
                os.path.basename(f), all(r["ok"] for r in rs), sum(len(r["problems"]) for r in rs),
                [r.get("last_enqueue_after_last_deliver") for r in rs]))


if __name__ == "__main__":
    main()
