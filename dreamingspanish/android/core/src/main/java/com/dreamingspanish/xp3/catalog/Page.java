package com.dreamingspanish.xp3.catalog;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public final class Page {
    public final List<Video> videos;
    public final String prev;
    public final String next;

    Page(List<Video> videos, String prev, String next) {
        this.videos = Collections.unmodifiableList(new ArrayList<>(videos));
        this.prev = prev;
        this.next = next;
    }
}
