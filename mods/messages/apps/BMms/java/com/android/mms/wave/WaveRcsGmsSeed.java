package com.android.mms.wave;

/**
 * Builds the minimal GMS settings needed for Google Play Services to answer Google Messages'
 * Constellation GetIidToken request without a Google account.
 *
 * GMS fetches the real GCM-scoped Instance ID token itself once the device Check-In has completed,
 * but signing the GetIidToken response requires the Constellation EC private key. Normally that
 * key is created during Google account consent sync, which never runs in the temporary sandboxed
 * GMS; seeding the key lets GMS fetch and sign a real token.
 */
final class WaveRcsGmsSeed {
    private WaveRcsGmsSeed() {}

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
