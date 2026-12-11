#!/usr/bin/env python3
"""Run the real attachment open hook (WaveAttachOpen) on the host with fake Android classes:
conversation rows start the viewer directly with the stock request code; other callers, the
vCard/vCalendar shortcut, non-MMS URIs, launch failures and the stock switch take the stock path.
Also checks that the MessageUtils hook is the first instruction of viewMmsMessageAttachment."""
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PKG = 'com/android/mms/ui/'
MOCKS = {
    'android/app/Activity.java': 'package android.app; public class Activity extends android.content.Context {}',
    'android/content/Context.java': 'package android.content; public class Context {}',
    'android/os/SystemClock.java': """package android.os;
        public class SystemClock { public static long uptimeMillis() { return 1; } }""",
    'android/util/Log.java': """package android.util;
        public class Log { public static final int DEBUG = 3;
            public static boolean isLoggable(String t, int l) { return true; }
            public static int d(String t, String m) { return 0; }
            public static int w(String t, String m, Throwable e) { return 0; } }""",
    'android/net/Uri.java': """package android.net;
        public class Uri { final String scheme, authority;
            public Uri(String s, String a) { scheme = s; authority = a; }
            public String getScheme() { return scheme; } public String getAuthority() { return authority; } }""",
    'com/android/mms/wave/Wave.java': """package com.android.mms.wave;
        public final class Wave { public static volatile String stock = "";
            public static String prop(String k) { return "debug.wave.attach.stock".equals(k) ? stock : ""; } }""",
    'com/android/mms/model/SlideModel.java': """package com.android.mms.model;
        public class SlideModel { public boolean vcard, vcal;
            public boolean hasVcard() { return vcard; } public boolean hasVcal() { return vcal; } }""",
    'com/android/mms/model/SlideshowModel.java': """package com.android.mms.model;
        public class SlideshowModel { public final java.util.List<SlideModel> slides = new java.util.ArrayList<>();
            public boolean isSimple() { return slides.size() == 1; } public SlideModel get(int i) { return slides.get(i); } }""",
    PKG + 'ComposeMessageActivity.java': 'package com.android.mms.ui; public class ComposeMessageActivity extends android.app.Activity {}',
    PKG + 'MessageUtils.java': """package com.android.mms.ui;
        public class MessageUtils { public static int launches, lastCode; public static boolean fail;
            public static void launchSlideshowActivity(android.content.Context c, android.net.Uri u, int code) {
                assert c instanceof ComposeMessageActivity;
                if (fail) throw new RuntimeException("no activity"); launches++; lastCode = code; } }""",
    PKG + 'CheckAttachOpen.java': """package com.android.mms.ui;
import android.net.Uri;
import com.android.mms.model.*;
import com.android.mms.wave.Wave;

public class CheckAttachOpen {
    public static void main(String[] a) {
        ComposeMessageActivity cma = new ComposeMessageActivity();
        Uri mms = new Uri("content", "mms");
        SlideshowModel photo = new SlideshowModel();
        photo.slides.add(new SlideModel());
        assert WaveAttachOpen.view(cma, mms, photo, 1) && MessageUtils.launches == 1 && MessageUtils.lastCode == 1;
        assert WaveAttachOpen.view(cma, mms, null, 6) && MessageUtils.launches == 2 && MessageUtils.lastCode == 6;
        // Slideshow editors and the mailbox list persist drafts first: stock.
        assert !WaveAttachOpen.view(new android.app.Activity(), mms, photo, 1);
        assert !WaveAttachOpen.view(cma, new Uri("content", "mms-sms"), photo, 1);
        assert !WaveAttachOpen.view(cma, new Uri("file", "mms"), photo, 1);
        assert !WaveAttachOpen.view(cma, null, photo, 1);
        SlideshowModel vcard = new SlideshowModel();
        SlideModel s = new SlideModel(); s.vcard = true; vcard.slides.add(s);
        assert !WaveAttachOpen.view(cma, mms, vcard, 3);
        s.vcard = false; s.vcal = true;
        assert !WaveAttachOpen.view(cma, mms, vcard, 3);
        assert MessageUtils.launches == 2;
        // Development switch.
        Wave.stock = "1"; assert !WaveAttachOpen.view(cma, mms, photo, 1) && WaveAttachOpen.stockDecode();
        Wave.stock = "open"; assert !WaveAttachOpen.view(cma, mms, photo, 1) && !WaveAttachOpen.stockDecode();
        Wave.stock = "decode"; assert WaveAttachOpen.view(cma, mms, photo, 1) && WaveAttachOpen.stockDecode();
        Wave.stock = ""; assert !WaveAttachOpen.stockOpen() && !WaveAttachOpen.stockDecode();
        // A failed launch falls back to stock.
        MessageUtils.fail = true;
        assert !WaveAttachOpen.view(cma, mms, photo, 1);
    }
}""",
}

smali = (ROOT / 'apps/BMms/apktool/smali/com/android/mms/ui/MessageUtils.smali').read_text()
m = re.search(r'\.method public static viewMmsMessageAttachment\(Landroid/app/Activity;Landroid/net/Uri;'
              r'Lcom/android/mms/model/SlideshowModel;ILcom/android/mms/ui/AsyncDialog;\)V\n(.*?)\.end method',
              smali, re.S)
assert m, 'viewMmsMessageAttachment not found'
body = [l.strip() for l in m[1].splitlines() if l.strip() and not l.strip().startswith(('.', '#'))]
assert body[0].startswith('invoke-static {p0, p1, p2, p3}, Lcom/android/mms/ui/WaveAttachOpen;->view('), body[:2]
assert body[1:4] == ['move-result v0', 'if-eqz v0, :wave_attach_open_stock', 'return-void'], body[:5]

with tempfile.TemporaryDirectory() as temp:
    root = Path(temp)
    for name, content in MOCKS.items():
        file = root / name
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(content)
    subprocess.run(['javac', '-nowarn', '-d', temp, *map(str, root.rglob('*.java')),
                    str(ROOT / 'apps/BMms/java' / PKG / 'WaveAttachOpen.java')], check=True)
    subprocess.run(['java', '-ea', '-cp', temp, 'com.android.mms.ui.CheckAttachOpen'], check=True)
print('PASS: conversation rows open attachments directly; editors, vCards and the stock switch keep the stock path')
