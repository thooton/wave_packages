#!/usr/bin/env python3
"""Exceptionally long messages stay whole and inline (no preview, reader or pagination), and the
helpers that keep them fast behave: the tall bubble's slices tile it exactly within the texture
limit, a long body's exact-width measure matches TextView's wrap_content width, and text recording follows the viewport. Runs the shipped Java with small android stubs."""
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
UI = ROOT / 'apps/BMms/java/com/android/mms/ui'
SOURCES = [UI / 'WaveTallBubble.java', UI / 'WaveLongBody.java']

STUBS = {
    'android.content.Context': '''public class Context {
    public android.content.res.Resources getResources() { return new android.content.res.Resources(); }
    public String getPackageName() { return "com.android.mms"; }
}''',
    'android.content.res.Resources': '''public class Resources {
    public int getIdentifier(String name, String type, String pkg) { return 0x7f0f0042; }
}''',
    'android.util.AttributeSet': 'public interface AttributeSet { int getAttributeResourceValue(String ns, String name, int def); }',
    'android.util.Log': 'public class Log { public static int w(String t, String m, Throwable e) { return 0; } }',
    'android.net.Uri': 'public class Uri { public static String encode(String s) { return s; } }',
    'android.os.Looper': 'public class Looper { public static Looper getMainLooper() { return new Looper(); } }',
    'android.os.Handler': '''public class Handler {
    public Handler(Looper l) {}
    public boolean post(Runnable r) { r.run(); return true; }
}''',
    'android.os.Process': '''public class Process {
    public static final int THREAD_PRIORITY_BACKGROUND = 10;
    public static void setThreadPriority(int p) {}
}''',
    'android.graphics.Rect': '''public class Rect {
    public int left, top, right, bottom;
    public Rect() {}
    public Rect(int l, int t, int r, int b) { set(l, t, r, b); }
    public Rect(Rect r) { set(r.left, r.top, r.right, r.bottom); }
    public void set(int l, int t, int r, int b) { left = l; top = t; right = r; bottom = b; }
    public int height() { return bottom - top; }
}''',
    'android.graphics.Canvas': '''import java.util.ArrayList;
public class Canvas {
    /** Each draw: {clipTop, clipBottom, drawnTop, drawnBottom} in canvas coordinates. */
    public final ArrayList<int[]> draws = new ArrayList<>();
    private final ArrayList<int[]> stack = new ArrayList<>();
    private int clipTop = Integer.MIN_VALUE, clipBottom = Integer.MAX_VALUE, dy;
    public int save() { stack.add(new int[]{clipTop, clipBottom, dy}); return stack.size(); }
    public void restoreToCount(int n) {
        int[] s = stack.get(n - 1);
        clipTop = s[0]; clipBottom = s[1]; dy = s[2];
        while (stack.size() >= n) stack.remove(stack.size() - 1);
    }
    public boolean clipRect(int l, int t, int r, int b) {
        clipTop = Math.max(clipTop, t + dy); clipBottom = Math.min(clipBottom, b + dy); return true;
    }
    public void translate(float x, float y) { dy += (int) y; }
    public boolean isHardwareAccelerated() { return true; }
    public void record(Rect bounds) {
        draws.add(new int[]{clipTop, clipBottom, bounds.top + dy, bounds.bottom + dy});
    }
}''',
    'android.graphics.drawable.Drawable': '''import android.graphics.*;
public abstract class Drawable {
    public interface Callback {}
    private final Rect bounds = new Rect();
    private Callback cb;
    public void setBounds(int l, int t, int r, int b) { bounds.set(l, t, r, b); }
    public void setBounds(Rect r) { bounds.set(r.left, r.top, r.right, r.bottom); }
    public Rect getBounds() { return bounds; }
    public Callback getCallback() { return cb; }
    public void setCallback(Callback c) { cb = c; }
    public abstract void draw(Canvas c);
}''',
    'android.graphics.drawable.DrawableWrapper': '''public abstract class DrawableWrapper extends Drawable implements Drawable.Callback {
    private final Drawable d;
    public DrawableWrapper(Drawable d) { this.d = d; }
    public Drawable getDrawable() { return d; }
}''',
    'android.view.ViewTreeObserver': '''public class ViewTreeObserver {
    public interface OnPreDrawListener { boolean onPreDraw(); }
    public OnPreDrawListener listener;
    public boolean isAlive() { return true; }
    public void addOnPreDrawListener(OnPreDrawListener l) { listener = l; }
    public void removeOnPreDrawListener(OnPreDrawListener l) { if (l == listener) listener = null; }
}''',
    'android.view.View': '''import android.content.Context;
import android.graphics.drawable.Drawable;
public class View {
    public static class MeasureSpec {
        public static final int UNSPECIFIED = 0, EXACTLY = 1 << 30, AT_MOST = 2 << 30;
        public static int makeMeasureSpec(int size, int mode) { return size | mode; }
        public static int getMode(int spec) { return spec & (3 << 30); }
        public static int getSize(int spec) { return spec & ~(3 << 30); }
    }
    public int height, y, invalidations;
    public View root;
    private final ViewTreeObserver observer = new ViewTreeObserver();
    public View() {}
    public View(Context c, android.util.AttributeSet a) {}
    public int getHeight() { return height; }
    public int getWidth() { return 200; }
    public View getRootView() { return root; }
    public boolean isAttachedToWindow() { return root != null; }
    public void getLocationInWindow(int[] l) { l[1] = y; }
    public void invalidate() { invalidations++; }
    public ViewTreeObserver getViewTreeObserver() { return observer; }
    public Drawable getBackground() { return null; }
    public void setBackgroundDrawable(Drawable d) {}
    protected void onSizeChanged(int w, int h, int ow, int oh) {}
}''',
    'android.widget.LinearLayout': '''public class LinearLayout extends android.view.View {
    public LinearLayout(android.content.Context c, android.util.AttributeSet a) {}
}''',
    'android.text.TextPaint': 'public class TextPaint {}',
    'android.text.Layout': '''public class Layout {
    /** Stub font: every char is 7 px wide. */
    public static float getDesiredWidth(CharSequence s, int start, int end, TextPaint p) { return 7f * (end - start); }
}''',
    'android.widget.TextView': '''import android.text.TextPaint;
public class TextView extends android.view.View {
    public enum BufferType { NORMAL, SPANNABLE, EDITABLE }
    public CharSequence text = "";
    public int maxWidth = Integer.MAX_VALUE, minWidth = 0, pad = 0;
    public CharSequence getText() { return text; }
    public int getMaxWidth() { return maxWidth; }
    public int getMinWidth() { return minWidth; }
    public int getCompoundPaddingLeft() { return pad; }
    public int getCompoundPaddingRight() { return pad; }
    public TextPaint getPaint() { return new TextPaint(); }
    /** TextView.onMeasure's width for a stub font (7 px per char, widest paragraph). */
    public int stockWidth(int spec, int suggested) {
        int mode = MeasureSpec.getMode(spec), size = MeasureSpec.getSize(spec);
        if (mode == MeasureSpec.EXACTLY) return size;
        int des = 0;
        for (String p : text.toString().split("\\n", -1)) des = Math.max(des, 7 * p.length());
        int width = des + 2 * pad;
        width = Math.min(width, maxWidth);
        width = Math.max(width, minWidth);
        width = Math.max(width, suggested);
        if (mode == MeasureSpec.AT_MOST) width = Math.min(size, width);
        return width;
    }
}''',
    'android.text.Spanned': '''public interface Spanned extends CharSequence {
    <T> T[] getSpans(int start, int end, Class<T> type);
    int getSpanStart(Object o); int getSpanEnd(Object o); int getSpanFlags(Object o);
}''',
    'android.text.Spannable': '''public interface Spannable extends Spanned {
    int SPAN_EXCLUSIVE_EXCLUSIVE = 33;
    void setSpan(Object o, int start, int end, int flags); void removeSpan(Object o);
}''',
    'android.text.SpannableStringInternal': '''import java.util.*;
abstract class SpannableStringInternal implements CharSequence {
    private final String s;
    private final LinkedHashMap<Object, int[]> spans = new LinkedHashMap<>();
    SpannableStringInternal(CharSequence s) {
        this.s = s.toString();
        if (s instanceof Spanned) {
            Spanned sp = (Spanned) s;
            for (Object o : sp.getSpans(0, sp.length(), Object.class))
                setSpan(o, sp.getSpanStart(o), sp.getSpanEnd(o), sp.getSpanFlags(o));
        }
    }
    public int length() { return s.length(); }
    public char charAt(int i) { return s.charAt(i); }
    public CharSequence subSequence(int a, int b) { return s.subSequence(a, b); }
    public String toString() { return s; }
    @SuppressWarnings("unchecked")
    public <T> T[] getSpans(int start, int end, Class<T> type) {
        ArrayList<Object> out = new ArrayList<>();
        for (Map.Entry<Object, int[]> e : spans.entrySet())
            if (type.isInstance(e.getKey()) && e.getValue()[0] < end && e.getValue()[1] > start) out.add(e.getKey());
        return out.toArray((T[]) java.lang.reflect.Array.newInstance(type, out.size()));
    }
    public int getSpanStart(Object o) { return spans.get(o)[0]; }
    public int getSpanEnd(Object o) { return spans.get(o)[1]; }
    public int getSpanFlags(Object o) { return spans.get(o)[2]; }
    /* package */ void setSpan(Object o, int a, int b, int f) { spans.put(o, new int[]{a, b, f}); }
    /* package */ void removeSpan(Object o) { spans.remove(o); }
}''',
    'android.text.SpannableString': '''public class SpannableString extends SpannableStringInternal implements Spannable {
    public SpannableString(CharSequence s) { super(s); }
    public void setSpan(Object o, int a, int b, int f) { super.setSpan(o, a, b, f); }
    public void removeSpan(Object o) { super.removeSpan(o); }
}''',
    'android.text.SpannedString': '''public final class SpannedString extends SpannableStringInternal implements Spanned {
    public SpannedString(CharSequence s) { super(s); }
}''',
    'android.text.style.URLSpan': '''public class URLSpan {
    private final String url;
    public URLSpan(String url) { this.url = url; }
    public String getURL() { return url; }
}''',
    'android.text.util.Linkify': '''import android.text.*;
import android.text.style.URLSpan;
import java.util.regex.*;
public class Linkify {
    public static final int WEB_URLS = 1, EMAIL_ADDRESSES = 2, PHONE_NUMBERS = 4, MAP_ADDRESSES = 8;
    public static boolean addLinks(Spannable s, int mask) {
        Matcher m = Pattern.compile("https?://\\\\S+").matcher(s.toString());
        while (m.find()) s.setSpan(new URLSpan(m.group()), m.start(), m.end(), Spannable.SPAN_EXCLUSIVE_EXCLUSIVE);
        return true;
    }
}''',
    'com.android.mms.ui.WaveStreetAddress': '''import java.util.regex.*;
public class WaveStreetAddress {
    public static Matcher matches(CharSequence s) { return Pattern.compile("\\\\d+ Main St").matcher(s); }
}''',
    'com.android.mms.ui.WaveComposePerf': '''public class WaveComposePerf {
    public static class RowTextView extends android.widget.TextView {
        public void onLinks(String key, int mask, WaveLongBody.Links links) {}
    }
}''',
}

