#!/usr/bin/env python3
"""Exercise the production renewal gate with an in-flight ACS request and a credential clear."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
WAVE = ROOT / 'apps/BMms/java/com/android/mms/wave'
SOURCES = [WAVE / f'{name}.java' for name in ('WaveRcsRenewalGate', 'WaveRcsUploadState')]

HARNESS = r'''package com.android.mms.wave;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

public final class RenewalGateTest {
    public static void main(String[] args) throws Exception {
        WaveRcsRenewalGate gate = new WaveRcsRenewalGate();
        CountDownLatch issued = new CountDownLatch(1);
        CountDownLatch reply = new CountDownLatch(1);
        FutureTask<Boolean> renewal = new FutureTask<>(() -> {
            WaveRcsRenewalGate.Ticket ticket = gate.begin();
            assert ticket != null;
            try {
                issued.countDown();
                if (!reply.await(3, TimeUnit.SECONDS)) throw new AssertionError("no response");
                synchronized (gate) {
                    return gate.isCurrent(ticket);
                }
            } finally {
                gate.finish(ticket);
            }
        });
        Thread worker = new Thread(renewal, "mock-acs");
        worker.start();
        if (!issued.await(3, TimeUnit.SECONDS)) throw new AssertionError("request didn't start");
        try {
            assert gate.begin() == null : "concurrent renewal was admitted";
            gate.invalidate(); // Disconnect or setup replacement must not wait for the network.
            assert gate.begin() == null : "invalidated request is still in flight";
        } finally {
            reply.countDown();
        }
        assert !renewal.get(3, TimeUnit.SECONDS) : "disconnect was undone by a late renewal";

        WaveRcsRenewalGate.Ticket old = gate.begin();
        assert gate.isCurrent(old);
        gate.finish(old);
        WaveRcsRenewalGate.Ticket next = gate.begin();
        gate.finish(old);
        assert !gate.isCurrent(old);
        assert gate.isCurrent(next) : "late cleanup released a newer renewal";
        gate.finish(next);

        WaveRcsUploadState upload = new WaveRcsUploadState();
        Object bridge = new Object();
        assert !upload.shouldSend(null, "new", "new", true);
        assert !upload.shouldSend(bridge, "old", "new", true);
        assert !upload.shouldSend(bridge, "new", null, true);
        assert upload.shouldSend(bridge, "new", "new", false);
        assert upload.shouldSend(bridge, "new", "new", false) : "failed queue must not deduplicate";
        upload.recordQueued(bridge, "new");
        assert !upload.shouldSend(bridge, "new", "new", false);
        assert upload.shouldSend(bridge, "newer", "newer", false);
        assert upload.shouldSend(new Object(), "new", "new", false);
        upload.reset();
        assert upload.shouldSend(bridge, "new", "new", false);
    }
}
'''

with tempfile.TemporaryDirectory(prefix='rcs-renewal-') as temp:
    test = Path(temp) / 'RenewalGateTest.java'
    test.write_text(HARNESS)
    subprocess.run(['javac', '-d', temp, *map(str, SOURCES), str(test)], check=True)
    subprocess.run(['java', '-ea', '-cp', temp, 'com.android.mms.wave.RenewalGateTest'], check=True)
print('PASS: RCS renewals serialize and late replies cannot undo disconnect')
