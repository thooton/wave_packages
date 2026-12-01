#!/usr/bin/env python3
"""Exercise the incoming iMessage block-list adapter against a fake Android provider."""
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "apps/BMms/java/com/android/mms/transaction/WaveIMessageBlocklist.java"

STUBS = {
    "android/content/Context.java": """
package android.content;
public class Context {}
""",
    "android/util/Log.java": """
package android.util;
public class Log {
    public static int w(String tag, String message) { return 0; }
}
""",
    "android/provider/BlockedNumberContract.java": """
package android.provider;
import android.content.Context;
import java.util.HashSet;
import java.util.Set;
public class BlockedNumberContract {
    public static final Set<String> blocked = new HashSet<>();
    public static String checked;
    public static RuntimeException failure;
    public static boolean isBlocked(Context context, String number) {
        checked = number;
        if (failure != null) throw failure;
        return blocked.contains(number);
    }
}
""",
    "com/android/mms/transaction/BlocklistTest.java": """
package com.android.mms.transaction;
import android.content.Context;
import android.provider.BlockedNumberContract;
public class BlocklistTest {
    private static final Context CONTEXT = new Context();

    private static void check(boolean condition, String label) {
        if (!condition) throw new AssertionError(label);
    }

    public static void main(String[] args) {
        String number = "+12025550123";
        String sender = " TEL:" + number + " ";
        check(!WaveIMessageBlocklist.isBlocked(CONTEXT, sender), "unblocked sender");
        BlockedNumberContract.blocked.add(number);
        check(WaveIMessageBlocklist.isBlocked(CONTEXT, sender), "newly blocked tel handle");
        check(WaveIMessageBlocklist.isBlocked(CONTEXT, number), "bare phone handle");
        check(!WaveIMessageBlocklist.isBlocked(CONTEXT, "tel:+12025550124"), "other sender allowed");

        String formatted = "(202) 555-0123";
        BlockedNumberContract.blocked.add(formatted);
        check(WaveIMessageBlocklist.isBlocked(CONTEXT, "tel:" + formatted), "original formatting");
        check(formatted.equals(BlockedNumberContract.checked), "Android handles canonical matching");

        for (String other : new String[]{null, "", "tel:", "mailto:" + number,
                "mailto:12025550123@example.test", "12025550123@example.test"}) {
            BlockedNumberContract.checked = null;
            check(!WaveIMessageBlocklist.isBlocked(CONTEXT, other), "not a phone number: " + other);
            check(BlockedNumberContract.checked == null, "not queried: " + other);
        }

        for (RuntimeException failure : new RuntimeException[]{new SecurityException(),
                new IllegalArgumentException()}) {
            BlockedNumberContract.failure = failure;
            check(!WaveIMessageBlocklist.isBlocked(CONTEXT, sender), "fallback for unavailable provider");
        }
        BlockedNumberContract.failure = null;
        BlockedNumberContract.blocked.remove(number);
        check(!WaveIMessageBlocklist.isBlocked(CONTEXT, sender), "unblocking applies without restart");
        System.out.println("PASS: iMessage checks Android blocked numbers without caching results");
    }
}
""",
}

if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as work:
        tmp = Path(work)
        sources = [str(SOURCE)]
        for name, text in STUBS.items():
            file = tmp / name
            file.parent.mkdir(parents=True, exist_ok=True)
            file.write_text(text)
            sources.append(str(file))
        subprocess.run(["javac", "--release", "8", "-d", work, *sources], check=True)
        subprocess.run(["java", "-cp", work, "com.android.mms.transaction.BlocklistTest"], check=True)
