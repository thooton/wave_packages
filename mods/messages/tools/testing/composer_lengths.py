#!/usr/bin/env python3
"""Composer counter at SMS boundaries on the phone (docs/fixes/performance/composer-typing.md).

  tools/testing/composer_lengths.py THREAD ADDRESS [--label X]

THREAD/ADDRESS: a synthetic test conversation (composer_setup.sh seed +1555... 3 0). For each case
the conversation's SMS draft is set (ComposerDraft, smsinject.dex) to synthetic text just below a
boundary (GSM 7-bit, GSM extension table, UCS-2, emoji, Latin-1, Turkish, CJK, multipart), the
app is restarted (it reads drafts written by others only at start), the conversation is opened, one
key typed and deleted (so the change's one-time length self-check has run), and keys are typed one at a time; after each key the visible counter, the
SMS/MMS send button(s) and the composer length are read from a uiautomator dump. Then the typed
keys are erased and the draft cleared. Run it on two builds and diff the LEN lines: the counter,
segment count, SMS/MMS state and text must be identical. Prints no message content beyond the
synthetic case names. Needs push.sh and WRITE_SMS appops for the shell (set and reset here).
"""
import argparse, hashlib, html, re, subprocess, sys, time

APP = "com.android.mms"
FILL = "draft words for typing tests on the keypad phone "

def ascii_text(n):
    return (FILL * (n // len(FILL) + 1))[:n]

CASES = [
    ("gsm_160", ascii_text(158), "abc"),                         # 159, 160, 161 septets
    ("gsm_306", ascii_text(304), "abc"),                         # 2 -> 3 segments
    ("gsm_multipart_1071", ascii_text(1069), "abc"),             # 7 -> 8 segments
    ("gsm_ext_euro_160", "\u20ac" * 79, "abc"),                  # 2 septets each
    ("gsm_ext_brackets_160", "{[~]}|^\\" * 9 + ascii_text(14), "abc"),
    ("latin1_160", "\u00e9" * 158, "abc"),                       # GSM basic, not ASCII
    ("ucs2_cyrillic_70", "\u0414" * 68, "abc"),                  # UCS-2: 70 per SMS
    ("ucs2_cyrillic_134", "\u0414" * 132, "abc"),                # 67 per part
    ("ucs2_emoji_70", "\U0001F600" * 34, "abc"),                 # surrogate pairs
    ("turkish_mix", "\u00e7\u015f\u011f\u0131 " * 31 + "ab", "abc"),
    ("cjk_70", "\u4f60" * 68, "abc"),
    ("mixed_long", ascii_text(500) + "\u00e9", "abc"),
]

def sh(cmd):
    return subprocess.run(["adb", "shell", cmd], capture_output=True, text=True).stdout

def draft(*args):
    run = "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ComposerDraft " + " ".join(args)
    if args[0] in ("get", "sent"):   # reads: root, from the database (drafts are hidden from the provider)
        run = "su -c '%s'" % run
    return sh(run).strip()

def key(text, gap=0):
    sh("CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin KeyInject '%s' %d" % (text, gap))

def ui():
    sh("uiautomator dump /sdcard/composer_lengths.xml >/dev/null")
    x = subprocess.run(["adb", "exec-out", "cat /sdcard/composer_lengths.xml"], capture_output=True).stdout.decode("utf-8", "replace")
    sh("rm -f /sdcard/composer_lengths.xml")
    nodes = re.findall(r"<node [^>]*>", x)
    attr = lambda n, a: html.unescape((re.search(r' %s="([^"]*)"' % a, n) or [None, ""])[1])
    comp = [attr(n, "text") for n in nodes if "embedded_text_editor" in attr(n, "resource-id")]
    counter = [attr(n, "text") for n in nodes if "text_counter" in attr(n, "resource-id")]
    send = [(attr(n, "resource-id").split("/")[-1], attr(n, "text")[:8], attr(n, "enabled"))
            for n in nodes if "send" in attr(n, "resource-id").split("/")[-1]]
    return comp, counter, send

def open_thread(t, fresh=False):
    if fresh:   # the app notices drafts written by others only when it starts: restart it and let
        sh("am force-stop %s" % APP)   # the inbox rebuild its draft cache before opening the thread
        sh("am start -n %s/.ui.ConversationList >/dev/null" % APP)
        time.sleep(4)
    sh("am start -f 0x10008000 -a android.intent.action.VIEW -d content://mms-sms/conversations/%s -n %s/.ui.ComposeMessageActivity >/dev/null" % (t, APP))
    for _ in range(20):
        if "ComposeMessageActivity" in sh("dumpsys window | grep mCurrentFocus"):
            break
        time.sleep(0.5)
    time.sleep(3)

def back():
    sh("input keyevent KEYCODE_BACK")
    time.sleep(2.5)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("thread"); ap.add_argument("address"); ap.add_argument("--label", default="")
    a = ap.parse_args()
    if not re.fullmatch(r"\+1555\d+", a.address):
        sys.exit("use a +1555 test number")
    sh("appops set com.android.shell WRITE_SMS allow")
    lines, bad = [], 0
    try:
        for name, body, keys in CASES:
            if body:
                draft("set", a.thread, a.address, body.encode("utf-8").hex())
            else:
                draft("clear", a.thread)
            open_thread(a.thread, fresh=True)
            key("x\\b", 100)   # a key and its deletion first: the process's length self-check runs
            time.sleep(0.5)
            comp, counter, send = ui()
            base = len(comp[0]) if comp else -1
            ok = base == len(body)
            if not ok:
                bad += 1
                lines.append("LEN %s INVALID draft not loaded (composer %d, want %d)" % (name, base, len(body)))
            else:
                lines.append("LEN %s +0 composer=%d counter=%r send=%r" % (name, base, counter, send))
                for i, k in enumerate(keys, 1):
                    key(k)
                    time.sleep(0.3)
                    comp, counter, send = ui()
                    n = len(comp[0]) if comp else -1
                    if n != len(body) + i:
                        bad += 1
                    lines.append("LEN %s +%d composer=%d counter=%r send=%r" % (name, i, n, counter, send))
                key("\\b" * len(keys), 30)
            back()
            draft("clear", a.thread)
    finally:
        draft("clear", a.thread)
        sh("appops set com.android.shell WRITE_SMS default")
    for l in lines:
        print(a.label, l)
    digest = hashlib.sha1("\n".join(lines).encode()).hexdigest()[:12]
    print("%s composer_lengths: %d cases, %d lines, %d bad, digest %s" % (a.label, len(CASES), len(lines), bad, digest))

if __name__ == "__main__":
    main()
