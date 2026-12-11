import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.nio.file.Files;
import java.util.Random;
import javax.imageio.IIOImage;
import javax.imageio.ImageIO;
import javax.imageio.ImageWriteParam;
import javax.imageio.ImageWriter;
import javax.imageio.stream.MemoryCacheImageOutputStream;

/**
 * Synthetic photo fixtures for the attachment viewer (tools/testing/attachment_open_bench.py).
 *
 *   java tools/testing/attachments/AttachmentFixtures.java [outdir]     (default build/attach_fixtures)
 *
 * Photo-like JPEGs (smooth gradients plus fine grain, so they compress like camera photos) in the
 * sizes MMS photos usually have, each below the 600 KiB receive limit of mms_config.xml:
 *   rot90.jpg  1600x1200 pixels stored sideways with EXIF orientation 6 (shown 1200x1600 portrait)
 *   land.jpg   1600x1200 landscape, orientation 1
 *   port.jpg   1200x1600 portrait, orientation 1
 * Shown upright, every photo has a red top-left, green top-right, blue bottom-left and yellow
 * bottom-right corner block and a black bar along its top edge, so a screenshot shows whether the
 * orientation was applied. Deterministic; JDK only; no personal data.
 */
public class AttachmentFixtures {
    public static void main(String[] args) throws Exception {
        File out = new File(args.length > 0 ? args[0] : "build/attach_fixtures");
        out.mkdirs();
        BufferedImage upright = scene(1200, 1600, 1);
        write(rotateLeft(upright), 6, 0.86f, new File(out, "rot90.jpg"));
        write(scene(1600, 1200, 2), 1, 0.66f, new File(out, "land.jpg"));
        write(scene(1200, 1600, 3), 1, 0.66f, new File(out, "port.jpg"));
    }

    static BufferedImage scene(int w, int h, long seed) {
        Random rnd = new Random(seed);
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        int[] grain = new int[w];
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) grain[x] = (int) (rnd.nextGaussian() * 9);
            for (int x = 0; x < w; x++) {
                double fx = x / (double) w, fy = y / (double) h;
                double wave = 18 * Math.sin(fx * 9 + seed) * Math.cos(fy * 7);
                int g = (grain[x] + grain[Math.max(0, x - 1)]) / 2;
                int r = clamp(90 + 120 * fx + wave + g);
                int gr = clamp(140 - 60 * fy + wave * 0.5 + g);
                int b = clamp(80 + 100 * (fx + fy) / 2 - wave + g);
                img.setRGB(x, y, (r << 16) | (gr << 8) | b);
            }
        }
        Graphics2D d = img.createGraphics();
        int s = Math.max(w, h) / 8;
        d.setColor(new Color(220, 30, 30)); d.fillRect(0, 0, s, s);
        d.setColor(new Color(30, 200, 30)); d.fillRect(w - s, 0, s, s);
        d.setColor(new Color(30, 60, 230)); d.fillRect(0, h - s, s, s);
        d.setColor(new Color(240, 220, 20)); d.fillRect(w - s, h - s, s, s);
        d.setColor(Color.BLACK); d.fillRect(s + 10, 0, w - 2 * s - 20, s / 3);
        d.setColor(Color.WHITE);
        d.setStroke(new BasicStroke(6));
        for (int i = 0; i < 8; i++) {
            int r = s / 3 + rnd.nextInt(s - s / 3);
            int cx = s + rnd.nextInt(w - 2 * s), cy = s + rnd.nextInt(h - 2 * s);
            d.drawOval(cx - r, cy - r, 2 * r, 2 * r);
        }
        d.dispose();
        return img;
    }

    static int clamp(double v) { return (int) Math.max(0, Math.min(255, Math.round(v))); }

    /** 90 degrees counter-clockwise: EXIF orientation 6 turns it back clockwise. */
    static BufferedImage rotateLeft(BufferedImage src) {
        int w = src.getWidth(), h = src.getHeight();
        BufferedImage dst = new BufferedImage(h, w, BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x++) dst.setRGB(y, w - 1 - x, src.getRGB(x, y));
        return dst;
    }

    static void write(BufferedImage img, int orientation, float quality, File f) throws Exception {
        ByteArrayOutputStream jpeg = new ByteArrayOutputStream();
        ImageWriter wr = ImageIO.getImageWritersByFormatName("jpeg").next();
        ImageWriteParam p = wr.getDefaultWriteParam();
        p.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
        p.setCompressionQuality(quality);
        try (MemoryCacheImageOutputStream o = new MemoryCacheImageOutputStream(jpeg)) {
            wr.setOutput(o);
            wr.write(null, new IIOImage(img, null, null), p);
        }
        byte[] j = jpeg.toByteArray();
        // APP1 Exif right after SOI: big-endian TIFF, one IFD entry, Orientation (0x0112) SHORT.
        byte[] tiff = {'M', 'M', 0, 42, 0, 0, 0, 8, 0, 1, 0x01, 0x12, 0, 3, 0, 0, 0, 1,
                0, (byte) orientation, 0, 0, 0, 0, 0, 0};
        byte[] head = {'E', 'x', 'i', 'f', 0, 0};
        int len = 2 + head.length + tiff.length;
        ByteArrayOutputStream all = new ByteArrayOutputStream();
        all.write(j, 0, 2);
        all.write(new byte[] {(byte) 0xFF, (byte) 0xE1, (byte) (len >> 8), (byte) len});
        all.write(head);
        all.write(tiff);
        all.write(j, 2, j.length - 2);
        Files.write(f.toPath(), all.toByteArray());
        if (f.length() >= 600 * 1024 - 8192) throw new IllegalStateException(f + " too large");
        System.out.println(f + " " + img.getWidth() + "x" + img.getHeight()
                + " orientation " + orientation + " " + f.length() + " bytes");
    }
}
