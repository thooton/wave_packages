package com.print.xp3;

import android.content.ContentProviderClient;
import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;

/** A scoped static print copy, or the original file if there was nothing to flatten. */
final class PdfSource implements Closeable {
    final File file;
    private final boolean temporary;

    private PdfSource(File file, boolean temporary) {
        this.file = file;
        this.temporary = temporary;
    }

    static PdfSource open(Context context, File original) throws IOException {
        File copy = File.createTempFile("flattened-", ".pdf", context.getCacheDir());
        boolean keep = false;
        try {
            Bundle request = new Bundle();
            request.putString(PdfCheck.OUTPUT, copy.getPath());
            // An unstable client lets us report a checker crash without losing the app process.
            try (ContentProviderClient client = context.getContentResolver()
                    .acquireUnstableContentProviderClient(PdfCheck.uri(context))) {
                Bundle result = client == null ? null : client.call(PdfCheck.PREPARE, original.getPath(), request);
                if (result == null) throw new IOException("This PDF couldn't be prepared for printing");
                String problem = result.getString(PdfCheck.PROBLEM);
                if (problem != null) throw new IOException(problem);
                keep = result.getBoolean(PdfCheck.PREPARE);
                return new PdfSource(keep ? copy : original, keep);
            } catch (RemoteException | RuntimeException e) {
                throw new IOException("This PDF couldn't be prepared for printing", e);
            }
        } finally {
            if (!keep) copy.delete();
        }
    }

    @Override
    public void close() {
        if (temporary) file.delete();
    }
}
