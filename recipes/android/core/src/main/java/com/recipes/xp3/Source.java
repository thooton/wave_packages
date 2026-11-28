package com.recipes.xp3;

import java.io.IOException;

/**
 * Where recipes come from: one recipe site (or the samples). This is the
 * whole contract a site has to meet to be plugged in; the screens know
 * nothing else about it. See AGENTS.md, "Adding a source".
 *
 * Both calls block and are made off the main thread; they should give up
 * by themselves well within a minute, and stop when the thread is
 * interrupted. Anything that goes wrong is thrown as a {@link Failure}.
 */
public interface Source {

    /** Short and stable, [a-z0-9]+: it starts every id this source hands out ("sample:7"). */
    String key();

    /** The site's name as the screens show it ("Food.com"). */
    String name();

    /**
     * One page of results for `query` (already trimmed, never empty), page 0
     * first. An empty page with `more` false is "nothing found", not a
     * failure.
     */
    Results search(String query, int page) throws IOException, InterruptedException;

    /** The whole recipe for an id from one of this source's hits. */
    Recipe recipe(String id) throws IOException, InterruptedException;

    /**
     * A picture this source named in a hit or a recipe, as the bytes of a
     * JPEG, PNG, GIF or WebP. Like ids, every picture a source names starts
     * with its key and a colon ("sample:curry"; a site's would be
     * "foodcom:https://..."), and only that source is asked for it. A
     * source on the web fetches it with {@link Web#image}.
     */
    byte[] image(String ref) throws IOException, InterruptedException;
}
