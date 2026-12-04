package com.canvas.xp3;

import android.media.MediaScannerConnection;

import com.canvas.xp3.data.Detail;
import com.canvas.xp3.data.Saving;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

/**
 * Saving a teacher's files, or a link, into the SD card's Download folder,
 * so they leave the app as ordinary files: a handout too small to read on
 * this screen can go on to a tablet or a computer from there.
 *
 * Only the card, never the phone's own storage, whose flash wears out
 * (`Backend.saveToDownloads`). The card takes the files only through
 * Android's grant for it, which `MainActivity.withDownloads` asks for once
 * (see the root AGENTS.md); with no card or no grant nothing is saved and
 * the toast says why.
 */
final class Downloads {

    private Downloads() {}

    /** Downloads each file (unless the app already keeps it) and saves a copy in Download. */
    static void save(final MainActivity app, final List<Detail.FileRef> files) {
        if (files.isEmpty()) return;
        app.withDownloads(() -> {
            app.say("Downloading…");
            app.background(() -> {
                List<Saving.Saved> saved = new ArrayList<>();
                String problem = null;
                for (Detail.FileRef file : files) {
                    try {
                        saved.add(app.backend.saveFile(file.id, file.name));
                    } catch (java.io.IOException e) {
                        // One file that won't come doesn't stop the rest.
                        if (problem == null) problem = MainActivity.reason(e);
                    }
                }
                scan(app, saved);
                return new Outcome(saved, files.size(), problem);
            }, (outcome, failure) -> app.say(outcome != null ? outcome.sentence() : failure));
        });
    }

    /** Saves a file the app fetched from a web link (`fetch` runs on a worker), under its kept name. */
    static void save(final MainActivity app, final MainActivity.Task<File> fetch) {
        app.withDownloads(() -> {
            app.say("Downloading…");
            app.background(() -> {
                File kept = fetch.run();
                // Kept files are named "<id>-<name>"; the id is the app's business.
                String name = kept.getName().substring(kept.getName().indexOf('-') + 1);
                List<Saving.Saved> saved = new ArrayList<>();
                saved.add(app.backend.saveToDownloads(kept, name));
                scan(app, saved);
                return new Outcome(saved, 1, null);
            }, (outcome, failure) -> app.say(outcome != null ? outcome.sentence() : failure));
        });
    }

    /** Tells the media store, so a computer over USB and other apps see the files at once. */
    private static void scan(MainActivity app, List<Saving.Saved> saved) {
        List<String> paths = new ArrayList<>();
        for (Saving.Saved one : saved) if (one.fresh) paths.add(one.file.getPath());
        if (!paths.isEmpty()) MediaScannerConnection.scanFile(app, paths.toArray(new String[0]), null, null);
    }

    /** How the toast names the folder files are saved in. */
    static final String WHERE = "SD card/Download";

    private static final class Outcome {
        final List<Saving.Saved> saved;
        final int asked;
        final String problem;

        Outcome(List<Saving.Saved> saved, int asked, String problem) {
            this.saved = saved;
            this.asked = asked;
            this.problem = problem;
        }

        String sentence() {
            if (saved.isEmpty()) return "Couldn't save " + (asked == 1 ? "it" : "the files") + ". " + problem;
            if (asked == 1) {
                Saving.Saved one = saved.get(0);
                return (one.fresh ? "Saved to " : "Already in ") + WHERE + "/" + one.file.getName();
            }
            if (saved.size() < asked) {
                return "Saved " + saved.size() + " of " + asked + " files to " + WHERE + ". " + problem;
            }
            return "Saved " + asked + " files to " + WHERE;
        }
    }
}
