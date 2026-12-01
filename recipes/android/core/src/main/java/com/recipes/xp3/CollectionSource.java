package com.recipes.xp3;

import java.io.IOException;
import java.util.List;

/** Optional read-only collection browsing alongside recipe search. */
public interface CollectionSource extends Source {
    final class Page {
        public final List<RecipeCollection> collections;
        public final boolean more;

        Page(List<RecipeCollection> collections, boolean more) {
            this.collections = java.util.Collections.unmodifiableList(new java.util.ArrayList<>(collections));
            this.more = more;
        }
    }

    Page collections(int page) throws IOException, InterruptedException;
    List<Hit> members(String id) throws IOException, InterruptedException;
}
