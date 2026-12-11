#!/usr/bin/env python3
"""Keypad scrolling through a long conversation, on the phone (docs/fixes/performance/scroll.md).

  tools/testing/scroll_bench.py --thread T [--runs N] [--keys K] [--mode hold|press] [--interval MS]
      [--arms new,stock] [--cold] [--settle S] [--out results.json] [--check-order ADDRESS]

T is a long conversation, normally the synthetic one from ScrollFixture (`tools/testing/
scroll_fixture.sh create`). Needs smsinject.dex (tools/testing/push.sh). Per run: open T like the
inbox does (selection on the newest message at the bottom), wait --settle seconds, reset
`dumpsys gfxinfo`, then KeyScroll injects K x DPAD_UP (pass "up": rows built as they come into
view) and, after another gfxinfo reset, K x DPAD_DOWN back (pass "down"), then BACK.
  hold   (default) a held key: a repeat every --interval ms (default 50, the framework rate) or as
         soon as the app handled the previous one (InputDispatcher waits the same way)
  press  separate presses every --interval ms (default 250)
  --cold force-stop Messages before each run (first scroll of a new process)
Per pass: per-key handling ms (inject -> the app finished the key, WAIT_FOR_FINISH), keys per
second, and per-frame ms from gfxinfo framestats (INTENDED_VSYNC -> FRAME_COMPLETED, the
compose window only; keep K <= 110, framestats keeps the last 120 frames) plus gfxinfo's own
janky-frame share. Prints per-pass median of run medians with range, and the pooled median/p90.
--warmup N (default 1) untimed runs first. --arms alternates arms ABBA in one boot through debug.wave.scroll.stock ('' = this build,
'1' = stock binding), reset at the end. --check-order ADDRESS: after the up pass of the first run
of each arm, the visible fixture tags must be consecutive in database order and, the row
selected after the down pass must be the same in every arm, and so must the layout after each pass
(every Messages view's id, class and bounds: bubble grouping shows as dates/avatars/margins)
(uiautomator; tags only, never message text).
Stops on FATAL/ANR in logcat. Use ANDROID_SERIAL for the phone.
"""
import argparse, json, re, statistics, subprocess, sys, time

APP = 'com.android.mms'
DEX = 'CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin'

def sh(cmd, check=True):
    for attempt in range(3):  # the phone is reached over a network bridge: retry a dropped call
        r = subprocess.run(['adb', 'shell', cmd], capture_output=True, text=True)
        if not r.returncode or not check: break
        time.sleep(1.0)
    if check and r.returncode:
        sys.exit('adb shell failed: %s\n%s%s' % (cmd, r.stdout, r.stderr))
    return r.stdout.replace('\r', '')

def now():
    return sh('date "+%m-%d %H:%M:%S.000"').strip()

def fatal_since(after):
    r = subprocess.run(['adb', 'logcat', '-d', '-T', after, 'AndroidRuntime:E', 'ActivityManager:E', '*:S'],
                       capture_output=True, text=True).stdout
    return [l for l in r.splitlines() if 'FATAL EXCEPTION' in l or ('ANR in' in l and APP in l)]

def pct(xs, p):
    xs = sorted(xs)
    if not xs: return float('nan')
    k = (len(xs) - 1) * p / 100.0
    f = int(k); c = min(f + 1, len(xs) - 1)
    return xs[f] + (xs[c] - xs[f]) * (k - f)

def frames():
    """Frame ms of the compose window and gfxinfo's janky share since the last reset."""
    out = sh('dumpsys gfxinfo %s framestats' % APP)
    jank = re.search(r'Janky frames: (\d+) \(([\d.]+)%\)', out)
    total = re.search(r'Total frames rendered: (\d+)', out)
    durs = []
    section = None
    for line in out.splitlines():
        if line.startswith(APP + '/') or line.startswith('Window: '):
            section = line
        elif line.startswith('---PROFILEDATA---'):
            continue
        elif section and 'ComposeMessageActivity' in section and re.match(r'^0,\d', line):
            f = [int(x) for x in line.rstrip(',').split(',')]
            if f[1] and f[13] > f[1]:
                durs.append((f[13] - f[1]) / 1e6)  # FRAME_COMPLETED - INTENDED_VSYNC
    return {'frames_ms': durs, 'gfx_total': int(total[1]) if total else 0,
            'gfx_janky_pct': float(jank[2]) if jank else float('nan')}

