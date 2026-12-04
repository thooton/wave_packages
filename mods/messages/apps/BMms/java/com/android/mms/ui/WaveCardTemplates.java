package com.android.mms.ui;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.util.Log;

import com.xp3.common.ui.Card;
import com.xp3.common.ui.CardGrant;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/** Keeps the stock shared template mirrors on the SD card, only after it was granted. */
public final class WaveCardTemplates {
    private WaveCardTemplates() {}

    /** Old phone copies remain readable for migration but are never modified. */
    public static File find(Context context, String language) {
        File card = Card.root(context);
        if (card != null && CardGrant.tree(context, card) != null) {
            File candidate = new File(new File(card, "Templates"), language);
            if (candidate.isFile()) return candidate;
        }
        return new File(new File(Environment.getExternalStorageDirectory(), "Templates"), language);
    }

    public static InputStream open(Context context, File file) throws FileNotFoundException {
        File card = Card.root(context);
        if (card != null && CardGrant.on(card, file)) {
            Uri tree = CardGrant.tree(context, card);
            if (tree == null) throw new FileNotFoundException();
            InputStream in = context.getContentResolver().openInputStream(CardGrant.document(tree, card, file));
            if (in == null) throw new FileNotFoundException();
            return in;
        }
        return new FileInputStream(file);
    }

    public static void mirror(Context context, File language) {
        File card = Card.root(context);
        Uri tree = card == null ? null : CardGrant.tree(context, card);
        if (tree == null || language == null) return;
        File data = new File(context.getFilesDir(), "message_template.xml");
        ContentResolver resolver = context.getContentResolver();
        Uri created = null;
        try (InputStream in = new FileInputStream(data)) {
            Uri folder = WaveCardDownload.directory(resolver, tree, card, "Templates");
            File target = new File(new File(card, "Templates"), language.getName());
            Uri doc = CardGrant.document(tree, card, target);
            if (resolver.getType(doc) == null) {
                created = DocumentsContract.createDocument(resolver, folder, "application/octet-stream", target.getName());
                if (created == null || !target.equals(CardGrant.file(card, created))) throw new IOException();
                doc = created;
            }
            try (OutputStream out = resolver.openOutputStream(doc, "wt")) {
                if (out == null) throw new IOException();
                byte[] buffer = new byte[8192];
                for (int n; (n = in.read(buffer)) != -1; ) out.write(buffer, 0, n);
            }
            created = null;
        } catch (IOException | RuntimeException e) {
            Log.w("WaveCardTemplates", "Could not mirror templates to SD card", e);
        } finally {
            if (created != null) WaveCardDownload.remove(resolver, created);
        }
    }
}
