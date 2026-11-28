package com.recipes.xp3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** One page of a search: its hits, in the source's order, and whether a next page exists. */
public final class Results {

    public final String query;
    /** From 0. */
    public final int page;
    public final List<Hit> hits;
    public final boolean more;

    public Results(String query, int page, List<Hit> hits, boolean more) {
        this.query = query;
        this.page = page;
        this.hits = Collections.unmodifiableList(new ArrayList<Hit>(hits));
        this.more = more;
    }
}