TEST = r'''package com.android.mms.ui;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.text.*;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import android.view.View.MeasureSpec;
import android.widget.TextView;

public class CheckLongMessage {
    static class Shape extends Drawable {
        public void draw(Canvas c) {
            Rect b = getBounds();
            if (b.height() > 4096) throw new AssertionError("texture too tall: " + b.height());
            c.record(b);
        }
    }

    static void tiles(int top, int height) {
        Shape shape = new Shape();
        shape.setBounds(0, top, 200, top + height);
        Drawable d = WaveTallBubble.adjust(shape, height);
        assert (d instanceof WaveTallBubble.Sliced) == (height > WaveTallBubble.TALL) : height;
        assert WaveTallBubble.adjust(d, 100) == shape : "short again: the stock drawable";
        d.setBounds(0, top, 200, top + height);
        Canvas c = new Canvas();
        d.draw(c);
        int y = top;
        for (int[] s : c.draws) {
            if (height <= WaveTallBubble.TALL) { assert s[2] == top && s[3] == top + height; y = top + height; break; }
            assert s[0] == y : "slices tile the bubble: gap or overlap at " + y;
            assert s[1] > s[0];
            // Each slice shows the shape's straight middle unless it holds a real end.
            assert s[2] < s[0] || s[0] == top : "top corner shown mid-bubble at " + s[0];
            assert s[3] > s[1] || s[1] == top + height : "bottom corner shown mid-bubble at " + s[1];
            if (s[0] == top) assert s[2] == top;
            if (s[1] == top + height) assert s[3] == top + height;
            y = s[1];
        }
        assert y == top + height : "covers to the bottom";
        assert shape.getBounds().top == top && shape.getBounds().height() == height : "bounds restored";
    }

    static void width(String text, int spec, int max, int min, int pad, int suggested) {
        TextView tv = new TextView();
        tv.text = text; tv.maxWidth = max; tv.minWidth = min; tv.pad = pad;
        int stock = tv.stockWidth(spec, suggested);
        int ours = WaveLongBody.exactWidth(tv, spec, suggested);
        if (ours != spec) {
            assert MeasureSpec.getMode(ours) == MeasureSpec.EXACTLY;
            assert MeasureSpec.getSize(ours) == stock : "exact width " + MeasureSpec.getSize(ours) + " != stock " + stock;
        }
        assert tv.stockWidth(ours, suggested) == stock;
    }

    public static void main(String[] args) {
        for (int h : new int[]{10, 2048, 2049, 3000, 4096, 4097, 5000, 10000, 37123, 65000}) {
            tiles(0, h);
            tiles(7, h);
        }

        StringBuilder b = new StringBuilder();
        for (int i = 0; i < 300; i++) b.append("Line ").append(i).append(" of a synthetic body.\n");
        String body = b.toString();
        assert WaveLongBody.isLong(body) && !WaveLongBody.isLong("short") && !WaveLongBody.isLong(null);
        assert !WaveLongBody.isLong(body.substring(0, WaveLongBody.LONG_CHARS - 1));
        int atMost = MeasureSpec.makeMeasureSpec(200, MeasureSpec.AT_MOST);
        for (String t : new String[]{body, "x\n" + body, "short\nlines", body.replace("\n", " ")}) {
            for (int pad : new int[]{0, 6})
                for (int max : new int[]{Integer.MAX_VALUE, 150, 500})
                    for (int spec : new int[]{atMost, MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
                            MeasureSpec.makeMeasureSpec(180, MeasureSpec.EXACTLY)})
                        width(t, spec, max, 0, pad, 0);
        }

        String linked = body + "See https://www.example.org/a and 12 Main St.";
        int mask = Linkify.WEB_URLS | Linkify.MAP_ADDRESSES;
        WaveLongBody.Links links = WaveLongBody.computeLinks(linked, mask);
        assert links.count() == 2 : links.count();
        SpannableString source = new SpannableString(linked);
        int street = linked.indexOf("12 Main St");
        source.setSpan(new URLSpan("https://www.example.org/original"), street, street + 10, 33);
        CharSequence pending = WaveLongBody.shown(source, mask, null);
        assert pending instanceof SpannedString && pending.toString().equals(linked);
        assert ((Spanned) pending).getSpans(0, pending.length(), URLSpan.class).length == 0;
        Spanned shown = (Spanned) WaveLongBody.shown(source, mask, links);
        URLSpan[] spans = shown.getSpans(0, shown.length(), URLSpan.class);
        assert spans.length == 2 && spans[0].getURL().equals("https://www.example.org/a")
                && spans[1].getURL().equals("geo:0,0?q=12 Main St");
        assert shown.toString().equals(linked) : "the text itself is never changed";

        int streetsOnly = Linkify.MAP_ADDRESSES;
        Spanned explicit = (Spanned) WaveLongBody.shown(source, streetsOnly,
                WaveLongBody.computeLinks(linked, streetsOnly));
        spans = explicit.getSpans(0, explicit.length(), URLSpan.class);
        assert spans.length == 1 && spans[0].getURL().endsWith("/original") : "explicit link takes priority";

        TextView tall = new TextView();
        tall.height = 7451;
        tall.root = new android.view.View();
        tall.root.height = 320;
        tall.y = -5000;
        WaveLongBody.Window window = new WaveLongBody.Window(tall);
        Canvas canvas = new Canvas();
        assert window.clip(canvas);
        canvas.record(new Rect(0, 0, 200, tall.height));
        assert canvas.draws.get(0)[0] == 4680 && canvas.draws.get(0)[1] == 5640;
        window.restore(canvas);
        assert tall.getViewTreeObserver().listener == window;
        tall.y -= 320;
        assert window.onPreDraw() && tall.invalidations == 0;
        tall.y--;
        assert window.onPreDraw() && tall.invalidations == 1;
        assert window.clip(canvas);
        window.restore(canvas);
        tall.y = 0;
        assert window.onPreDraw() && tall.invalidations == 2 : "a jump to the other end must redraw";
        tall.height = 100;
        assert !window.clip(canvas) && tall.getViewTreeObserver().listener == null;
        System.out.println("ok");
    }
}
'''


