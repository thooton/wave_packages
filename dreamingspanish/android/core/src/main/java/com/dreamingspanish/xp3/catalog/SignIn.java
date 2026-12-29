package com.dreamingspanish.xp3.catalog;

/** Safe, displayable outcomes; never returns provider response bodies or credentials. */
public enum SignIn {
    CODE_SENT, SIGNED_IN, REJECTED, RATE_LIMITED, UNAVAILABLE
}
