package com.dictation.xp3;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Optional English transcript cleanup, downstream of the recognizer's raw stream. */
public final class FillerWords {
    private final boolean enabled;
    private final List<String> waiting = new ArrayList<>();
    private final Renderer renderer = new Renderer();
    private String settled = "";

    public FillerWords(boolean enabled) {
        this.enabled = enabled;
    }

    /**
     * Only commit decisions made with settled words. A tentative word might be unfinished
     * (e.g. "um" could become "umbrella"), or its punctuation might still change.
     */
    public StreamDisplay.Update apply(StreamDisplay.Update raw, boolean finished) {
        if (!enabled) return raw;
        addWords(waiting, raw.commitDelta);
        StringBuilder delta = new StringBuilder();
        int consumed = renderer.render(waiting, finished, delta);
        waiting.subList(0, consumed).clear();
        if (finished) renderer.finish(delta);
        String commit = delta.toString();
        if (!commit.isEmpty()) settled += commit;

        String tentative = "";
        if (!finished) {
            List<String> preview = new ArrayList<>(waiting);
            addWords(preview, raw.tentative);
            Renderer copy = new Renderer(renderer);
            StringBuilder tail = new StringBuilder();
            copy.render(preview, true, tail);
            copy.finish(tail);
            tentative = tail.toString();
        }
        return new StreamDisplay.Update(commit, tentative, settled);
    }

    private static void addWords(List<String> words, String text) {
        String trimmed = text.trim();
        if (trimmed.isEmpty()) return;
        for (String word : trimmed.split(" +")) words.add(word);
    }

    private static final class Renderer {
        private String previous = "";
        // Keep one output word back: a skipped filler can change its trailing punctuation.
        private String pending = "";
        private boolean capitalize;
        private boolean emitted;

        Renderer() {}

        Renderer(Renderer other) {
            previous = other.previous;
            pending = other.pending;
            capitalize = other.capitalize;
            emitted = other.emitted;
        }

        int render(List<String> words, boolean complete, StringBuilder out) {
            int i = 0;
            while (i < words.size()) {
                String word = words.get(i);
                int length = fillerLength(words, i, complete);
                if (length < 0) break; // Wait for more settled context.

                if (length == 0) {
                    flush(out);
                    pending = capitalize ? Character.toUpperCase(word.charAt(0)) + word.substring(1) : word;
                    capitalize = false;
                } else {
                    if ((pending.isEmpty() || endsSentence(pending)) && Character.isUpperCase(word.charAt(0))) {
                        capitalize = true;
                    }
                    if (!pending.isEmpty() && !endsSentence(pending) && endsSentence(word)) {
                        pending = withoutPunctuation(pending) + word.charAt(word.length() - 1);
                    } else if (pending.endsWith(",") && pending.equalsIgnoreCase(previous)
                        && (!hesitation(word) || likeLead(previous))) {
                        pending = withoutPunctuation(pending);
                    }
                }
                i += length == 0 ? 1 : length;
                previous = words.get(i - 1);
            }
            return i;
        }

        private int fillerLength(List<String> words, int i, boolean complete) {
            String word = words.get(i);
            boolean initial = pending.isEmpty() || endsSentence(pending);
            boolean aside = previous.endsWith(",");
            if (hesitation(word)) return 1;
            if (word.equalsIgnoreCase("you") && (initial || aside)) {
                if (!complete && i + 1 >= words.size()) return -1;
                if (wordAt(words, i + 1).equalsIgnoreCase("know,")) {
                    if (!complete && i + (initial ? 3 : 2) >= words.size()) return -1;
                    return isAside(words, i + 2, initial) ? 2 : 0;
                }
            } else if (word.equalsIgnoreCase("like,")) {
                if (initial) {
                    if (!complete && i + 2 >= words.size()) return -1;
                    return isAside(words, i + 1, true)
                        && !withoutPunctuation(wordAt(words, i + 2)).equalsIgnoreCase("said") ? 1 : 0;
                }
                // Restrict parenthetical "like" so list items and approximations survive.
                if (aside && likeLead(previous)) {
                    if (!complete && i + 1 >= words.size()) return -1;
                    return intensifier(wordAt(words, i + 1)) ? 1 : 0;
                }
            } else if (word.equalsIgnoreCase("like") && linkingVerb(previous)) {
                // ASR often omits commas. Recognize "was like really good" at a sentence
                // end, but keep "was like really good coffee" and "was like five miles".
                if (!complete && i + 1 >= words.size()) return -1;
                if (intensifier(wordAt(words, i + 1))) {
                    if (!complete && i + 3 >= words.size() && !endsSentence(wordAt(words, i + 2))) return -1;
                    String description = wordAt(words, i + 2);
                    if (!description.isEmpty() && (endsSentence(description) || i + 3 == words.size())) return 1;
                }
            }
            return 0;
        }

        void finish(StringBuilder out) {
            if (pending.endsWith(",") && hesitation(previous)) pending = withoutPunctuation(pending);
            flush(out);
        }

        private void flush(StringBuilder out) {
            if (pending.isEmpty()) return;
            if (emitted) out.append(' ');
            out.append(pending);
            pending = "";
            emitted = true;
        }
    }

    private static boolean hesitation(String word) {
        String plain = withoutPunctuation(word);
        return plain.equalsIgnoreCase("um") || plain.equalsIgnoreCase("uh") || plain.equalsIgnoreCase("erm");
    }

    private static boolean isAside(List<String> words, int next, boolean initial) {
        String word = wordAt(words, next).toLowerCase(Locale.ROOT);
        if (initial) {
            // Leave tags and direct questions like "You know, right?" alone.
            String following = wordAt(words, next + 1);
            return (subject(word) || contractedSubject(word)) && !following.isEmpty();
        }
        switch (withoutPunctuation(word)) {
            case "": case "and": case "or": case "but":
                return false;
            default:
                return true;
        }
    }

    private static boolean subject(String word) {
        switch (word) {
            case "i": case "you": case "he": case "she": case "it": case "we": case "they":
                return true;
            default:
                return false;
        }
    }

    private static boolean contractedSubject(String word) {
        switch (word) {
            case "i'm": case "it's": case "that's": case "he's": case "she's":
            case "they're": case "we're": case "you're":
                return true;
            default:
                return false;
        }
    }

    private static boolean likeLead(String word) {
        return subject(withoutPunctuation(word).toLowerCase(Locale.ROOT)) || linkingVerb(word);
    }

    private static boolean linkingVerb(String word) {
        String plain = withoutPunctuation(word).toLowerCase(Locale.ROOT);
        switch (plain) {
            case "am": case "is": case "are": case "was": case "were": case "be": case "been":
                return true;
            default:
                return contractedSubject(plain);
        }
    }

    private static boolean intensifier(String word) {
        switch (word.toLowerCase(Locale.ROOT)) {
            case "really": case "totally": case "absolutely": case "completely": case "so":
                return true;
            default:
                return false;
        }
    }

    private static String wordAt(List<String> words, int i) {
        return i < words.size() ? words.get(i) : "";
    }

    private static String withoutPunctuation(String word) {
        return word.endsWith(",") || endsSentence(word) ? word.substring(0, word.length() - 1) : word;
    }

    private static boolean endsSentence(String word) {
        return word.endsWith(".") || word.endsWith("?") || word.endsWith("!");
    }
}
