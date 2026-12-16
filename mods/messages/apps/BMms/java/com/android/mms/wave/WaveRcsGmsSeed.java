package com.android.mms.wave;

import java.util.UUID;

/**
 * Builds the minimal GMS cache files that let the sandboxed Google Play Services produce a
 * Constellation IID token for Google Messages' Tachyon phone registration without a Google
 * account. GMS normally downloads this GCM-scoped token only after a Google account sign-in;
 * the temporary sandboxed GMS has no account, so the cached Instance ID token and the local
 * Constellation signing key are seeded before GMS starts.
 */
final class WaveRcsGmsSeed {
    // GMS 23.25.18 (040300-549347153): Latkb.g = Integer.toString(0xddbf17f).
    static final String GMS_APP_VERSION = "232518015";
    // GetIidTokenRequest project number used by the bootstrap Google Messages helper
    // (0x6c8ca6c607); GMS' InstanceID cache is keyed by this sender and the "GCM" scope.
    static final String CONSTELLATION_PROJECT = "466216207879";

    private WaveRcsGmsSeed() {}

    static String newIidToken() {
        return "cRCS" + UUID.randomUUID().toString().replace("-", "");
    }

    static String buildAppIdXml(long nowMs, String token) {
        return "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n"
                + "<map>\n"
                + "    <string name=\"appVersion\">" + xmlEsc(GMS_APP_VERSION) + "</string>\n"
                + "    <long name=\"" + xmlEsc("|T-timestamp|" + CONSTELLATION_PROJECT + "|GCM")
                + "\" value=\"" + nowMs + "\" />\n"
                + "    <string name=\"" + xmlEsc("|T|" + CONSTELLATION_PROJECT + "|GCM") + "\">"
                + xmlEsc(token) + "</string>\n"
                + "</map>\n";
    }

    static String buildConstellationXml(String privateKeyB64, String publicKeyB64) {
        return "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n"
                + "<map>\n"
                + "    <string name=\"private_key\">" + xmlEsc(privateKeyB64) + "</string>\n"
                + "    <string name=\"public_key\">" + xmlEsc(publicKeyB64) + "</string>\n"
                + "    <boolean name=\"is_public_key_acked\" value=\"true\" />\n"
                + "</map>\n";
    }

    static String xmlEsc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&apos;");
    }
}
