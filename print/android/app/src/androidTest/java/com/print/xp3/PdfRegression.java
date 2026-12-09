package com.print.xp3;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.pdf.PdfRenderer;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.print.xp3.raster.Back;
import com.print.xp3.raster.Format;
import com.print.xp3.raster.Frame;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.Locale;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import java.util.function.BooleanSupplier;

/** On-device regression: run on API 27, whose stock renderer skips these PDF layers. */
public final class PdfRegression extends Instrumentation {
    @Override
    public void onCreate(Bundle args) {
        super.onCreate(args);
        start();
    }

    @Override
    public void onStart() {
        Bundle result = new Bundle();
        try {
            runChecks();
            result.putString("stream", "\nPASS: stock baseline, Preview UI, direct PDF over loopback, and raster rows\n");
            finish(Activity.RESULT_OK, result);
        } catch (Exception | AssertionError e) {
            result.putString("stream", "\nFAIL: " + Log.getStackTraceString(e));
            finish(Activity.RESULT_CANCELED, result);
        }
    }

    private void runChecks() throws Exception {
        Context context = getTargetContext();
        Pages.start(context);
        File form = File.createTempFile("sample-form", ".pdf", context.getCacheDir());
        File plain = File.createTempFile("plain", ".pdf", context.getCacheDir());
        try {
            fixture(form, true);
            fixture(plain, false);
            try (PdfSource unchanged = PdfSource.open(context, plain)) {
                require(unchanged.file.equals(plain), "plain PDFs must be sent unchanged");
            }
            if (android.os.Build.VERSION.SDK_INT == 27) {
                Bitmap stock = render(form);
                try {
                    band(stock, 25, true, "stock static text");
                    band(stock, 71, false, "stock widget omission");
                    band(stock, 121, false, "stock value without an appearance");
                    band(stock, 171, false, "stock annotation omission");
                } finally {
                    stock.recycle();
                }
            }
            preview(context, form, plain);
            File direct;
            try (PdfDocument document = new PdfDocument(context, form)) {
                require(document.pages() == 2, "page count");
                direct = document.printFile();
                require(!direct.equals(form), "static copy selected for direct PDF");
                Bitmap bitmap = render(direct);
                try {
                    checkRendered(bitmap);
                } finally {
                    bitmap.recycle();
                }
                directPrint(context.getCacheDir(), document);
                raster(document);
            }
            require(!direct.exists() && form.isFile(), "copy deleted, original kept");
        } finally {
            form.delete();
            plain.delete();
        }
    }

