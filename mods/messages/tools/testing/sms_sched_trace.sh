#!/usr/bin/env bash
# Runqueue wait of Messages' incoming-SMS job from ftrace sched events, for kernels without
# schedstat (the XP3800's msm8909 kernel has CONFIG_SCHEDSTATS and CONFIG_SCHED_DEBUG off, so
# /proc/<tid>/schedstat does not exist). Sends COUNT synthetic SMS (SmsInject, app in the
# background, GAP s apart) with sched_switch + sched_wakeup tracing on, then for each per-job
# "Mms" handler thread (SmsReceiverService creates one per job) reports its time on CPU, its
# runqueue wait (runnable but not running: from wakeup, or from a preemption with prev_state R,
# to the next switch-in), its nice (prio-120) and who ran instead while it waited.
# Ends with a GATE line (GO if the median wait >= GATE_MS, default 30, and the thread runs at a
# background nice). usage: sms_sched_trace.sh [count=7] [sender=+15550071] [gap=3]
# (ANDROID_SERIAL set, root, push.sh done). Leaves tracing off; fixture SMS stay (sms_latency.py --cleanup).
set -euo pipefail
count=${1:-7}; sender=${2:-+15550071}; gap=${3:-3}; GATE_MS=${GATE_MS:-30}
out=${OUT:-/tmp/sms_sched_trace.$$.txt}
su() { adb shell "su -c '$1'" | tr -d '\r'; }
TR=/sys/kernel/debug/tracing
su "echo 0 > $TR/tracing_on; echo > $TR/trace; echo 2048 > $TR/buffer_size_kb; echo 1 > $TR/events/sched/sched_switch/enable; echo 1 > $TR/events/sched/sched_wakeup/enable; echo 1 > $TR/events/sched/sched_wakeup_new/enable"
adb shell input keyevent KEYCODE_WAKEUP; adb shell input keyevent KEYCODE_HOME; sleep 1
[ -n "$(adb shell pidof com.android.mms | tr -d '\r')" ] || { su "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SmsInject $sender sched_warm" >/dev/null; sleep 4; }
su "echo 1 > $TR/tracing_on"
for i in $(seq 1 "$count"); do
    su "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SmsInject $sender sched_run_$i" >/dev/null
    sleep "$gap"
done
su "echo 0 > $TR/tracing_on"
su "cat $TR/trace" > "$out"
su "echo 0 > $TR/events/sched/sched_switch/enable; echo 0 > $TR/events/sched/sched_wakeup/enable; echo 0 > $TR/events/sched/sched_wakeup_new/enable; echo > $TR/trace; echo 0 > $TR/tracing_on"
echo "trace: $out ($(wc -l < "$out") lines, overflow: $(grep -c 'LOST' "$out" || true))"
python3 - "$out" "$GATE_MS" <<'EOF'
import re, sys, collections, statistics
path, gate = sys.argv[1], int(sys.argv[2])
ts_re = re.compile(r'\s(\d+\.\d+):\s+(sched_\w+):\s(.*)$')
kv = lambda s: dict(re.findall(r'(\w+)=(\S+)', s))
jobs = {}      # tid -> stats
state = {}     # tid -> ('wait', t0) | ('run', t0) | None
cpu_of = {}    # tid -> cpu it is running on
others = collections.defaultdict(collections.Counter)
running = {}   # cpu -> (comm, prio)
def job(tid):
    return jobs.setdefault(tid, dict(run=0.0, wait=0.0, waits=0, prio=set(), first=None, last=None))
for line in open(path, errors='replace'):
    m = ts_re.search(line)
    if not m: continue
    t, ev, rest = float(m.group(1)), m.group(2), m.group(3)
    cpu = re.search(r'\[(\d+)\]', line); cpu = int(cpu.group(1)) if cpu else -1
    if ev in ('sched_wakeup', 'sched_wakeup_new'):
        d = kv(rest)
        if d.get('comm') == 'Mms':
            tid = int(d['pid']); j = job(tid); j['prio'].add(int(d['prio']))
            j['first'] = j['first'] or t; j['last'] = t
            if state.get(tid) is None: state[tid] = ('wait', t)
    elif ev == 'sched_switch':
        pre, nxt = rest.split('==>')
        p, n = kv(pre), kv(nxt)
        if p.get('prev_comm') == 'Mms':
            tid = int(p['prev_pid']); j = job(tid); j['prio'].add(int(p['prev_prio'])); j['last'] = t
            st = state.get(tid)
            if st and st[0] == 'run': j['run'] += t - st[1]
            state[tid] = ('wait', t) if p.get('prev_state', '').startswith('R') else None
        if n.get('next_comm') == 'Mms':
            tid = int(n['next_pid']); j = job(tid); j['prio'].add(int(n['next_prio']))
            j['first'] = j['first'] or t; j['last'] = t
            st = state.get(tid)
            if st and st[0] == 'wait':
                j['wait'] += t - st[1]; j['waits'] += 1
            state[tid] = ('run', t)
        running[cpu] = (n.get('next_comm'), n.get('next_prio'))
        # who runs on CPUs while an Mms thread is waiting
        for tid, st in state.items():
            if st and st[0] == 'wait' and n.get('next_comm') != 'Mms':
                others[tid][n.get('next_comm') + '/' + n.get('next_prio', '?')] += 1
rows = [(tid, j) for tid, j in sorted(jobs.items(), key=lambda kv: kv[1]['first'] or 0) if j['run'] > 0]
waits = []
for tid, j in rows:
    w = j['wait'] * 1000; r = j['run'] * 1000; waits.append(w)
    nices = sorted(p - 120 for p in j['prio'])
    top = ', '.join(f'{k} x{v}' for k, v in others[tid].most_common(4))
    print(f"job tid {tid} nice {nices} oncpu_ms {r:.1f} runqueue_wait_ms {w:.1f} ({j['waits']} waits) span_ms {(j['last']-j['first'])*1000:.0f}  ran instead: {top}")
if not rows:
    print('GATE NO-GO no Mms job thread in the trace'); sys.exit(1)
mw = statistics.median(waits); bgnice = any(p > 120 for _, j in rows for p in j['prio'])
print(f"runqueue_wait_ms: {' '.join(f'{w:.1f}' for w in waits)}")
verdict = 'GO' if (mw >= gate and bgnice) else 'NO-GO'
print(f"GATE {verdict} median_wait_ms {mw:.1f} (gate {gate}) jobs {len(rows)} background_nice {int(bgnice)} (no bg cpuctl/schedtune/cpuset on this kernel: nice is the only difference)")
EOF
