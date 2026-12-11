#!/usr/bin/env python3
"""tools/testing/sms_latency.py: incoming SMS latency on the phone, from a synthetic SMS-DELIVER
(SmsInject, no SIM or radio) to the stored row, the visible list refresh and the notification.

  sms_latency.py [--runs N] [--modes background,inbox,thread,cold] [--from +15550071]
                 [--burst K --gap MS] [--out results.json] [--cleanup]

Per run, milliseconds after SmsInject logs `deliver` (device wall clock, logcat -v epoch):
  stored    the SMS row's `date` (SmsReceiverService.extractContentValues, just before the insert)
  enqueue   system event `notification_enqueue` for Messages' new-message notification (id 123)
  alert     system event `notification_alert` for it (sound/vibration/light: the "ring")
  list      inbox mode: first opt-in `WaveLaunch inbox_cursor` after the SMS (requery delivered to
            the main thread; the swapped list draws on the next frame). thread mode: first
            `history_received` (the open conversation's requery).
Checks per run: the SMS is stored exactly once; background/inbox/cold post exactly one
notification and one alert; an open conversation posts none (stock in-conversation sound;
read_in_thread records whether it was marked read, which 1.9.26 doesn't do while it stays open);
no FATAL or ANR for com.android.mms. --burst K injects K SMS GAP ms apart and checks that all K
are stored once, in order, each with one notification.

Modes: background (HOME pressed, process alive), inbox (ConversationList in front), thread (the
sender's conversation open), cold (process killed, HOME). The first run of each mode is a warm-up
and isn't counted. Before each run the fixture sender's earlier SMS are marked seen and read, so
every run starts from the same unseen state. Only rows from the fixture sender are touched;
--cleanup deletes them and clears the switches. Needs ANDROID_SERIAL (oak adb connect), root,
tools/testing/push.sh, screen on and unlocked.
"""
import argparse, json, os, random, re, shlex, statistics, subprocess, sys, time

PKG = "com.android.mms"
LINE = re.compile(r"^\s*(\d+\.\d+)\s+(\d+)\s+(\d+)\s+([VDIWEFS])\s+(.*?)\s*:\s(.*)$")


def adb(*args, check=False, timeout=60):
    r = subprocess.run(["adb", *args], capture_output=True, text=True, timeout=timeout)
    if check and r.returncode:
        sys.exit(f"adb {' '.join(args)} failed: {r.stderr.strip()}")
    return r.stdout


def su(cmd, timeout=60):
    return adb("shell", "su -c " + shlex.quote(cmd), timeout=timeout)


def query(where, projection="_id:thread_id:date:read:seen:body"):
    out = su(f"content query --uri content://sms --projection {projection} --where {shlex.quote(where)}"
             " --sort '_id ASC'")
    rows = []
    for line in out.splitlines():
        if not line.startswith("Row:"):
            continue
        row = {}
        for part in re.finditer(r"(\w+)=(.*?)(?=, \w+=|$)", line.split(" ", 2)[2]):
            row[part.group(1)] = part.group(2)
        rows.append(row)
    return rows


def logs():
    out = adb("logcat", "-d", "-v", "epoch", "-b", "main", "-b", "system", "-b", "events", "-b", "crash")
    res = []
    for line in out.splitlines():
        m = LINE.match(line)
        if m:
            res.append((float(m.group(1)) * 1000, m.group(5), m.group(6)))
    return res


def inject(sender, body, count=1, gap=0):
    su(f"CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin SmsInject {sender} "
       f"{shlex.quote(body)} {count} {gap}")


def thread_of(sender):
    rows = query(f"address='{sender}'", "thread_id")
    return rows[-1]["thread_id"] if rows else None


def mark_seen(sender):
    su(f"content update --uri content://sms --bind seen:i:1 --bind read:i:1 "
       f"--where {shlex.quote(f'address={chr(39)}{sender}{chr(39)} AND (seen=0 OR read=0)')}")


def screen(mode, sender):
    adb("shell", "input", "keyevent", "KEYCODE_WAKEUP")
    if mode == "cold":
        su(f"kill $(pidof {PKG})")
        time.sleep(2)
        adb("shell", "input", "keyevent", "KEYCODE_HOME")
    elif mode == "background":
        adb("shell", "input", "keyevent", "KEYCODE_HOME")
    elif mode == "inbox":
        # NEW_TASK|CLEAR_TASK: the inbox itself on top, not a conversation left open in its task
        su(f"am start -W -f 0x10008000 -n {PKG}/.ui.ConversationList")
    elif mode == "thread":
        tid = thread_of(sender)
        su(f"am start -W -n {PKG}/.ui.ComposeMessageActivity -d content://mms-sms/conversations/{tid}")
    time.sleep(2.5)


def is_notify(tag, msg):
    return tag == "notification_enqueue" and f",{PKG},123," in msg


def is_alert(tag, msg):
    return tag == "notification_alert" and f"|{PKG}|123|" in msg


