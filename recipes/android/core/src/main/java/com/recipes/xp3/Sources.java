package com.recipes.xp3;

/**
 * The sources the app searches. This is the one place to plug a recipe
 * site in: add it to the list (and the INTERNET permission to the
 * manifest, which the samples don't need). See AGENTS.md, "Adding a
 * source".
 */
public final class Sources {

    private Sources() {}

    /** How long each sample call takes, so the spinners show as they would with a site. */
    static final long SAMPLE_DELAY_MS = 700;

    public static Combined standard() {
        return new Combined(new Sample(SAMPLE_DELAY_MS));
    }
}
