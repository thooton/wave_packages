#!/usr/bin/env python3
"""Time the inbox Search screen letter by letter on the phone (docs/fixes/performance/search.md).

    tools/testing/search_typing.py [--rounds 5] [--modes stock,wave] [--cold] WORD...

Opens Messages' Search screen (SearchConversationActivity), types each WORD one letter at a time
with `input text`, and after each letter waits for the WaveSearch "results" marker: ms from the
text change to the result list being laid out for drawing. Modes switch the code path with
debug.wave.search.stock (1 = stock lookups and SQL, 0 = Messages Improved's), alternating the
order every round so drift affects both alike. --cold restarts Messages before each word.
Prints per-letter medians and the overall median/p90 per mode. Needs root, an unlocked phone and
the log.tag.WaveSearch markers (this script sets and clears them). Never prints what is shown.
"""
import argparse
import re
import statistics
import subprocess
import sys
import time

APP = 'com.android.mms'
ACT = APP + '/.ui.SearchConversationActivity'


def adb(*args, check=True):
    return subprocess.run(['adb', *args], check=check, capture_output=True, text=True).stdout


def sh(cmd):
    return adb('shell', cmd)


def su(cmd):
    return adb('shell', 'su -c "%s"' % cmd.replace('"', '\\"'))


def logcat_since(mark):
    return adb('logcat', '-v', 'epoch', '-d', '-T', mark, '-s', 'WaveSearch:D', check=False)


def now_mark():
    return sh('date +"%m-%d %H:%M:%S.000"').strip()


def open_search():
    sh('am force-stop ' + APP)
    time.sleep(1.0)
    out = su('am start -W -n ' + ACT)
    if 'Error' in out:
        sys.exit('could not start the Search screen: ' + out)
    time.sleep(1.5)


def clear(n):
    # MOVE_END, then exactly n DEL (extra DELs on the empty field missed letters in earlier runs);
    # reopen the screen if it is no longer in front.
    sh('input keyevent 123 ' + ' '.join(['67'] * n))
    time.sleep(0.6)
    if 'SearchConversationActivity' not in sh('dumpsys activity activities | grep mResumedActivity'):
        open_search()


def wait_results(mark, typed_count, timeout):
    """Return ms of the first results marker after the typed_count-th typed marker since mark."""
    end = time.time() + timeout
    while time.time() < end:
        lines = logcat_since(mark).splitlines()
        seen = 0
        for line in lines:
            if 'WaveSearch: typed' in line:
                seen += 1
            elif seen >= typed_count and 'WaveSearch: results' in line:
                m = re.search(r'results ms=(\d+) rows=(-?\d+)', line)
                return int(m.group(1)), int(m.group(2))
        time.sleep(0.25)
    return None, None


def run_word(word, timeout):
    times = []
    mark = now_mark()
    time.sleep(0.05)
    for i, ch in enumerate(word):
        sh("input text '%s'" % ch)
        ms, rows = wait_results(mark, i + 1, timeout)
        if ms is None:
            print('  no results marker for letter %d of a %d-letter word' % (i + 1, len(word)), file=sys.stderr)
            return times
        times.append((ms, rows))
    return times


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--rounds', type=int, default=5)
    ap.add_argument('--modes', default='stock,wave')
    ap.add_argument('--cold', action='store_true')
    ap.add_argument('--timeout', type=float, default=40)
    ap.add_argument('words', nargs='+')
    a = ap.parse_args()
    if 'isStatusBarKeyguard=false' not in sh('dumpsys window policy'):
        sys.exit('Handset locked; unlock before measuring')
    sh('setprop log.tag.WaveSearch DEBUG')
    modes = a.modes.split(',')
    res = {m: {} for m in modes}
    try:
        for r in range(a.rounds):
            order = modes if r % 2 == 0 else modes[::-1]
            for mode in order:
                su('setprop debug.wave.search.stock %s' % ('1' if mode == 'stock' else '0'))
                open_search()
                for w in a.words:
                    if a.cold:
                        open_search()
                    for i, (ms, rows) in enumerate(run_word(w, a.timeout)):
                        res[mode].setdefault((w, i), []).append((ms, rows))
                    clear(len(w))
                print('round %d %s done' % (r + 1, mode), file=sys.stderr)
    finally:
        su('setprop debug.wave.search.stock \\"\\"')
        sh('setprop log.tag.WaveSearch ""')
        sh('am force-stop ' + APP)
    print('word/letter\t' + '\t'.join('%s median ms (min..max) rows' % m for m in modes))
    for w in a.words:
        for i in range(len(w)):
            cells = []
            for m in modes:
                v = res[m].get((w, i), [])
                if not v:
                    cells.append('-')
                    continue
                ms = [x for x, _ in v]
                cells.append('%d (%d..%d) n=%d rows=%s' % (statistics.median(ms), min(ms), max(ms), len(ms),
                                                         sorted(set(y for _, y in v))))
            print('len%d+%d\t%s' % (len(w), i + 1, '\t'.join(cells)))
    for m in modes:
        allms = sorted(x for v in res[m].values() for x, _ in v)
        if allms:
            p90 = allms[min(len(allms) - 1, int(0.9 * len(allms)))]
            print('%s: all letters n=%d median %d ms p90 %d ms max %d ms' % (m, len(allms), statistics.median(allms), p90, allms[-1]))


if __name__ == '__main__':
    main()
