package com.dictation.xp3;

import com.xp3.common.Check;

final class FillerWordsTest {
    private FillerWordsTest() {}

    static void run(Check check) {
        expect(check, "Um, I like tea. Uh, do you know the way?", "I like tea. Do you know the way?");
        expect(check, "Um, um, erm. Uh?", "");
        expect(check, "Um we found it, uh. Um, next question.", "We found it. Next question.");
        expect(check, "Yes, um, I understand.", "Yes, I understand.");
        expect(check, "I was, um, ready. It was done, um", "I was ready. It was done");
        expect(check, "You know, we should go. You know, it's late.", "We should go. It's late.");
        expect(check, "I thought, you know, we should wait.", "I thought we should wait.");
        expect(check, "It was, like, really good. I, like, totally forgot.", "It was really good. I totally forgot.");
        expect(check, "Like, it wasn't bad. It was like really good", "It wasn't bad. It was really good");
        expect(check, "It was like really good. I want another.", "It was really good. I want another.");
        expect(check, "um i like tea", "i like tea");

        keep(check, "We like it. It looks like rain. It was like really good coffee.");
        keep(check, "Like I said, we need it. Like, I said we need it.");
        keep(check, "Please share, like, and subscribe. Click like, then share.");
        keep(check, "It was like five miles away. It was, like, three hours.");
        keep(check, "You know the way. Do you know, or should I check? You know, right?");
        keep(check, "Do you know, by any chance, where it is? You know, don't you?");
        keep(check, "An umbrella, a drum, and some humanity. She said \"um\".");

        StreamDisplay.Update rawLive = new StreamDisplay.Update("Um,", " I like tea", "Um,");
        StreamDisplay.Update rawEnd = new StreamDisplay.Update(" I like tea.", "", "Um, I like tea.");
        FillerWords disabled = new FillerWords(false);
        check.ok("disabled live output is untouched", disabled.apply(rawLive, false) == rawLive);
        check.ok("disabled final output is untouched", disabled.apply(rawEnd, true) == rawEnd);

        FillerWords live = new FillerWords(true);
        StreamDisplay.Update partial = live.apply(new StreamDisplay.Update("An", " um", "An"), false);
        check.same("unfinished um is not committed", "", partial.commitDelta);
        StreamDisplay.Update end = live.apply(new StreamDisplay.Update(" umbrella.", "", "An umbrella."), true);
        check.same("tentative um can become umbrella", "An umbrella.", end.commitDelta);

        live = new FillerWords(true);
        partial = live.apply(new StreamDisplay.Update("It was,", " like, really good", "It was,"), false);
        check.same("preview can show the cleaned phrase", "It was really good", partial.settled + partial.tentative);
        check.same("comma stays tentative while it might need removing", "It", partial.settled);
        end = live.apply(new StreamDisplay.Update(" like, really good.", "", "It was, like, really good."), true);
        check.same("final delta replaces the entire preview", " was really good.", end.commitDelta);
    }

    private static void keep(Check check, String text) {
        expect(check, text, text);
    }

    private static void expect(Check check, String raw, String expected) {
        StreamDisplay.Update whole = new FillerWords(true).apply(new StreamDisplay.Update(raw, "", raw), true);
        check.same(raw, expected, whole.settled);
        // Try every finish boundary, settling one word at a time before it. Lookahead and
        // punctuation repairs must not depend on which update supplied a word.
        String[] words = raw.split(" ");
        for (int liveWords = 0; liveWords <= words.length; liveWords++) {
            FillerWords filter = new FillerWords(true);
            String committed = "";
            String rawSettled = "";
            for (int i = 0; i < liveWords; i++) {
                String delta = i == 0 ? words[i] : " " + words[i];
                rawSettled += delta;
                String rawTentative = raw.substring(rawSettled.length());
                StreamDisplay.Update live = filter.apply(new StreamDisplay.Update(delta, rawTentative, rawSettled), false);
                committed += live.commitDelta;
                check.same("committed prefix: " + raw, committed, live.settled);
                check.same("live preview: " + raw, expected, committed + live.tentative);
            }
            String tail = raw.substring(rawSettled.length());
            StreamDisplay.Update end = filter.apply(new StreamDisplay.Update(tail, "", raw), true);
            check.same("streamed final: " + raw, expected, committed + end.commitDelta);
            check.same("no composing text at finish: " + raw, "", end.tentative);
        }
    }
}