    private void preview(Context context, File form, File plain) {
        MainActivity activity = (MainActivity) startActivitySync(new Intent(context, MainActivity.class)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        int copies = preparedCopies(context);
        try {
            awaitUi("laid-out Home", () -> activity.top().view.isLaidOut());
            // Open with no cached count, while Home's frame is already attached and laid out.
            runOnMainSync(() -> activity.open(new PreviewScreen(form, null)));
            awaitUi("first form page", () -> {
                Bitmap image = previewBitmap(activity.top().view);
                if (image == null) return false;
                checkRendered(image);
                View focus = activity.getCurrentFocus();
                require(focus instanceof TextView && "Print".contentEquals(((TextView) focus).getText()),
                    "Print still focused after rendering");
                return true;
            });
            require(preparedCopies(context) == copies + 1, "one static copy for the open preview");
            runOnMainSync(() -> {
                // Flip repeatedly before any of the queued results can be displayed.
                key(activity, KeyEvent.KEYCODE_DPAD_RIGHT);
                key(activity, KeyEvent.KEYCODE_DPAD_LEFT);
                key(activity, KeyEvent.KEYCODE_DPAD_LEFT);
                key(activity, KeyEvent.KEYCODE_DPAD_RIGHT);
                key(activity, KeyEvent.KEYCODE_DPAD_RIGHT);
            });
            awaitUi("latest page after fast turns", () -> {
                View preview = activity.top().view;
                Bitmap image = previewBitmap(preview);
                return image != null && sample(image, 95, 135) == Color.BLUE && hasText(preview, "Page 2 of 2");
            });
            require(preparedCopies(context) == copies + 1, "page turns reuse the static copy");
            runOnMainSync(() -> key(activity, KeyEvent.KEYCODE_BACK));
            awaitUi("static copy removed after Back", () -> preparedCopies(context) == copies);
            // An ordinary PDF uses the same UI. Also exercise the already-known count path.
            require(Pages.countNow(plain) == 1, "plain page count");
            runOnMainSync(() -> activity.open(new PreviewScreen(plain, null)));
            awaitUi("plain PDF after closing form", () -> {
                Bitmap image = previewBitmap(activity.top().view);
                if (image == null) return false;
                band(image, 25, true, "plain page text");
                return true;
            });
        } finally {
            runOnMainSync(activity::finish);
            waitForIdleSync();
        }
    }

    private void awaitUi(String label, BooleanSupplier ready) {
        long end = SystemClock.uptimeMillis() + 5000;
        boolean[] done = {false};
        AssertionError[] failure = {null};
        do {
            runOnMainSync(() -> {
                try {
                    done[0] = ready.getAsBoolean();
                } catch (AssertionError e) {
                    failure[0] = e;
                }
            });
            if (failure[0] != null) throw failure[0];
            if (done[0]) return;
            SystemClock.sleep(25);
        } while (SystemClock.uptimeMillis() < end);
        throw new AssertionError("Timed out: " + label);
    }

    private static int preparedCopies(Context context) {
        String[] copies = context.getCacheDir().list((dir, name) -> name.startsWith("flattened-"));
        return copies == null ? 0 : copies.length;
    }

    private static void key(MainActivity activity, int code) {
        activity.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_DOWN, code));
        activity.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_UP, code));
    }

    private static Bitmap previewBitmap(View view) {
        if (view instanceof ImageView && ((ImageView) view).getDrawable() instanceof BitmapDrawable) {
            return ((BitmapDrawable) ((ImageView) view).getDrawable()).getBitmap();
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                Bitmap image = previewBitmap(group.getChildAt(i));
                if (image != null) return image;
            }
        }
        return null;
    }

    private static boolean hasText(View view, String text) {
        if (view instanceof TextView && text.contentEquals(((TextView) view).getText())) return true;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) if (hasText(group.getChildAt(i), text)) return true;
        }
        return false;
    }

    private static Bitmap render(File file) throws IOException {
        Bitmap bitmap = Bitmap.createBitmap(200, 280, Bitmap.Config.ARGB_8888);
        bitmap.eraseColor(Color.WHITE);
        try (PdfRenderer renderer = PdfDocument.openRenderer(file);
             PdfRenderer.Page page = renderer.openPage(0)) {
            page.render(bitmap, null, null, PdfRenderer.Page.RENDER_MODE_FOR_PRINT);
            return bitmap;
        }
    }

    private static void checkRendered(Bitmap bitmap) {
        require(bitmap != null, "can render sample");
        band(bitmap, 25, true, "static text");
        band(bitmap, 71, true, "widget with supplied appearance");
        band(bitmap, 121, true, "stored AcroForm value with synthesized appearance");
        band(bitmap, 171, true, "print-only annotation with transformed appearance");
        require(Color.red(sample(bitmap, 70, 179)) < 160 && sample(bitmap, 120, 179) == Color.WHITE,
            "annotation fits its rectangle");
        band(bitmap, 211, false, "screen-only annotation");
        band(bitmap, 246, false, "hidden annotation");
    }

    private static int sample(Bitmap image, int x, int y) {
        return image.getPixel(x * image.getWidth() / 200, y * image.getHeight() / 280);
    }

    private static void band(Bitmap image, int top, boolean expected, String label) {
        int marks = 0;
        for (int y = top; y < top + 23; y++) {
            for (int x = 16; x < 175; x++) if (Color.red(sample(image, x, y)) < 160) marks++;
        }
        require(expected ? marks > 15 : marks == 0, label + ": " + marks + " marked pixels");
    }

    private static void directPrint(File spool, PdfDocument document) throws Exception {
        try (ServerSocket server = new ServerSocket(0, 1, InetAddress.getByName("127.0.0.1"))) {
            server.setSoTimeout(5000);
            FutureTask<byte[]> captured = new FutureTask<>(() -> {
                try (Socket socket = server.accept()) {
                    socket.setSoTimeout(5000);
                    InputStream in = socket.getInputStream();
                    ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                    byte[] buffer = new byte[4096];
                    int n;
                    while ((n = in.read(buffer)) >= 0) bytes.write(buffer, 0, n);
                    return bytes.toByteArray();
                }
            });
            new Thread(captured, "loopback-printer").start();
            Printer printer = new Printer("127.0.0.1");
            printer.rawPort = server.getLocalPort();
            printer.pdl.add("application/pdf");
            Job.Status[] status = {null};
            File expected = document.printFile();
            Options options = new Options();
            options.to = document.pages();
            new Job(printer, options, document, expected, spool, "Synthetic PDF", s -> status[0] = s).run();
            require(status[0] != null && status[0].phase == Job.DONE, "direct PDF job sent");
            require(Arrays.equals(captured.get(5, TimeUnit.SECONDS), Files.readAllBytes(expected.toPath())),
                "direct PDF sent prepared bytes");
        }
    }

    private static void raster(PdfDocument document) throws IOException {
        Frame frame = new Frame(200, 280, 72, false, "", Frame.ONE_SIDED, 1, 1);
        Bitmap bitmap = Bitmap.createBitmap(frame.width, frame.height, Bitmap.Config.ARGB_8888);
        int[] row = new int[frame.width];
        int[] y = {0};
        document.draw(0, frame, Back.NONE, new Format() {
            @Override public void startPage(int index, Back back) {}
            @Override public void endPage() {}
            @Override public void rows(byte[] data, int offset, int count) {
                for (int i = 0; i < count; i++, y[0]++) {
                    for (int x = 0; x < row.length; x++) {
                        int grey = data[offset++] & 0xff;
                        row[x] = Color.rgb(grey, grey, grey);
                    }
                    bitmap.setPixels(row, 0, row.length, 0, y[0], row.length, 1);
                }
            }
        });
        require(y[0] == frame.height, "all strips supplied");
        try {
            checkRendered(bitmap);
        } finally {
            bitmap.recycle();
        }
    }

    // Generic sample, not a credential. All text uses PDF's standard Helvetica:
    // the stock renderer paints it in /Contents, but drops it in widget /AP.
    private static void fixture(File file, boolean interactive) throws IOException {
        String[] objects = {
            "<< /Type /Catalog /Pages 2 0 R" + (interactive ? " /AcroForm 6 0 R" : "") + " >>",
            "<< /Type /Pages " + (interactive ? "/Count 2 /Kids [3 0 R 14 0 R]" : "/Count 1 /Kids [3 0 R]") + " >>",
            "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 200 280] /Resources << /Font << /Helv 5 0 R >> >>"
                + " /Contents 4 0 R" + (interactive ? " /Annots [7 0 R 9 0 R 10 0 R 11 0 R 12 0 R]" : "") + " >>",
            stream("", "BT /Helv 15 Tf 20 240 Td (SAMPLE DOCUMENT) Tj ET\n"),
            "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
            "<< /Fields [7 0 R 9 0 R] /DA (/Helv 15 Tf 0 g) /DR << /Font << /Helv 5 0 R >> >> >>",
            "<< /Type /Annot /Subtype /Widget /FT /Tx /F 4 /T (Example) /V (Example value)"
                + " /P 3 0 R /Rect [20 190 170 212] /AP << /N 8 0 R >> >>",
            stream("/Type /XObject /Subtype /Form /BBox [0 0 150 22] /Resources << /Font << /Helv 5 0 R >> >>",
                "BT /Helv 15 Tf 2 5 Td (Example value) Tj ET\n"),
            "<< /Type /Annot /Subtype /Widget /FT /Tx /F 4 /T (Note) /V (Demo text) /P 3 0 R /Rect [20 140 170 162] >>",
            "<< /Type /Annot /Subtype /Stamp /F 36 /Rect [20 92 120 110] /AP << /N 13 0 R >> >>",
            "<< /Type /Annot /Subtype /Stamp /F 0 /Rect [20 51 120 69] /AP << /N 13 0 R >> >>",
            "<< /Type /Annot /Subtype /Stamp /F 6 /Rect [20 16 120 34] /AP << /N 13 0 R >> >>",
            stream("/Type /XObject /Subtype /Form /BBox [3 7 12 57] /Matrix [0 1 -1 0 80 -2] /Resources << >>",
                "0 0 0 rg 4 8 7 48 re f\n"),
            "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 280 200] /Rotate 90 /Contents 15 0 R >>",
            stream("", "0 0 1 rg 35 35 210 130 re f\n")
        };
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        ascii(bytes, "%PDF-1.4\n");
        int count = interactive ? objects.length : 5;
        int[] offsets = new int[count];
        for (int i = 0; i < count; i++) {
            offsets[i] = bytes.size();
            ascii(bytes, (i + 1) + " 0 obj\n" + objects[i] + "\nendobj\n");
        }
        int start = bytes.size();
        ascii(bytes, "xref\n0 " + (count + 1) + "\n0000000000 65535 f \n");
        for (int offset : offsets) ascii(bytes, String.format(Locale.ROOT, "%010d 00000 n \n", offset));
        ascii(bytes, "trailer\n<< /Size " + (count + 1) + " /Root 1 0 R >>\nstartxref\n" + start + "\n%%EOF\n");
        try (FileOutputStream out = new FileOutputStream(file)) {
            bytes.writeTo(out);
        }
    }

    private static String stream(String entries, String commands) {
        return "<< /Length " + commands.length() + " " + entries + " >>\nstream\n" + commands + "endstream";
    }

    private static void ascii(ByteArrayOutputStream out, String text) throws IOException {
        out.write(text.getBytes(StandardCharsets.US_ASCII));
    }

    private static void require(boolean ok, String label) {
        if (!ok) throw new AssertionError(label);
    }
}
