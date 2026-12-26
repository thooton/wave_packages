package com.dreamingspanish.xp3.catalog;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Made-up videos at every score, for the UI and QA: no network. Their watch
 * pages are well-formed but name no real video.
 */
public final class Fixture implements Catalog {
    static final int PAGE = 20;
    private static final String[] TOPICS = {
        "En el mercado", "Mi perro Toby", "Un día en Madrid", "La comida de México",
        "Cómo hacer tortilla", "Historia de los aztecas", "Viaje a Patagonia",
        "Hablemos de política", "El fútbol en Argentina", "Mis vacaciones",
    };
    private static final String[] GUIDES = {"Pablo", "Agustina", "Andrea", "Cristian", "Sandra"};

    private final List<Video> all = new ArrayList<Video>();
    /** Fails every request when true: the error states. */
    public volatile boolean offline;
    /** How long each request takes, to see the spinners. */
    public volatile long delayMillis = 300;
    /** Optional public sample; otherwise use the mock fallback decision. */
    private final String sampleStream;

    private final Playback fallback;

    public Fixture(String sampleStream, boolean signIn) {
        this.sampleStream = sampleStream;
        this.fallback = signIn ? Playback.SIGN_IN : Playback.UNAVAILABLE;
        for (int i = 0; i < 300; i++) {
            int difficulty = i / 3;
            String level = difficulty < 20 ? "Superbeginner" : difficulty < 45 ? "Beginner"
                : difficulty < 75 ? "Intermediate" : "Advanced";
            // Raw scores are the site's: 200 + 24 per displayed point.
            all.add(new Video(String.format(java.util.Locale.ROOT, "f1c7e5000000000000%06d", i),
                TOPICS[i % TOPICS.length] + " " + (i + 1), 200 + difficulty * 24.0,
                120 + (i * 37) % 1500, level, Arrays.asList(GUIDES[i % GUIDES.length])));
        }
    }

    private void wait_() throws IOException {
        try {
            Thread.sleep(delayMillis);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("interrupted");
        }
        if (offline) throw new IOException("No connection");
    }

    @Override
    public Page page(String cursor) throws IOException {
        wait_();
        if (cursor == null) return at(0);
        int n = Integer.parseInt(cursor.substring(1));
        return cursor.charAt(0) == '-' ? at(Math.max(0, n - PAGE), n) : at(n);
    }

    @Override
    public Page from(int difficulty) throws IOException {
        wait_();
        int i = 0;
        while (i < all.size() && all.get(i).difficulty < difficulty) i++;
        if (i >= all.size()) return new Page(new ArrayList<Video>(), "-" + all.size(), null);
        return at(i);
    }

    private Page at(int start) {
        return at(start, Math.min(all.size(), start + PAGE));
    }

    /** Cursors: "+n" is the page from n on, "-n" the page that ends just before n. */
    private Page at(int start, int end) {
        return new Page(new ArrayList<Video>(all.subList(start, end)),
            start == 0 ? null : "-" + start,
            end >= all.size() ? null : "+" + end);
    }

    @Override
    public void refresh() throws IOException {
        wait_();
    }

    @Override
    public Playback play(Video video) throws IOException {
        wait_();
        return sampleStream == null ? fallback : new Playback(sampleStream);
    }
}