def keys(key, n, mode, interval):
    out = sh('%s KeyScroll %s %d %s %d' % (DEX, key, n, mode, interval))
    handle = [int(m[1]) for m in re.finditer(r'^key \d+ \d+ (\d+)$', out, re.M)]
    done = re.search(r'done keys=(\d+) elapsed_ms=(\d+)', out)
    if not done or len(handle) != n:
        sys.exit('KeyScroll failed: ' + out[-500:])
    return {'handle_ms': handle, 'keys_per_s': n * 1000.0 / max(1, int(done[2]))}

def ui_nodes():
    sh('uiautomator dump /sdcard/scroll_ui.xml >/dev/null', check=False)
    xml = sh('cat /sdcard/scroll_ui.xml', check=False)
    sh('rm -f /sdcard/scroll_ui.xml', check=False)
    return xml

def visible_tags(xml):
    return re.findall(r'text="(sf\d{4}) ', xml)

def layout(xml):
    # Every Messages view's resource id, class and bounds, in document order (no text).
    return [m.group(0) for m in re.finditer(
        r'resource-id="[^"]*" class="[^"]*" package="%s"|bounds="[^"]*"' % APP, xml)]

def selected_tag(xml):
    # The selected list row is a node with selected="true"; its body TextView is its descendant,
    # so it is the first fixture text after that node in document order.
    i = xml.find('selected="true"')
    if i < 0: return None
    t = re.search(r'text="(sf\d{4}) ', xml[i:])
    return t[1] if t else None

