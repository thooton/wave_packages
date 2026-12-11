package com.android.i18n.phonenumbers;

/** javac stub: the framework's libphonenumber (hidden API, used by android.text.util.Linkify). */
public class PhoneNumberUtil {
    public enum Leniency { POSSIBLE, VALID, STRICT_GROUPING, EXACT_GROUPING }

    public static PhoneNumberUtil getInstance() {
        throw new RuntimeException("stub");
    }

    public Iterable<Object> findNumbers(CharSequence text, String defaultRegion, Leniency leniency, long maxTries) {
        throw new RuntimeException("stub");
    }
}
