package com.recipes.xp3;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Several sources searched as one. Page n is page n of each source that
 * still has one, taken in turn (the first hit of each, then the second of
 * each, ...), so no site buries the others. A source that fails is left out
 * of that page as long as another answered; only when every source asked
 * fails does the search fail, with the first source's reason. A source
 * that has run out of pages is not asked again.
 *
 * A recipe, or a picture, goes to the source whose key starts its id.
 */
public final class Combined implements Source {

    private final List<Source> sources;

    public Combined(Source... sources) {
        this(Arrays.asList(sources));
    }

    public Combined(List<Source> sources) {
        if (sources.isEmpty()) throw new IllegalArgumentException("No sources");
        Set<String> keys = new LinkedHashSet<String>();
        for (Source source : sources) {
            if (!source.key().matches("[a-z0-9]+")) throw new IllegalArgumentException("Bad source key " + source.key());
            if (!keys.add(source.key())) throw new IllegalArgumentException("Two sources are " + source.key());
        }
        this.sources = Collections.unmodifiableList(new ArrayList<Source>(sources));
    }

    public List<Source> sources() {
        return sources;
    }

    @Override
    public String key() {
        return "all";
    }

    @Override
    public String name() {
        if (sources.size() == 1) return sources.get(0).name();
        return "All sources";
    }

    /** Sources known to have no page after `page`, per query, so they aren't asked again. */
    private final java.util.Map<String, Set<String>> spent = new java.util.HashMap<String, Set<String>>();

    @Override
    public Results search(String query, int page) throws IOException, InterruptedException {
        List<List<Hit>> pages = new ArrayList<List<Hit>>();
        Failure first = null;
        boolean answered = false;
        boolean more = false;
        Set<String> done = spent(query, page);
        for (Source source : sources) {
            if (done.contains(source.key())) continue;
            try {
                Results results = source.search(query, page);
                answered = true;
                pages.add(results.hits);
                if (results.more) more = true;
                else done.add(source.key());
            } catch (Failure e) {
                if (first == null) first = e;
                // It may answer the next page; keep asking it.
                more = true;
            }
            if (Thread.interrupted()) throw new InterruptedException();
        }
        if (!answered && first != null) throw first;
        List<Hit> merged = new ArrayList<Hit>();
        Set<String> seen = new LinkedHashSet<String>();
        for (int i = 0; ; i++) {
            boolean any = false;
            for (List<Hit> hits : pages) {
                if (i >= hits.size()) continue;
                any = true;
                if (seen.add(hits.get(i).id)) merged.add(hits.get(i));
            }
            if (!any) break;
        }
        return new Results(query, page, merged, more && !merged.isEmpty());
    }

    private synchronized Set<String> spent(String query, int page) {
        if (page == 0) spent.remove(query);
        if (spent.size() > 20) spent.clear();
        Set<String> done = spent.get(query);
        if (done == null) {
            done = Collections.synchronizedSet(new LinkedHashSet<String>());
            spent.put(query, done);
        }
        return done;
    }

    @Override
    public Recipe recipe(String id) throws IOException, InterruptedException {
        for (Source source : sources) {
            if (id.startsWith(source.key() + ":")) return source.recipe(id);
        }
        throw Failure.of(Failure.Kind.GONE);
    }

    @Override
    public byte[] image(String ref) throws IOException, InterruptedException {
        for (Source source : sources) {
            if (ref.startsWith(source.key() + ":")) return source.image(ref);
        }
        throw Failure.of(Failure.Kind.GONE);
    }
}