def open_thread(thread, settle, cold):
    sh('input keyevent KEYCODE_WAKEUP')
    sh('wm dismiss-keyguard', check=False)
    if cold:
        sh('am force-stop %s' % APP)
        time.sleep(1.0)
    sh('am start -f 0x10008000 -a android.intent.action.VIEW -d content://mms-sms/conversations/%d -n %s/.ui.ComposeMessageActivity >/dev/null'
       % (thread, APP))
    time.sleep(settle)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--thread', type=int, required=True)
    ap.add_argument('--runs', type=int, default=6)
    ap.add_argument('--keys', type=int, default=100)
    ap.add_argument('--mode', default='hold', choices=['hold', 'press'])
    ap.add_argument('--interval', type=int, default=None)
    ap.add_argument('--arms', default='new')
    ap.add_argument('--cold', action='store_true')
    ap.add_argument('--settle', type=float, default=4.0)
    ap.add_argument('--out', default=None)
    ap.add_argument('--check-order', default=None)
    ap.add_argument('--warmup', type=int, default=1,
                    help='untimed open + up/down passes first (a fresh thread lays out differently on its first open)')
    a = ap.parse_args()
    interval = a.interval or (50 if a.mode == 'hold' else 250)
    arms = a.arms.split(',')
    order = []
    if len(arms) == 2:  # ABBA
        for i in range(a.runs):
            order += arms if i % 2 == 0 else arms[::-1]
    else:
        order = arms * a.runs
    db_order = None
    if a.check_order:
        db_order = sh("su -c '%s ScrollFixture order %s'" % (DEX, a.check_order)).split()
    sh('svc power stayon true')
    sh('input keyevent KEYCODE_WAKEUP')
    sh('wm dismiss-keyguard', check=False)
    start = now()
    results = {arm: [] for arm in arms}
    checked = set()
    selections = {}
    layouts = {}
    try:
        for _ in range(a.warmup):
            open_thread(a.thread, a.settle, False)
            keys('UP', a.keys, a.mode, interval)
            keys('DOWN', a.keys, a.mode, interval)
            sh('input keyevent KEYCODE_BACK')
            time.sleep(1.0)
        for i, arm in enumerate(order):
            if len(arms) > 1 or arm != 'new':
                sh("su -c \"setprop debug.wave.scroll.stock '%s'\"" % ('1' if arm == 'stock' else ''))
            open_thread(a.thread, a.settle, a.cold)
            run = {}
            for pas, key in (('up', 'UP'), ('down', 'DOWN')):
                sh('dumpsys gfxinfo %s reset >/dev/null' % APP)
                k = keys(key, a.keys, a.mode, interval)
                time.sleep(0.5)
                f = frames()
                run[pas] = dict(k, **f)
                if db_order is not None and arm not in checked:
                    xml = ui_nodes()
                    layouts.setdefault(arm, {})[pas] = layout(xml)
                    if pas == 'up':
                        tags = visible_tags(xml)
                        idx = [db_order.index(t) for t in tags if t in db_order]
                        ok = len(idx) >= 1 and idx == list(range(idx[0], idx[0] + len(idx)))
                        run['order_check'] = {'visible': tags, 'ok': ok}
                        if not ok: print('ORDER CHECK FAILED', tags, file=sys.stderr)
                    else:
                        # Not always the newest: a row taller than the list takes extra presses, so
                        # K x UP then K x DOWN can stop short. The arms must agree (checked below).
                        sel = selected_tag(xml)
                        run['selection_check'] = {'selected': sel, 'newest': db_order[-1]}
                        selections[arm] = sel
                        print('selection after down pass (%s): %s, newest %s' % (arm, sel, db_order[-1]), flush=True)
                        checked.add(arm)
            sh('input keyevent KEYCODE_BACK')
            time.sleep(1.0)
            bad = fatal_since(start)
            if bad:
                sys.exit('FATAL/ANR in logcat: ' + ' | '.join(bad[:3]))
            results[arm].append(run)
            u, d = run['up'], run['down']
            print('run %2d %-5s up: key med %5.1f p90 %5.1f ms, %4.1f keys/s, frame med %5.1f p90 %5.1f ms, janky %4.1f%% | '
                  'down: key med %5.1f, %4.1f keys/s, frame med %5.1f p90 %5.1f' % (
                      i + 1, arm, statistics.median(u['handle_ms']), pct(u['handle_ms'], 90), u['keys_per_s'],
                      pct(u['frames_ms'], 50), pct(u['frames_ms'], 90), u['gfx_janky_pct'],
                      statistics.median(d['handle_ms']), d['keys_per_s'], pct(d['frames_ms'], 50), pct(d['frames_ms'], 90)),
                  flush=True)
    finally:
        if len(arms) > 1 or arms[0] != 'new':
            sh("su -c \"setprop debug.wave.scroll.stock ''\"", check=False)
    if len(set(selections.values())) > 1:
        print('SELECTION CHECK FAILED: arms differ', selections, file=sys.stderr)
    if len(layouts) > 1:
        for pas in ('up', 'down'):
            sigs = [json.dumps(l.get(pas)) for l in layouts.values()]
            n = len(next(iter(layouts.values())).get(pas) or [])
            print('layout check %s: %s (%d attrs)' % (pas, 'ok' if len(set(sigs)) == 1 else 'FAILED: arms differ', n),
                  flush=True)
    summary = {}
    for arm, runs in results.items():
        for pas in ('up', 'down'):
            def agg(name, fn):
                vals = [fn(r[pas]) for r in runs]
                return {'median': statistics.median(vals), 'min': min(vals), 'max': max(vals), 'n': len(vals)}
            pooled_k = [x for r in runs for x in r[pas]['handle_ms']]
            pooled_f = [x for r in runs for x in r[pas]['frames_ms']]
            summary['%s/%s' % (arm, pas)] = {
                'key_handle_ms_median': agg('k', lambda p: statistics.median(p['handle_ms'])),
                'key_handle_ms_p90': agg('k90', lambda p: pct(p['handle_ms'], 90)),
                'keys_per_s': agg('rate', lambda p: p['keys_per_s']),
                'frame_ms_median': agg('f', lambda p: pct(p['frames_ms'], 50)),
                'frame_ms_p90': agg('f90', lambda p: pct(p['frames_ms'], 90)),
                'gfx_janky_pct': agg('j', lambda p: p['gfx_janky_pct']),
                'pooled_key_ms': {'median': pct(pooled_k, 50), 'p90': pct(pooled_k, 90), 'p99': pct(pooled_k, 99), 'n': len(pooled_k)},
                'pooled_frame_ms': {'median': pct(pooled_f, 50), 'p90': pct(pooled_f, 90), 'n': len(pooled_f)},
            }
    for k, v in summary.items():
        print('%-11s key med %s (run medians %s-%s, n=%d) p90 %.1f | keys/s %.1f | frame med %.1f p90 %.1f | janky %.1f%% | pooled key p50/p90/p99 %.0f/%.0f/%.0f (n=%d)' % (
            k, round(v['key_handle_ms_median']['median'], 1), v['key_handle_ms_median']['min'], v['key_handle_ms_median']['max'],
            v['key_handle_ms_median']['n'], v['key_handle_ms_p90']['median'], v['keys_per_s']['median'],
            v['frame_ms_median']['median'], v['frame_ms_p90']['median'], v['gfx_janky_pct']['median'],
            v['pooled_key_ms']['median'], v['pooled_key_ms']['p90'], v['pooled_key_ms']['p99'], v['pooled_key_ms']['n']))
    if a.out:
        json.dump({'args': vars(a), 'summary': summary, 'runs': results}, open(a.out, 'w'), indent=1)

if __name__ == '__main__':
    main()
