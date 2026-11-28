package com.recipes.xp3;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * What the screens share for the whole process: the source the app
 * searches, and the last few recipes opened, so going back into one (or
 * turning the phone round) doesn't ask the site again. Nothing is written
 * to storage: the app keeps no recipes of its own.
 */
final class Backend {

    /** Recipes kept in memory, most recently opened last. */
    static final int CACHED = 20;

    private static Backend instance;

    private final Source source = Sources.standard();
    private final Map<String, Recipe> cache = new LinkedHashMap<String, Recipe>(CACHED, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, Recipe> eldest) {
            return size() > CACHED;
        }
    };

    static synchronized Backend get() {
        if (instance == null) instance = new Backend();
        return instance;
    }

    Source source() {
        return source;
    }

    synchronized Recipe cached(String id) {
        return cache.get(id);
    }

    synchronized void keep(Recipe recipe) {
        cache.put(recipe.id, recipe);
    }
}
