package com.canvas.xp3;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.provider.DocumentsContract;

import com.canvas.xp3.data.Saving;
import com.xp3.common.ui.Card;
import com.xp3.common.ui.CardGrant;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * The SD card's Download folder, where downloads go on this phone, written
 * through Android's grant for the card (`CardGrant`). Android 8.1 refuses
 * plain writes on a removable card outside the app's own folder ("Permission
 * denied", even with WRITE_EXTERNAL_STORAGE), and can refuse plain reads of
 * files other apps put there, so everything here goes through
 * `DocumentsContract`; only "is there a file of that name" is asked of the
 * file system, which the card always answers. See the root AGENTS.md.
 *
 * Calls read and write files: off the main thread.
 */
final class CardFolder implements Saving.Place {

    private final ContentResolver resolver;
    private final File card;
    private final Uri tree;
    private final File folder;

    private CardFolder(Context context, File card, Uri tree) {
        this.resolver = context.getContentResolver();
        this.card = card;
        this.tree = tree;
        this.folder = new File(card, "Download");
    }

    /** The card's Download folder if a card is in and the app may use it; null otherwise. */
    static CardFolder of(Context context) {
        File card = Card.root(context);
        if (card == null) return null;
        Uri tree = CardGrant.tree(context, card);
        return tree == null ? null : new CardFolder(context, card, tree);
    }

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
        InputStream in;
        try {
            in = resolver.openInputStream(CardGrant.document(tree, card, new File(folder, name)));
        } catch (RuntimeException e) {
            in = null;
        }
        if (in == null) throw new FileNotFoundException();
        return in;
    }

    @Override
    public File write(File source, String name) throws IOException {
        Uri dir = folder();
        // A hidden part file renamed when whole, so a reader never sees half
        // a file; application/octet-stream so the card keeps the name given.
        Uri part = create(dir, "application/octet-stream", "." + name + ".part");
        if (part == null) throw new IOException("Couldn't save it on the SD card.");
        try {
            OutputStream out = resolver.openOutputStream(part);
            if (out == null) throw new IOException("Couldn't save it on the SD card.");
            try {
                Saving.copy(source, out);
            } finally {
                out.close();
            }
            Uri saved = DocumentsContract.renameDocument(resolver, part, name);
            if (saved != null) part = saved;
            // A file of the name made meanwhile gets another from the card:
            // say what it became.
            File file = CardGrant.file(card, part);
            if (file.getName().startsWith(".")) throw new IOException("Couldn't save it on the SD card.");
            return file;
        } catch (IOException | RuntimeException e) {
            try {
                DocumentsContract.deleteDocument(resolver, part);
            } catch (IOException | RuntimeException ignored) {
                // Left behind: a hidden part file.
            }
            if (e instanceof IOException && e.getMessage() != null && !e.getMessage().contains("/")) throw (IOException) e;
            // Never a path or the provider's words in a toast.
            throw new IOException("Couldn't save it on the SD card.");
        }
    }

    /** The Download folder's document, made first if the card has none. */
    private Uri folder() throws IOException {
        if (folder.isDirectory()) return CardGrant.document(tree, card, folder);
        Uri made = create(CardGrant.document(tree, card, card), DocumentsContract.Document.MIME_TYPE_DIR, "Download");
        if (made == null || !folder.equals(CardGrant.file(card, made))) {
            throw new IOException("Couldn't open Download on the SD card.");
        }
        return made;
    }

    private Uri create(Uri parent, String mime, String name) {
        try {
            return DocumentsContract.createDocument(resolver, parent, mime, name);
        } catch (IOException | RuntimeException e) {
            return null;
        }
    }
}