def check_sources():
    perf = (UI / 'WaveComposePerf.java').read_text(encoding='utf-8')
    # The whole body stays in the row: no preview, reader or pagination anywhere.
    for gone in ('WaveLongMessage', 'WaveLongText'):
        assert not (UI / (gone + '.java')).exists(), gone
    smali = ROOT / 'apps/BMms/apktool/smali'
    hits = [p for p in smali.rglob('*.smali') if re.search(r'WaveLong(Message|Text)', p.read_text(errors='replace'))]
    assert not hits, hits
    body = (UI / 'WaveLongBody.java').read_text(encoding='utf-8')
    for banned in ('substring(', 'subSequence(', 'setMaxLines', 'setEllipsize', 'Intent'):
        assert banned not in body, banned
    # Long bodies take the cached-links path; everything shorter keeps the old one.
    assert 'WaveLongBody.isBodyView(getId())' in perf
    assert 'WaveLongBody.isLong(text)' in perf
    assert 'key.equals(longKey)' in perf  # recycled rows must not get the previous body's links
    assert 'WaveTallBubble.isBlock(' in perf and 'new WaveTallBubble.Block(' in perf


def main():
    check_sources()
    with tempfile.TemporaryDirectory() as work:
        work = Path(work)
        for name, source in STUBS.items():
            path = work / (name.replace('.', '/') + '.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('package ' + name.rsplit('.', 1)[0] + ';\n' + source, encoding='utf-8')
        test = work / 'com/android/mms/ui/CheckLongMessage.java'
        test.write_text(TEST, encoding='utf-8')
        subprocess.run(['javac', '-nowarn', '-encoding', 'UTF-8', '-d', str(work / 'out'), *map(str, SOURCES),
                        *map(str, work.rglob('*.java'))], check=True)
        out = subprocess.check_output(['java', '-ea', '-cp', str(work / 'out'),
                                       'com.android.mms.ui.CheckLongMessage'], encoding='utf-8')
        assert out.strip() == 'ok', out
    print('long_message_test: OK')


if __name__ == '__main__':
    main()
