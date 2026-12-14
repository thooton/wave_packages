package com.android.mms.wave;

import android.util.Log;

import java.io.File;

/**
 * Modern messaging's files on the phone. They were named imsg (imsg.state, imsg_local,
 * imsg-inbox, imsg-media) before 1.9.22; the first use after the update moves the old one to its
 * mm name, so the server pairing, Direct mode setup and messages waiting to be stored carry over.
 */
public final class WaveMmFiles {
    private static final String TAG = "WaveMm";

    private WaveMmFiles() {}

    /** {@code parent/name}, after moving {@code parent/legacy} there if only that one exists. */
    public static File get(File parent, String name, String legacy) {
        File f = new File(parent, name);
        if (!f.exists()) {
            File old = new File(parent, legacy);
            if (old.exists()) {
                if (old.renameTo(f)) {
                    Log.i(TAG, "moved " + old + " to " + f);
                } else {
                    Log.w(TAG, "couldn't move " + old + " to " + f);
                    return old;
                }
            }
        }
        return f;
    }
}