def one_run(mode, sender, token, count=1, gap=0):
    adb("logcat", "-b", "all", "-c")
    bodies = [token] if count == 1 else [f"{token} #{i + 1}" for i in range(count)]
    inject(sender, token, count, gap)
    want_notify = mode != "thread"
    deadline = time.time() + 15 + count * gap / 1000
    while time.time() < deadline:
        L = logs()
        n = sum(1 for _, t, m in L if is_notify(t, m))
        lst = any(t == "WaveLaunch" and m.strip() in ("inbox_cursor", "history_received") for _, t, m in L)
        if want_notify and n >= count and (mode != "inbox" or lst):
            break
        if not want_notify and lst:
            break
        time.sleep(0.3)
    time.sleep(1.5)  # late duplicates / extra notifications
    L = logs()
    t0s = [ts for ts, t, m in L if t == "SmsInject" and m.startswith("deliver ")]
    rows = query(f"address='{sender}' AND body LIKE {shlex.quote(token + '%')}")
    r = {"mode": mode, "count": count, "ok": True, "problems": []}
    if len(t0s) != count:
        r["problems"].append(f"{len(t0s)} deliver marks")
    stored = [x for x in rows if x.get("body") in bodies]
    if len(stored) != count or len(rows) != count:
        r["problems"].append(f"stored {len(stored)}/{count} (rows {len(rows)})")
    if [x["body"] for x in stored] != bodies:
        r["problems"].append("order")
    t0 = t0s[0] if t0s else None
    notes = [ts for ts, t, m in L if is_notify(t, m)]
    alerts = [ts for ts, t, m in L if is_alert(t, m)]
    if want_notify and (len(notes) != count or len(alerts) != count):
        r["problems"].append(f"notifications {len(notes)} alerts {len(alerts)} (want {count})")
    if not want_notify and (notes or alerts):
        r["problems"].append(f"open thread got notifications {len(notes)} alerts {len(alerts)}")
    if not want_notify:  # 1.9.26 leaves it unread while the thread is open: recorded, compared A/B
        r["read_in_thread"] = all(x.get("read") == "1" for x in stored)
    if any(("FATAL EXCEPTION" in m or "ANR in " + PKG in m) for _, t, m in L):
        r["problems"].append("FATAL/ANR")
    if t0 is not None and count == 1:
        if stored:
            r["stored"] = int(stored[0]["date"]) - t0
        if notes:
            r["enqueue"] = notes[0] - t0
        if alerts:
            r["alert"] = alerts[0] - t0
        marks = [ts for ts, t, m in L if t == "WaveLaunch" and ts > t0
                 and m.strip() == ("inbox_cursor" if mode == "inbox" else "history_received")]
        if mode in ("inbox", "thread") and marks:
            r["list"] = marks[0] - t0
        elif mode in ("inbox", "thread"):
            r["problems"].append("no list refresh mark")
    if count > 1 and t0s and notes:
        r["last_enqueue_after_last_deliver"] = notes[-1] - t0s[-1]
    r["ok"] = not r["problems"]
    return r


def summary(vals):
    vals = sorted(vals)
    if not vals:
        return None
    q = statistics.quantiles(vals, n=4) if len(vals) > 1 else [vals[0]] * 3
    return {"n": len(vals), "median": round(statistics.median(vals)), "min": round(vals[0]),
            "max": round(vals[-1]), "q1": round(q[0]), "q3": round(q[2])}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=7)
    ap.add_argument("--modes", default="background,inbox,thread,cold")
    ap.add_argument("--from", dest="sender", default="+15550071")
    ap.add_argument("--burst", type=int, default=0)
    ap.add_argument("--gap", type=int, default=300)
    ap.add_argument("--out")
    ap.add_argument("--label", default="")
    ap.add_argument("--cleanup", action="store_true")
    a = ap.parse_args()
    if a.cleanup:
        n = query(f"address='{a.sender}'", "_id")
        # The provider silently ignores root's delete (WRITE_SMS app op): delete as shell with the
        # op allowed for the moment, then put it back to default.
        adb("shell", "appops", "set", "com.android.shell", "WRITE_SMS", "allow")
        adb("shell", "content delete --uri content://sms --where "
            + shlex.quote(f"address='{a.sender}'"))
        adb("shell", "appops", "set", "com.android.shell", "WRITE_SMS", "default")
        su("setprop log.tag.WaveLaunch ''")
        su(f"am start -W -n {PKG}/.ui.ConversationList")  # stock clears the Messages notification
        time.sleep(2)
        adb("shell", "input", "keyevent", "KEYCODE_HOME")
        print(f"deleted {len(n)} fixture SMS from {a.sender}; left {len(query(f'address={chr(39)}{a.sender}{chr(39)}', '_id'))}")
        return
    adb("shell", "svc", "power", "stayon", "true")
    adb("shell", "wm", "dismiss-keyguard")
    su("setprop log.tag.WaveLaunch DEBUG")
    su(f"kill $(pidof {PKG})")  # WaveLaunch reads the switch at class init
    time.sleep(2)
    if not thread_of(a.sender):  # fixture thread for the thread mode
        inject(a.sender, "fixture seed")
        time.sleep(3)
    mark_seen(a.sender)
    tag = f"{random.randrange(1 << 20):05x}"
    results = []
    for mode in a.modes.split(","):
        for i in range(a.runs + 1):
            mark_seen(a.sender)
            screen(mode, a.sender)
            if a.burst:
                r = one_run(mode, a.sender, f"burst {tag} {mode} {i}", a.burst, a.gap)
            else:
                r = one_run(mode, a.sender, f"lat {tag} {mode} {i}")
            r["warmup"] = i == 0
            results.append(r)
            print(json.dumps(r), flush=True)
    adb("shell", "input", "keyevent", "KEYCODE_HOME")
    mark_seen(a.sender)
    out = {"label": a.label, "results": results, "summary": {}}
    for mode in a.modes.split(","):
        rs = [r for r in results if r["mode"] == mode and not r["warmup"]]
        out["summary"][mode] = {k: summary([r[k] for r in rs if k in r])
                                for k in ("stored", "enqueue", "alert", "list")}
        out["summary"][mode]["failed_checks"] = sum(1 for r in rs if not r["ok"])
    print(json.dumps(out["summary"], indent=1))
    if a.out:
        with open(a.out, "w") as f:
            json.dump(out, f, indent=1)


if __name__ == "__main__":
    main()
