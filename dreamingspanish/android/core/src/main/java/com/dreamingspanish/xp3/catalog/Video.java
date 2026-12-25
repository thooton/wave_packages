package com.dreamingspanish.xp3.catalog;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** An explicitly free video and the metadata shown by Dreaming Spanish. */
public final class Video {
    public final String id;
    public final String title;
    public final int difficulty;
    public final int durationSeconds;
    public final String level;
    public final List<String> guides;
    public final String thumbnailUrl;
    public final String watchUrl;
    final double rawDifficulty;

    Video(String id, String title, double rawDifficulty, int durationSeconds, String level,
          List<String> guides) {
        this.id = id;
        this.title = title;
        this.rawDifficulty = rawDifficulty;
        this.difficulty = (int) Math.round(Math.max(0, Math.min(100, (rawDifficulty - 200) * 100 / 2400)));
        this.durationSeconds = durationSeconds;
        this.level = level;
        this.guides = Collections.unmodifiableList(new ArrayList<>(guides));
        this.thumbnailUrl = "https://d36f3pr6g3yfev.cloudfront.net/" + id + ".jpg";
        this.watchUrl = "https://app.dreaming.com/spanish/watch?id=" + id;
    }
}
