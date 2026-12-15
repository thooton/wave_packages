package com.android.mms.wave;

/** Serializes ACS renewals without blocking user-initiated credential changes on network I/O. */
final class WaveRcsRenewalGate {
    static final class Ticket {}

    private Ticket active;
    private boolean invalidated;

    synchronized Ticket begin() {
        if (active != null) return null;
        invalidated = false;
        active = new Ticket();
        return active;
    }

    synchronized boolean isCurrent(Ticket ticket) {
        return ticket != null && active == ticket && !invalidated;
    }

    synchronized void invalidate() {
        invalidated = true;
    }

    synchronized void finish(Ticket ticket) {
        if (active == ticket) active = null;
    }
}
