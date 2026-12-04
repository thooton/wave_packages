package com.android.mms.ui;

import android.app.Activity;
import android.app.Fragment;
import android.app.FragmentManager;
import android.content.ActivityNotFoundException;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.util.Log;
import android.widget.Toast;

import com.xp3.common.ui.Card;
import com.xp3.common.ui.CardGrant;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/** Shared Download access for the mod's viewers and stock save menus. */
public final class WaveCardDownload extends Fragment {
    private static final String TAG = "WaveCardDownload";
    private static final int ASK_CARD = 1;
    private Action pending;
    private File askedCard;

    interface Action {
        void run(WaveCardDownload.Destination destination);
    }

    /** No export work starts until a removable card and its persisted write grant are present. */
    static void withCard(Activity a, Action action) {
        File card = Card.root(a);
        if (card == null) {
            notice(a, "Insert an SD card to save attachments");
            return;
        }
        Uri tree = CardGrant.tree(a, card);
        if (tree != null) {
            action.run(new Destination(a, card, tree));
            return;
        }
        FragmentManager fm = a.getFragmentManager();
        if (a.isFinishing() || fm.isStateSaved()) return;
        WaveCardDownload fragment = (WaveCardDownload) fm.findFragmentByTag(TAG);
        if (fragment == null) {
            fragment = new WaveCardDownload();
            fm.beginTransaction().add(fragment, TAG).commitNow();
        }
        if (fragment.pending != null) return;
        Intent ask = CardGrant.ask(a);
        if (ask != null) {
            try {
                fragment.pending = action;
                fragment.askedCard = card;
                fragment.startActivityForResult(ask, ASK_CARD);
                return;
            } catch (ActivityNotFoundException ignored) {
                fragment.pending = null;
                fragment.askedCard = null;
            }
        }
        notice(a, "Couldn’t ask for SD card access");
    }

    @Override
    public void onCreate(Bundle state) {
        super.onCreate(state);
        setRetainInstance(true);
    }

    @Override
    public void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != ASK_CARD) return;
        Activity a = getActivity();
        Action action = pending;
        File wanted = askedCard;
        pending = null;
        askedCard = null;
        if (a == null) return;
        try {
            if (CardGrant.answered(a, result, data)) {
                if (action == null) return; // The old process was killed while the prompt was up.
                File card = Card.root(a);
                Uri tree = wanted.equals(card) ? CardGrant.tree(a, card) : null;
                if (tree != null) {
                    action.run(new Destination(a, card, tree));
                    return;
                }
            }
        } catch (SecurityException e) {
            Log.w(TAG, "Could not keep card grant", e);
        }
        notice(a, "Couldn’t save without SD card access");
    }

    private static void notice(Context context, String text) {
        Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
    }

    static final class Destination {
        private final ContentResolver resolver;
        private final File card;
        private final Uri tree;

        Destination(Context context, File card, Uri tree) {
            this.resolver = context.getContentResolver();
            this.card = card;
            this.tree = tree;
        }

        File save(String name, InputStream in) throws IOException {
            if (in == null) throw new IOException("Couldn’t read attachment");
            Uri folder = directory(resolver, tree, card, Environment.DIRECTORY_DOWNLOADS);
            Uri doc = DocumentsContract.createDocument(resolver, folder, "application/octet-stream", name);
            if (doc == null) throw new IOException("Couldn’t create file on the SD card");
            boolean saved = false;
            try {
                try (OutputStream out = resolver.openOutputStream(doc)) {
                    if (out == null) throw new IOException("Couldn’t open file on the SD card");
                    byte[] buffer = new byte[64 * 1024];
                    for (int n; (n = in.read(buffer)) != -1; ) out.write(buffer, 0, n);
                }
                File file = CardGrant.file(card, doc);
                saved = true;
                return file;
            } finally {
                if (!saved) remove(resolver, doc);
            }
        }
    }

    static Uri directory(ContentResolver resolver, Uri tree, File card, String name) throws IOException {
        File folder = new File(card, name);
        Uri existing = CardGrant.document(tree, card, folder);
        if (DocumentsContract.Document.MIME_TYPE_DIR.equals(resolver.getType(existing))) return existing;
        Uri doc = DocumentsContract.createDocument(resolver, CardGrant.document(tree, card, card),
                DocumentsContract.Document.MIME_TYPE_DIR, name);
        if (doc == null) throw new IOException("Couldn’t create " + name + " on the SD card");
        if (folder.equals(CardGrant.file(card, doc))) return doc;
        // Another save may have created the folder first; never use a numbered folder.
        remove(resolver, doc);
        if (DocumentsContract.Document.MIME_TYPE_DIR.equals(resolver.getType(existing))) return existing;
        throw new IOException("Couldn’t open " + name + " on the SD card");
    }

    static void remove(ContentResolver resolver, Uri doc) {
        try {
            DocumentsContract.deleteDocument(resolver, doc);
        } catch (IOException | RuntimeException e) {
            Log.w(TAG, "Could not remove incomplete document", e);
        }
    }
}
