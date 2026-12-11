#!/usr/bin/env python3
"""Compare inbox launch samples (inbox_launch_bench.py --samples / inbox_launch_ab.sh) of each arm
against a base arm, and apply a decision rule fixed before the session.

usage: inbox_launch_compare.py SAMPLES.jsonl [--base A] [--seed 1] [--boot 4000]

Per arm, mode and metric: n, median, IQR, the median difference to the base with a 90% bootstrap
interval (resampled within each round, so round-to-round drift stays matched) and the median of
the per-round differences. Then the rule, per arm against the base (ms, lower is better):
  win    cold displayed and cold inbox_rows: median difference <= -15 and the whole 90% interval
         below 0, and the cold displayed difference negative in at least 3/4 of the rounds
  guards upper end of the 90% interval of the median difference, so "not significant" alone
         never clears a regression:
           warm displayed, warm inbox_rows, warm am_total, warm inbox_cursor  <= +10
           (under one 60 Hz frame; the warm launch is ~265 ms)
           cold inbox_cursor (inbox data)                                     <= +25
           cold app_ready                                                     <= +15
Prints PASS/FAIL per check and SHIP-CANDIDATE or NO-SHIP per arm; exits 0 if any arm passes.
A conversation-open guardrail (conversation_open_ab.sh) is still needed before shipping.
"""
import argparse, json, random, statistics, sys

METRICS = ("displayed", "am_total", "inbox_rows", "inbox_cursor", "app_ready")
WIN = (("cold", "displayed"), ("cold", "inbox_rows"))
WIN_MIN = -15.0
GUARDS = ((("warm", "displayed"), 10.0), (("warm", "inbox_rows"), 10.0),
          (("warm", "am_total"), 10.0), (("warm", "inbox_cursor"), 10.0),
          (("cold", "inbox_cursor"), 25.0), (("cold", "app_ready"), 15.0))


def by_round(rows, label, mode, key):
    out = {}
    for r in rows:
        if r.get("label") == label and r.get("mode") == mode and key in r:
            out.setdefault(r.get("round", 0), []).append(r[key])
    return out


def flat(d):
    return [v for vs in d.values() for v in vs]


def boot_diff(a, b, rng, n):
    """90% interval of median(b) - median(a), resampling within each round."""
    rounds = sorted(set(a) & set(b)) or [None]
    if rounds == [None]:
        a, b, rounds = {0: flat(a)}, {0: flat(b)}, [0]
    ds = []
    for _ in range(n):
        xa, xb = [], []
        for r in rounds:
            xa += rng.choices(a[r], k=len(a[r]))
            xb += rng.choices(b[r], k=len(b[r]))
        ds.append(statistics.median(xb) - statistics.median(xa))
    ds.sort()
    return ds[int(0.05 * n)], ds[int(0.95 * n) - 1]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("samples")
    ap.add_argument("--base", default="A")
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--boot", type=int, default=4000)
    a = ap.parse_args()
    rows = [json.loads(l) for l in open(a.samples) if l.strip()]
    arms = sorted({r["label"] for r in rows})
    if a.base not in arms:
        sys.exit("no samples for base arm %s" % a.base)
    rng = random.Random(a.seed)
    res = {}
    for mode in ("cold", "warm"):
        for key in METRICS:
            base = by_round(rows, a.base, mode, key)
            if len(flat(base)) < 4:
                continue
            for arm in arms:
                d = by_round(rows, arm, mode, key)
                v = sorted(flat(d))
                if len(v) < 4:
                    continue
                q = statistics.quantiles(v, n=4)
                line = "%s %-12s %s n=%-3d median=%4.0f iqr=%4.0f-%4.0f" % (
                    mode, key, arm, len(v), statistics.median(v), q[0], q[2])
                if arm != a.base:
                    diff = statistics.median(v) - statistics.median(flat(base))
                    lo, hi = boot_diff(base, d, rng, a.boot)
                    per = [statistics.median(d[r]) - statistics.median(base[r])
                           for r in sorted(set(d) & set(base))]
                    res[(arm, mode, key)] = (diff, lo, hi, per)
                    line += "  vs %s %+5.0f [90%% %+4.0f, %+4.0f] rounds %s" % (
                        a.base, diff, lo, hi, " ".join("%+.0f" % p for p in per))
                print(line)
    ok_any = False
    for arm in arms:
        if arm == a.base:
            continue
        print("== %s vs %s" % (arm, a.base))
        ok = True
        for mk in WIN:
            r = res.get((arm,) + mk)
            if not r:
                print("  FAIL %s %s: no data" % mk); ok = False; continue
            diff, lo, hi, per = r
            good = diff <= WIN_MIN and hi < 0
            if mk == ("cold", "displayed") and per:
                good = good and sum(1 for p in per if p < 0) * 4 >= 3 * len(per)
            print("  %s win %s %s: %+.0f [%+.0f, %+.0f], rounds faster %d/%d" % (
                "PASS" if good else "FAIL", mk[0], mk[1], diff, lo, hi,
                sum(1 for p in per if p < 0), len(per)))
            ok = ok and good
        for mk, bound in GUARDS:
            r = res.get((arm,) + mk)
            if not r:
                print("  FAIL guard %s %s: no data" % mk); ok = False; continue
            diff, lo, hi, _ = r
            good = hi <= bound
            print("  %s guard %s %s: %+.0f, 90%% upper %+.0f (bound +%.0f)" % (
                "PASS" if good else "FAIL", mk[0], mk[1], diff, hi, bound))
            ok = ok and good
        print("  => %s" % ("SHIP-CANDIDATE (still needs the conversation-open guardrail)" if ok else "NO-SHIP"))
        ok_any = ok_any or ok
    return 0 if ok_any else 1


if __name__ == "__main__":
    sys.exit(main())
