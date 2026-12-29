package com.dreamingspanish.xp3.catalog;

/** Safe, displayable outcomes; never returns provider response bodies or credentials. */
public enum SignIn {
    CODE_SENT,
    SIGNED_IN,
    /** Dreaming has no account for this email. */
    NO_ACCOUNT,
    /** An account can't be created for an email that already has one. */
    HAS_ACCOUNT,
    /** Dreaming can't send email to this address. */
    EMAIL_REFUSED,
    /** Dreaming doesn't allow this name on a new account. */
    NAME_REFUSED,
    /** Dreaming refused this email or code. */
    REJECTED,
    CODE_EXPIRED,
    /** Dreaming paused code sign-in for this account until its emailed link is used. */
    CODES_PAUSED,
    /** No more code emails today. */
    EMAIL_LIMIT,
    RATE_LIMITED,
    /** Dreaming wants a CAPTCHA, which this app can't show and must not get around. */
    CAPTCHA,
    /** Dreaming answered, but not with a usable sign-in. */
    UNAVAILABLE
}
