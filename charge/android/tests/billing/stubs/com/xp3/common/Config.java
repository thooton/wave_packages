package com.xp3.common;
/** A setup file that answers every field; anything unasked keeps Charge's default. */
public final class Config {
    public String get(String name) { return "refreshToken".equals(name) ? "rt" : null; }
}
