package com.android.mms.wave;

/** Handler-owned deduplication of credentials that have actually reached a transport queue. */
final class WaveRcsUploadState {
    private Object lastTransport;
    private String lastPayload;

    boolean shouldSend(Object transport, String payload, String current, boolean force) {
        return transport != null && payload != null && payload.equals(current)
                && (force || transport != lastTransport || !payload.equals(lastPayload));
    }

    void recordQueued(Object transport, String payload) {
        lastTransport = transport;
        lastPayload = payload;
    }

    void reset() {
        lastTransport = null;
        lastPayload = null;
    }
}
