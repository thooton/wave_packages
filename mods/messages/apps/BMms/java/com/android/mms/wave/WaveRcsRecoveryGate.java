package com.android.mms.wave;

/** Bounds automatic recovery when the active core repeatedly reports an unusable token. */
final class WaveRcsRecoveryGate {
    static final long INTERVAL_MS = 15L * 60L * 1000L;

    private long lastMs;

    synchronized boolean claim(long nowMs) {
        if (lastMs != 0L && nowMs >= lastMs && nowMs - lastMs < INTERVAL_MS) return false;
        lastMs = nowMs;
        return true;
    }

    synchronized void reset() {
        lastMs = 0L;
    }
}
