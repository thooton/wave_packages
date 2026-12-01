package com.recipes.xp3;

/** A collection in the browse index; its ordered recipe links are loaded on opening. */
public final class RecipeCollection {
    public final String id, title, image;
    public final int count;

    RecipeCollection(String id, String title, String image, int count) {
        this.id = id;
        this.title = title;
        this.image = image;
        this.count = count;
    }
}
