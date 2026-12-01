package com.recipes.xp3;

import android.content.Context;

import com.xp3.common.Config;
import com.xp3.common.ui.Setup;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * What the screens share for the whole process: the source the app
 * searches, made from the setup (the recipe server's address and token),
 * and the last few recipes opened, so going back into one (or turning the
 * phone round) doesn't ask the server again. Nothing is written to
 * storage: the app keeps no recipes of its own.
 *
 * A new setup (imported again, signed out) makes a new Backend, forgetting
 * what the old one fetched.
 */
final class Backend {

    /** Recipes kept in memory, most recently opened last. */
    static final int CACHED = 20;

    private static Backend instance;

    private final Source source;
    /** The setup this was made from; null for the samples, which no setup changes. */
    private final String stamp;
    private final Map<String, Recipe> cache = new LinkedHashMap<String, Recipe>(CACHED, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, Recipe> eldest) {
            return size() > CACHED;
        }
    };

    private Backend(Source source, String stamp) {
        this.source = source;
        this.stamp = stamp;
    }

    /** The Backend for the setup in force (or the samples, once asked for). */
    static synchronized Backend get(Context context) {
        if (instance != null && instance.stamp == null) return instance;
        String now = Setup.stamp(context);
        if (instance == null || !instance.stamp.equals(now)) instance = new Backend(connect(context), now);
        return instance;
    }

    /** From now on, the made-up recipes instead of the server (`-e sample 1`, for the emulator). */
    static synchronized Backend sample() {
        if (instance == null || instance.stamp != null) instance = new Backend(Sources.sample(), null);
        return instance;
    }

    private static Source connect(Context context) {
        Config config = Setup.load(context);
        if (config == null) return new Unset("Recipes isn't set up.");
        try {
            return Sources.standard(config.get("server"), config.get("token"));
        } catch (IllegalArgumentException e) {
            return new Unset(e.getMessage() + ".");
        }
    }

    Source source() {
        return source;
    }

    CollectionSource collectionSource() {
        if (source instanceof CollectionSource) return (CollectionSource) source;
        if (source instanceof Combined) {
            for (Source child : ((Combined) source).sources()) {
                if (child instanceof CollectionSource) return (CollectionSource) child;
            }
        }
        return null;
    }

    synchronized Recipe cached(String id) {
        return cache.get(id);
    }

    synchronized void keep(Recipe recipe) {
        cache.put(recipe.id, recipe);
    }

    /** No usable setup: every call says so (the search screen sends the user to the setup first). */
    private static final class Unset implements Source {
        private final String why;

        Unset(String why) {
            this.why = why;
        }

        @Override
        public String key() {
            return "unset";
        }

        @Override
        public String name() {
            return "Not set up";
        }

        private Failure failure() {
            return new Failure(Failure.Kind.BLOCKED, why);
        }

        @Override
        public Results search(String query, int page) throws IOException {
            throw failure();
        }

        @Override
        public Recipe recipe(String id) throws IOException {
            throw failure();
        }

        @Override
        public byte[] image(String ref) throws IOException {
            throw failure();
        }
    }
}
