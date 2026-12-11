#!/usr/bin/env python3
"""Host regression (docs/fixes/performance/search.md): the inbox search's batched contact thread
lookup (TelephonyProvider WaveSearchIds) gives the same canonical ids and the same thread id string
as stock MmsSmsProvider's per-number getSingleThreadId / getThreadIds SQL, on random and adversarial
tables (ids that are prefixes of others, double and edge spaces, NULL and empty recipient_ids,
repeated and unknown numbers, e-mail-like and short addresses)."""
import pathlib
import random
import sqlite3
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "apps/TelephonyProvider/java/com/android/providers/telephony/WaveSearchIds.java"

HARNESS = r"""
import com.android.providers.telephony.WaveSearchIds;
import java.io.*;
import java.util.*;
public class Harness {
    public static void main(String[] a) throws Exception {
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in, "UTF-8"));
        List<Long> canon = new ArrayList<>(); List<Long> tids = new ArrayList<>(); List<String> rec = new ArrayList<>();
        for (String line; (line = in.readLine()) != null; ) {
            if (line.startsWith("S ")) {
                String[] p = line.split(" ");
                System.out.println(WaveSearchIds.canonicalSql(Integer.parseInt(p[1]), p[2].equals("1")));
            } else if (line.startsWith("C")) {
                canon.clear(); tids.clear(); rec.clear();
                for (String s : line.substring(1).trim().split(" ")) if (!s.isEmpty()) canon.add(Long.parseLong(s));
            } else if (line.startsWith("T ")) {
                int tab = line.indexOf('\t');
                tids.add(Long.parseLong(line.substring(2, tab)));
                String r = line.substring(tab + 1);
                rec.add(r.equals("\\N") ? null : r.replace("\\s", " "));
            } else if (line.equals("=")) {
                long[] c = new long[canon.size()]; for (int i = 0; i < c.length; i++) c[i] = canon.get(i);
                long[] t = new long[tids.size()]; for (int i = 0; i < t.length; i++) t[i] = tids.get(i);
                System.out.println(WaveSearchIds.threadIds(c, t, rec.toArray(new String[0])));
            }
        }
    }
}
"""

STOCK_THREADS = ("SELECT _id FROM threads WHERE recipient_ids = ? or recipient_ids like '{0} %' "
                 "or recipient_ids like '% {0}' or recipient_ids like '% {0} %'")


def phone_equal(a, b, strict):
    """Stand-in for Android's PHONE_NUMBERS_EQUAL: same trailing 7 digits, else exact."""
    if a is None or b is None:
        return 0
    da = "".join(ch for ch in a if ch.isdigit())
    db = "".join(ch for ch in b if ch.isdigit())
    if len(da) >= 7 and len(db) >= 7:
        return int(da[-7:] == db[-7:] and (not strict or da[-10:] == db[-10:]))
    return int(a == b)


def build(tmp):
    harness = tmp / "Harness.java"
    harness.write_text(HARNESS)
    subprocess.run(["javac", "-nowarn", "-d", str(tmp), str(SRC), str(harness)], check=True,
                   capture_output=True)


def java(tmp, text):
    out = subprocess.run(["java", "-cp", str(tmp), "Harness"], input=text, check=True,
                         capture_output=True, text=True).stdout
    return out.splitlines()


def recipients(rng, ids):
    pick = rng.random()
    if pick < 0.05:
        return None
    if pick < 0.08:
        return ""
    words = [str(rng.choice(ids)) for _ in range(rng.randint(1, 4))]
    sep = "  " if rng.random() < 0.1 else " "
    s = sep.join(words)
    if rng.random() < 0.05:
        s = " " + s
    if rng.random() < 0.05:
        s = s + " "
    return s


def threads_cases(rng, n):
    cases = []
    for _ in range(n):
        ids = rng.sample([1, 2, 3, 11, 12, 13, 21, 31, 100, 101, 110, 111, 1000, 7, 70, 77], rng.randint(3, 16))
        db = sqlite3.connect(":memory:")
        db.execute("CREATE TABLE threads (_id INTEGER PRIMARY KEY AUTOINCREMENT, recipient_ids TEXT)")
        for _ in range(rng.randint(0, 40)):
            db.execute("INSERT INTO threads (recipient_ids) VALUES (?)", (recipients(rng, ids),))
        if rng.random() < 0.3:  # gaps in thread ids
            db.execute("DELETE FROM threads WHERE _id % 3 = 0")
        canon = sorted(set(rng.sample(ids + [999, 4242], rng.randint(1, 5))))
        want = []
        for cid in canon:
            got = [str(r[0]) for r in db.execute(STOCK_THREADS.format(cid), (str(cid),))]
            want.append(",".join(got) if got else "0")
        rows = db.execute("SELECT _id, recipient_ids FROM threads ORDER BY _id").fetchall()
        cases.append((canon, rows, ",".join(want)))
    return cases


def canonical_cases(rng, n):
    cases = []
    pool = ["+15551234567", "5551234567", "(555) 123-4567", "15559876543", "+15559876543", "1234",
            "12345", "a@b.com", "A@B.com", "", "7654321", "+447700900123", "07700900123", "555 1234 567"]
    for _ in range(n):
        db = sqlite3.connect(":memory:")
        db.create_function("PHONE_NUMBERS_EQUAL", 3, phone_equal)
        db.execute("CREATE TABLE canonical_addresses (_id INTEGER PRIMARY KEY AUTOINCREMENT, address TEXT)")
        for _ in range(rng.randint(0, 25)):
            db.execute("INSERT INTO canonical_addresses (address) VALUES (?)", (rng.choice(pool),))
        if rng.random() < 0.3:
            db.execute("DELETE FROM canonical_addresses WHERE _id % 4 = 1")
        strict = rng.random() < 0.3
        numbers = sorted(set(rng.choice(pool + ["999", "+19995550000"]) for _ in range(rng.randint(1, 8))))
        want = set()
        for a in numbers:  # stock getSingleThreadId: first row of its scan
            r = db.execute("SELECT _id FROM canonical_addresses WHERE address=? OR PHONE_NUMBERS_EQUAL(address, ?, %d)"
                           % int(strict), (a, a)).fetchone()
            if r:
                want.add(r[0])
        cases.append((db, numbers, strict, want))
    return cases


def main():
    rng = random.Random(20261211)
    with tempfile.TemporaryDirectory() as t:
        tmp = pathlib.Path(t)
        build(tmp)
        tc = threads_cases(rng, 400)
        lines = []
        for canon, rows, _ in tc:
            lines.append("C " + " ".join(map(str, canon)))
            for tid, rec in rows:
                lines.append("T %d\t%s" % (tid, "\\N" if rec is None else rec.replace(" ", "\\s")))
            lines.append("=")
        got = java(tmp, "\n".join(lines) + "\n")
        assert len(got) == len(tc), (len(got), len(tc))
        for (canon, rows, want), g in zip(tc, got):
            assert g == want, "thread ids differ: canonical %s threads %s: want %s got %s" % (canon, rows, want, g)
        cc = canonical_cases(rng, 300)
        sqls = java(tmp, "".join("S %d %d\n" % (len(nums), int(strict)) for _, nums, strict, _ in cc))
        for (db, nums, strict, want), sql in zip(cc, sqls):
            got = {r[0] for r in db.execute(sql, nums)}
            assert got == want, "canonical ids differ for %s strict=%s: want %s got %s" % (nums, strict, want, got)
    print("search_ids_test: %d thread-id and %d canonical-id cases match stock" % (len(tc), len(cc)))


if __name__ == "__main__":
    main()
