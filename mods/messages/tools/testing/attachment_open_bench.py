#!/usr/bin/env python3
"""Time opening an MMS photo from a conversation row, on the phone (docs/fixes/performance).

  tools/testing/attachment_open_bench.py --thread T [--runs N] [--arms fast,stock]
      [--mode warm|first] [--nav] [--select-up K]

The conversation T must show the fixture MMS as its newest (bottom) row; put one there with
tools/testing/mms_inject.sh and tools/testing/attachments/AttachmentFixtures.java (see docs/testing.md).
The script turns on the opt-in WaveAttach markers (log.tag.WaveAttach=DEBUG, read when the app
starts), restarts Messages, opens the conversation, selects the bottom row with K x DPAD_UP
(default 1; in warm mode it is reselected after every BACK, checked against a screenshot) and then, per run, presses OK like a user, waits for the photo's first frame, and
goes BACK. Arms alternate in ABBA order in the same boot through the development switch
debug.wave.attach.stock ('' = this build, '1' = stock open path and decode).
  warm   process and conversation stay open between runs
  first  every run force-stops Messages and reopens the conversation first (first viewer open
         of a process)
  --nav  the fixture has several photos: after the first frame, DPAD_RIGHT and time the next one
Per run (ms from the click on the row, logcat -v epoch): ActivityManager START and Displayed,
viewer created, parts listed, photo decoded, drawn (onDraw) and frame (after the frame's sync,
including the bitmap upload). Prints median, IQR and range per arm. Never prints message text.
Use ANDROID_SERIAL for the phone. Resets the switch and the log tag at the end.
"""
import argparse, re, statistics, subprocess, sys, time

APP = 'com.android.mms'

def sh(cmd, check=True):
    r = subprocess.run(['adb', 'shell', cmd], capture_output=True, text=True)
    if check and r.returncode:
        sys.exit('adb shell failed: %s\n%s' % (cmd, r.stderr))
    return r.stdout.replace('\r', '')

def now():
    return sh('date "+%m-%d %H:%M:%S.000"').strip()

def logcat(after):
    r = subprocess.run(['adb', 'logcat', '-v', 'epoch', '-d', '-T', after,
                        'ActivityManager:I', 'WaveAttach:D', 'AndroidRuntime:E', '*:S'],
                       capture_output=True, text=True)
    return r.stdout.replace('\r', '')

STAGE = re.compile(r'^\s*(\d+\.\d+)\s.*WaveAttach:\s+([a-z_]+)\s+\d+\s*$')

def events(text):
    ev = []
    for line in text.splitlines():
        m = re.match(r'^\s*(\d+\.\d+)\s', line)
        if not m:
            continue
        t = float(m[1]) * 1000
        s = STAGE.match(line)
        if s:
            ev.append((t, s[2]))
        elif 'START u0' in line and 'AttachmentViewActivity' in line:
            ev.append((t, 'start'))
        elif 'Displayed com.android.mms/.ui.AttachmentViewActivity' in line:
            ev.append((t, 'displayed'))
        elif 'FATAL EXCEPTION' in line or 'ANR in com.android.mms' in line:
            ev.append((t, 'fatal'))
    return ev

def wait_for(after, want, count=1, timeout=10.0):
    end = time.time() + timeout
    while time.time() < end:
        ev = events(logcat(after))
        if any(n == 'fatal' for _, n in ev):
            sys.exit('FATAL/ANR in logcat, stopping')
        if sum(1 for _, n in ev if n == want) >= count:
            return ev
        time.sleep(0.4)
    return None

