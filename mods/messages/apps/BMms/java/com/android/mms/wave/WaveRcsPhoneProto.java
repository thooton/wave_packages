package com.android.mms.wave;

import java.nio.charset.StandardCharsets;

/**
 * Pure decoder for the Lavbp (TachyonPhoneData) protobuf stored in Google Messages'
 * settings row (key=TACHYON_PHONE, sub_key=phone number).
 * Kept free of Android classes so tools/testing/rcs_phone_registration_test.py can run it.
 */
final class WaveRcsPhoneProto {
    static final class Info {
        byte[] token;
        long expiresAtMs;
        byte[] publicKey;
        byte[] privateKey;
        byte[] serverRegistrationId;
    }

    private WaveRcsPhoneProto() {}

    static Info parsePhoneData(byte[] data) {
        if (data == null || data.length == 0) return null;
        Info info = new Info();
        Proto p = new Proto(data);
        try {
            while (p.hasMore()) {
                int tag = (int) p.varint();
                if (tag <= 0) return null;
                int field = tag >>> 3;
                int wire = tag & 7;
                if (field == 1 && wire == 2) {
                    byte[] id = p.bytes();
                    if (id != null && id.length > 0 && isPrintableUtf8(id)) {
                        info.serverRegistrationId = id;
                    }
                } else if (field == 2 && wire == 2) {
                    info.token = p.bytes();
                } else if (field == 3 && wire == 0) {
                    info.expiresAtMs = p.varint();
                } else if (field == 4 && wire == 2) {
                    info.publicKey = p.bytes();
                } else if (field == 5 && wire == 2) {
                    info.privateKey = p.bytes();
                } else if (field == 8 && wire == 2) {
                    byte[] sid = p.bytes();
                    if (info.serverRegistrationId == null && sid != null && sid.length > 0) {
                        info.serverRegistrationId = sid;
                    }
                } else if (!p.skip(wire)) {
                    return null;
                }
            }
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static final class Proto {
        private final byte[] b;
        private int i = 0;

        Proto(byte[] b) { this.b = b; }

        boolean hasMore() { return i < b.length; }

        long varint() {
            long out = 0;
            int shift = 0;
            while (i < b.length && shift < 64) {
                int x = b[i++] & 0xff;
                out |= (long) (x & 0x7f) << shift;
                if ((x & 0x80) == 0) return out;
                shift += 7;
            }
            throw new IllegalArgumentException("bad varint");
        }

        byte[] bytes() {
            long len = varint();
            if (len < 0 || len > b.length - i) throw new IllegalArgumentException("bad length");
            byte[] out = new byte[(int) len];
            System.arraycopy(b, i, out, 0, out.length);
            i += out.length;
            return out;
        }

        boolean skip(int wire) {
            switch (wire) {
                case 0: varint(); return true;
                case 1: if (i + 8 > b.length) return false; i += 8; return true;
                case 2: bytes(); return true;
                case 5: if (i + 4 > b.length) return false; i += 4; return true;
                default: return false;
            }
        }
    }

    static boolean isPrintableUtf8(byte[] bytes) {
        if (bytes == null || bytes.length == 0) return false;
        String s = new String(bytes, StandardCharsets.UTF_8);
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch < 0x20 || ch > 0x7e) return false;
        }
        return s.length() > 0;
    }
}
