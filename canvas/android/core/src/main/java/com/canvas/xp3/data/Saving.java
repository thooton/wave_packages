package com.canvas.xp3.data;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * Putting a copy of a file the app keeps into a shared folder (the phone's
 * Downloads), where other apps and a computer or tablet can pick it up.
 *
 * The copy keeps the teacher's own name, since that is what the student will
 * look for later on another device, cleaned only of what a phone's file
 * system refuses. Saving the same file twice reuses the first copy instead of
 * piling up "(2)", "(3)" duplicates; a different file with the same name gets
 * the next free number.
 */
public final class Saving {

    private Saving() {}

    /** Longest name kept, in characters; FAT and ext4 allow 255 bytes. */
    static final int LONGEST = 120;

    /** What was saved: the file, and whether it was written now or already there. */
    public static final class Saved {
        public final File file;
        public final boolean fresh;

        Saved(File file, boolean fresh) {
            this.file = file;
            this.fresh = fresh;
        }
    }

    /** A display name made safe for a shared folder, its extension kept. */
    public static String fileName(String display) {
        String name = display == null ? "" : display;
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < name.length(); i++) {
            char c = name.charAt(i);
            out.append(c < 0x20 || c == 0x7f || "\\/:*?\"<>|".indexOf(c) >= 0 ? '_' : c);
        }
        String cleaned = out.toString().trim();
        // A leading dot would hide the file; trailing dots are dropped by FAT.
        while (cleaned.startsWith(".")) cleaned = cleaned.substring(1);
        while (cleaned.endsWith(".")) cleaned = cleaned.substring(0, cleaned.length() - 1);
        cleaned = cleaned.trim();
        if (cleaned.length() == 0) return "File";
        if (cleaned.length() > LONGEST) {
            int dot = cleaned.lastIndexOf('.');
            String ext = dot > 0 && cleaned.length() - dot <= 10 ? cleaned.substring(dot) : "";
            cleaned = cleaned.substring(0, LONGEST - ext.length()).trim() + ext;
        }
        return cleaned;
    }

    /**
     * Copies `source` into `folder` as `name` (cleaned). Written under a hidden
     * name first and renamed when whole, so a reader never sees half a file.
     */
    public static Saved copyInto(File folder, File source, String name) throws IOException {
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("Couldn't open the Download folder.");
        String clean = fileName(name);
        int dot = clean.lastIndexOf('.');
        String stem = dot > 0 ? clean.substring(0, dot) : clean;
        String ext = dot > 0 ? clean.substring(dot) : "";
        File target = new File(folder, clean);
        for (int i = 2; target.exists(); i++) {
            if (same(target, source)) return new Saved(target, false);
            target = new File(folder, stem + " (" + i + ")" + ext);
        }
        File partial = new File(folder, "." + target.getName() + ".part");
        try {
            copy(source, partial);
            if (!partial.renameTo(target)) throw new IOException("Couldn't save it in the Download folder.");
        } finally {
            partial.delete();
        }
        return new Saved(target, true);
    }

    /** Whether two files hold the same bytes. */
    static boolean same(File a, File b) throws IOException {
        if (!a.isFile() || !b.isFile() || a.length() != b.length()) return false;
        InputStream x = new FileInputStream(a);
        try {
            InputStream y = new FileInputStream(b);
            try {
                byte[] one = new byte[32768];
                byte[] two = new byte[32768];
                while (true) {
                    int n = read(x, one);
                    int m = read(y, two);
                    if (n != m) return false;
                    if (n <= 0) return true;
                    for (int i = 0; i < n; i++) if (one[i] != two[i]) return false;
                }
            } finally {
                y.close();
            }
        } finally {
            x.close();
        }
    }

    /** Fills `buffer` as far as the stream goes. */
    private static int read(InputStream in, byte[] buffer) throws IOException {
        int total = 0;
        while (total < buffer.length) {
            int count = in.read(buffer, total, buffer.length - total);
            if (count < 0) break;
            total += count;
        }
        return total;
    }

    private static void copy(File source, File target) throws IOException {
        InputStream in = new FileInputStream(source);
        try {
            OutputStream out = new FileOutputStream(target);
            try {
                byte[] buffer = new byte[32768];
                for (int count; (count = in.read(buffer)) >= 0; ) out.write(buffer, 0, count);
            } finally {
                out.close();
            }
        } finally {
            in.close();
        }
    }
}
