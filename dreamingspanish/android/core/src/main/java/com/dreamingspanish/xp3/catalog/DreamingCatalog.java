package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Disk;
import com.xp3.common.Http;
import com.xp3.common.Json;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

final class DreamingCatalog implements Catalog {
    private static final int PAGE_SIZE = 24;
    private static final String FEED = "/videos/prod/es.json";
    private static final long CACHE_AGE_MS = TimeUnit.DAYS.toMillis(1);
    private static final Pattern VIDEO_ID = Pattern.compile("[0-9a-f]{24}");
    private final URI origin;
    private final Http http = new Http();
    private final File cache;
    private final AccountPlayback player;
    private List<Video> snapshot;
    private int generation;
    /** The site's Easy order. */
    private static final Comparator<Video> EASY = Comparator.comparingDouble((Video v) -> v.rawDifficulty).thenComparing(v -> v.id);

    DreamingCatalog(URI origin, File privateDir) {
        this(origin, privateDir, null);
    }

    DreamingCatalog(URI origin, File privateDir, Hls.Reader playlists) {
        this(origin, privateDir, playlists, false);
    }

    DreamingCatalog(URI origin, File privateDir, Hls.Reader playlists, boolean inspectRendition) {
        this.origin = origin;
        cache = privateDir == null ? null : new File(privateDir, "free-spanish-v1.json");
        player = new AccountPlayback(http, origin, privateDir,
            playlists == null ? uri -> Hls.fetch(http, uri) : playlists, inspectRendition);
    }

    @Override public synchronized Page page(String cursor) throws IOException {
        load();
        if (cursor == null) return forwardFrom(0);
        if (cursor.length() <= 35) {
            String[] parts = cursor.split(":", -1);
            try {
                if (parts.length == 3 && Integer.parseInt(parts[0]) == generation) {
                    int start = Integer.parseInt(parts[1]);
                    int end = Integer.parseInt(parts[2]);
                    if (start >= 0 && start < end && end <= snapshot.size() && end - start <= PAGE_SIZE) {
                        return range(start, end);
                    }
                }
            } catch (NumberFormatException ignored) { }
        }
        throw new IOException("That catalog page is no longer available.");
    }

    @Override public synchronized Page from(int difficulty) throws IOException {
        if (difficulty < 0 || difficulty > 100) throw new IOException("Enter a difficulty from 0 to 100.");
        load();
        int lo = 0;
        int hi = snapshot.size();
        while (lo < hi) {
            int mid = lo + (hi - lo) / 2;
            if (snapshot.get(mid).difficulty < difficulty) lo = mid + 1;
            else hi = mid;
        }
        return forwardFrom(lo);
    }

    @Override public synchronized Video previous(Video video) throws IOException {
        if (snapshot == null) load();
        // As with next(), use its place even if a refresh removed it.
        for (int i = snapshot.size() - 1; i >= 0; i--) {
            Video other = snapshot.get(i);
            if (EASY.compare(other, video) < 0) return other;
        }
        return null;
    }

    @Override public synchronized Video next(Video video) throws IOException {
        if (snapshot == null) load();
        // By its place rather than itself: a newer snapshot may have come since, without it.
        for (Video other : snapshot) if (EASY.compare(other, video) > 0) return other;
        return null;
    }

    @Override public synchronized void refresh() throws IOException {
        Http.Response response = request(http, Http.Request.to(origin.resolve(FEED)).timeout(30000));
        Http.requireSuccess(response.status(), "Dreaming Spanish catalog");
        snapshot = parse(response.body());
        generation++;
        if (cache != null) {
            // Keep only the free, rated entries and the fields we actually display.
            List<Object> rows = new ArrayList<>(snapshot.size());
            for (Video v : snapshot) {
                rows.add(Json.map("_id", v.id, "difficultyScore", v.rawDifficulty,
                    "title", v.title, "duration", v.durationSeconds, "level", v.level,
                    "guides", v.guides, "private", false, "language", "es"));
            }
            try {
                Disk.write(cache, Json.write(Json.map("videos", rows)), false);
            } catch (IOException ignored) {
                // The fetched catalog still works without a disk cache.
            }
        }
    }

