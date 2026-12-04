package com.canvas.xp3.data;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * Putting a copy of a file the app keeps into a shared Download folder (the
 * SD card's), where other apps and a computer or tablet can pick it up.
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
     * A shared folder a copy can be put in: the SD card's Download folder,
     * which Android 8.1 lets the app write only through its grant for the
     * card (`DocumentsContract`), or a plain folder.
     */
    public interface Place {
        /** Whether something by this name is in the folder. */
        boolean has(String name);

        /** The file of that name in the folder. */
        File file(String name);

        /** The file of that name's bytes, to compare with what is being saved. */
        InputStream read(String name) throws IOException;

        /**
         * Writes `source` into the folder as `name`, whole or not at all,
         * and says the file it became.
         */
        File write(File source, String name) throws IOException;
    }

    /** A plain folder, written with ordinary file I/O. */
    public static Place folder(final File folder) {
        return new Place() {
            @Override
            public boolean has(String name) {
                return new File(folder, name).exists();
            }

            @Override
            public File file(String name) {
                return new File(folder, name);
            }

            @Override
            public InputStream read(String name) throws IOException {
                return new FileInputStream(new File(folder, name));
            }

            @Override
            public File write(File source, String name) throws IOException {
                if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("Couldn't open the Download folder.");
                // Under a hidden name first and renamed when whole, so a reader never sees half a file.
                File target = new File(folder, name);
                File partial = new File(folder, "." + name + ".part");
                try {
                    OutputStream out = new FileOutputStream(partial);
                    try {
                        copy(source, out);
                    } finally {
                        out.close();
                    }
                    if (!partial.renameTo(target)) throw new IOException("Couldn't save it in the Download folder.");
                } finally {
                    partial.delete();
                }
                return target;
            }
        };
    }

    /** Copies `source` into the plain `folder` as `name` (cleaned), or finds the copy saved before. */
    public static Saved copyInto(File folder, File source, String name) throws IOException {
        return copyInto(folder(folder), source, name);
    }

    /**
     * Copies `source` into `place` as `name` (cleaned), or finds the copy
     * saved before; a different file of the name gets the next free number.
     */
    public static Saved copyInto(Place place, File source, String name) throws IOException {
        if (!source.isFile()) throw new IOException("The file isn't on the phone.");
        String clean = fileName(name);
        int dot = clean.lastIndexOf('.');
        String stem = dot > 0 ? clean.substring(0, dot) : clean;
        String ext = dot > 0 ? clean.substring(dot) : "";
        String target = clean;
        for (int i = 2; place.has(target); i++) {
            File there = same(place, target, source);
            if (there != null) return new Saved(there, false);
            target = stem + " (" + i + ")" + ext;
        }
        return new Saved(place.write(source, target), true);
    }

    /** The file `name` in `place` if it holds the same bytes as `source`; null if not, or unreadable. */
    private static File same(Place place, String name, File source) throws IOException {
        InputStream there;
        try {
            there = place.read(name);
        } catch (IOException e) {
            // A folder of that name, or a file the card won't let us read: not ours.
            return null;
        }
        if (there == null) return null;
        try {
            InputStream here = new FileInputStream(source);
            try {
                return same(there, here) ? place.file(name) : null;
            } finally {
                here.close();
            }
        } finally {
            there.close();
        }
    }

    /** Whether two streams hold the same bytes. */
    static boolean same(InputStream x, InputStream y) throws IOException {
        byte[] one = new byte[32768];
        byte[] two = new byte[32768];
        while (true) {
            int n = read(x, one);
            int m = read(y, two);
            if (n != m) return false;
            if (n <= 0) return true;
            for (int i = 0; i < n; i++) if (one[i] != two[i]) return false;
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

    /** Writes `source` into `out`, leaving `out` open. */
    public static void copy(File source, OutputStream out) throws IOException {
        InputStream in = new FileInputStream(source);
        try {
            byte[] buffer = new byte[32768];
            for (int count; (count = in.read(buffer)) >= 0; ) out.write(buffer, 0, count);
        } finally {
            in.close();
        }
    }
}
