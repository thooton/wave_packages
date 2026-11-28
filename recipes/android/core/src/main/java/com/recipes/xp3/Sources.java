package com.recipes.xp3;

/**
 * The sources the app searches. This is the one place to plug a recipe
 * site in. See AGENTS.md, "Adding a source".
 */
public final class Sources {

    private Sources() {}

    /** How long each sample call takes, so the spinners show as they would with a site. */
    static final long SAMPLE_DELAY_MS = 700;

    /** What the app searches once set up: NYT Cooking, through the recipe server at `server`. */
    public static Combined standard(String server, String token) {
        return new Combined(new Server(server, token, Web.NETWORK));
    }

    /** The made-up recipes, for trying the screens without a setup or the network. */
    public static Combined sample() {
        return new Combined(new Sample(SAMPLE_DELAY_MS));
    }
}