def screen():
    """Grayscale of the conversation list area (below the status/title bars, above the composer)."""
    from PIL import Image
    import io
    png = subprocess.run(['adb', 'exec-out', 'screencap', '-p'], capture_output=True).stdout
    im = Image.open(io.BytesIO(png)).convert('L')
    w, h = im.size
    return im.crop((0, h * 5 // 16, w, h * 27 // 32))

def screen_diff(a, b):
    from PIL import ImageChops, ImageStat
    return ImageStat.Stat(ImageChops.difference(a, b)).mean[0]

REF = {}

def open_conversation(thread, up):
    sh('am force-stop %s' % APP)
    sh('am start -f 0x10008000 -a android.intent.action.VIEW '
       '-d content://mms-sms/conversations/%d -n %s/.ui.ComposeMessageActivity' % (thread, APP))
    time.sleep(4)
    for _ in range(up):
        sh('input keyevent KEYCODE_DPAD_UP')
    time.sleep(0.8)
    REF['selected'] = screen()

def reselect(up):
    """After BACK from the viewer the row loses its selection: press DPAD_UP until the screen
    matches the one with the row selected (the fixture threads hold one message, so extra
    presses stay on it)."""
    for attempt in range(up + 3):
        if screen_diff(screen(), REF['selected']) < 2.5:
            time.sleep(0.5)
            return
        sh('input keyevent KEYCODE_DPAD_UP')
        time.sleep(0.6)
    sys.exit('could not reselect the fixture row after BACK')

def one_run(nav):
    # A full log buffer makes logd prune recent lines of the busiest apps (markers, START):
    # start every run from an empty buffer.
    subprocess.run(['adb', 'logcat', '-c'], capture_output=True)
    after = now()
    time.sleep(0.05)
    sh('input keyevent KEYCODE_DPAD_CENTER')
    ev = wait_for(after, 'frame')
    if ev is None:
        sys.exit('no photo frame within 10 s (is the fixture row selected? see --select-up)')
    t0 = next((t for t, n in ev if n == 'click'), None)
    if t0 is None:
        sys.exit('no click marker: the hook did not run (stock build or markers off?)')
    first = {}
    for t, n in ev:
        first.setdefault(n, t - t0)
    row = {k: round(first[k]) for k in ('start', 'viewer_create', 'parts', 'decoded', 'drawn',
                                           'frame', 'displayed') if k in first}
    if nav:
        time.sleep(1.0)
        subprocess.run(['adb', 'logcat', '-c'], capture_output=True)
        after2 = now()
        time.sleep(0.05)
        sh('input keyevent KEYCODE_DPAD_RIGHT')
        ev2 = wait_for(after2, 'frame')
        if ev2:
            tn = next((t for t, n in ev2 if n == 'nav'), None)
            tf = next((t for t, n in ev2 if n == 'frame' and tn is not None and t >= tn), None)
            if tn is not None and tf is not None:
                row['nav_frame'] = round(tf - tn)
    time.sleep(0.6)
    sh('input keyevent KEYCODE_BACK')
    time.sleep(1.8)
    return row

def summary(vals):
    vals = sorted(vals)
    if len(vals) < 2:
        return 'n=%d %s' % (len(vals), vals)
    q = statistics.quantiles(vals, n=4)
    return 'median %d (IQR %d-%d, range %d-%d), n=%d' % (
        statistics.median(vals), q[0], q[2], vals[0], vals[-1], len(vals))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--thread', type=int, required=True)
    ap.add_argument('--runs', type=int, default=10, help='runs per arm')
    ap.add_argument('--arms', default='fast,stock')
    ap.add_argument('--mode', choices=('warm', 'first'), default='warm')
    ap.add_argument('--nav', action='store_true')
    ap.add_argument('--select-up', type=int, default=1)
    a = ap.parse_args()
    arms = a.arms.split(',')
    switch = {'fast': '', 'stock': '1', 'open': 'open', 'decode': 'decode'}
    sh('setprop log.tag.WaveAttach DEBUG')
    sh('input keyevent KEYCODE_WAKEUP')
    sh('wm dismiss-keyguard', check=False)
    order = []
    for i in range(a.runs):
        pair = arms if i % 2 == 0 else arms[::-1]
        order += pair
    results = {arm: [] for arm in arms}
    try:
        if a.mode == 'warm':
            open_conversation(a.thread, a.select_up)
            sh('setprop debug.wave.attach.stock "%s"' % switch[arms[0]])
            one_run(a.nav)  # unmeasured: first viewer open of this process
        for i, arm in enumerate(order):
            sh('setprop debug.wave.attach.stock "%s"' % switch[arm])
            if a.mode == 'first':
                open_conversation(a.thread, a.select_up)
            else:
                reselect(a.select_up)
            row = one_run(a.nav)
            results[arm].append(row)
            print('%2d %-5s %s' % (i + 1, arm, ' '.join('%s=%d' % kv for kv in row.items())),
                  flush=True)
    finally:
        sh('setprop debug.wave.attach.stock ""', check=False)
        sh('setprop log.tag.WaveAttach ""', check=False)
    keys = ['frame', 'start', 'displayed', 'viewer_create', 'parts', 'decoded', 'drawn', 'nav_frame']
    for arm in arms:
        print('== %s (%s, ms from the click)' % (arm, a.mode))
        for k in keys:
            vals = [r[k] for r in results[arm] if k in r]
            if vals:
                print('  %-13s %s' % (k, summary(vals)))

if __name__ == '__main__':
    main()