    @Override public Playback play(Video video) throws IOException {
        // Do not request details/streams for arbitrary IDs. Only our free snapshot
        // can nominate a video, and its access is rechecked by the watch service.
        return listed(video) ? player.resolve(video.id) : Playback.UNAVAILABLE;
    }

    @Override public SignIn requestCode(String email) throws IOException {
        return player.requestCode(email);
    }

    @Override public SignIn createAccount(String name, String email) throws IOException {
        return player.createAccount(name, email);
    }

    @Override public SignIn verifyCode(String code) throws IOException {
        return player.verifyCode(code);
    }

    @Override public void haveCode(String email) {
        player.haveCode(email);
    }

    @Override public boolean signedIn() {
        return player.signedIn();
    }

    @Override public void signOut() {
        player.signOut();
    }

    private synchronized boolean listed(Video video) {
        return snapshot != null && snapshot.contains(video);
    }

    static Http.Response request(Http http, Http.Request request) throws IOException {
        try {
            return http.send(request.header("Accept", "application/json"));
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Request cancelled.");
        }
    }

    private void load() throws IOException {
        if (snapshot != null) return;
        List<Video> saved = null;
        long age = -1;
        if (cache != null) {
            String data = Disk.read(cache, 8000000);
            if (data != null) {
                try {
                    saved = parse(data);
                    age = System.currentTimeMillis() - cache.lastModified();
                } catch (IOException ignored) {
                    // Corrupt or obsolete cache: load fresh instead.
                }
            }
        }
        if (saved != null && age >= 0 && age < CACHE_AGE_MS) {
            snapshot = saved;
            return;
        }
        try {
            refresh();
        } catch (IOException e) {
            if (saved == null || Thread.currentThread().isInterrupted()) throw e;
            snapshot = saved;
        }
    }

    private Page forwardFrom(int start) {
        return range(start, Math.min(start + PAGE_SIZE, snapshot.size()));
    }

    private Page range(int start, int end) {
        String prev = start == 0 ? null : cursor(Math.max(0, start - PAGE_SIZE), start);
        String next = end == snapshot.size() ? null : cursor(end, Math.min(end + PAGE_SIZE, snapshot.size()));
        return new Page(snapshot.subList(start, end), prev, next);
    }

    private String cursor(int start, int end) {
        return generation + ":" + start + ":" + end;
    }

    private static List<Video> parse(String data) throws IOException {
        try {
            List<Video> free = new ArrayList<>();
            Set<String> seen = new HashSet<>();
            Set<String> duplicates = new HashSet<>();
            for (Object item : Json.array(Json.object(Json.parse(data)).get("videos"))) {
                if (!(item instanceof Map)) continue;
                Map<String, Object> row = Json.object(item);
                String id = Json.text(row, "_id");
                if (id == null || !VIDEO_ID.matcher(id).matches()) continue;
                if (!seen.add(id)) duplicates.add(id);
                if (!Boolean.FALSE.equals(row.get("private")) || !"es".equals(row.get("language"))) continue;
                String title = Json.text(row, "title");
                Double difficulty = Json.number(row, "difficultyScore");
                if (title == null || title.trim().isEmpty() || difficulty == null || !Double.isFinite(difficulty)) {
                    continue; // Unknown scores must never be presented as zero or a guessed level.
                }
                Double duration = Json.number(row, "duration");
                int seconds = duration != null && duration >= 1 && duration <= Integer.MAX_VALUE
                    ? duration.intValue() : 0;
                List<String> guides = new ArrayList<>();
                for (Object guide : Json.children(row, "guides")) {
                    if (guide instanceof String && !((String) guide).trim().isEmpty()) guides.add((String) guide);
                }
                free.add(new Video(id, title, difficulty, seconds, level(Json.text(row, "level")), guides));
            }
            free.removeIf(v -> duplicates.contains(v.id)); // Do not choose between conflicting flags.
            free.sort(EASY);
            if (!free.isEmpty()) return free;
        } catch (IllegalArgumentException ignored) { }
        throw new IOException("Dreaming Spanish returned no readable free videos.");
    }

    private static String level(String raw) {
        if (raw == null || raw.isEmpty()) return null;
        // The slim cache preserves the label. The feed uses lower-case names.
        return raw.substring(0, 1).toUpperCase(Locale.ROOT) + raw.substring(1);
    }
}
