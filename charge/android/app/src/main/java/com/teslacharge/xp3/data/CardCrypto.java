package com.teslacharge.xp3.data;

import org.json.JSONObject;

import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.spec.MGF1ParameterSpec;
import java.security.spec.RSAPublicKeySpec;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Base64;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.OAEPParameterSpec;
import javax.crypto.spec.PSource;
import javax.crypto.spec.SecretKeySpec;

/**
 * Seals the number, expiry and security code of a card for Adyen, the
 * processor behind Tesla's wallet, so that only Adyen can read the number and
 * code. This is Adyen's own client-side scheme: a compact JWE (RSA-OAEP-256,
 * A256GCM) around {"number": ..., "generationtime": ...}.
 */
final class CardCrypto {
    /** Adyen's public key for Tesla's live account, as the Tesla app carries it: exponent|modulus. */
    static final String LIVE_KEY =
        "10001|CE6C2A5CAF80E04CA3CCC5C28E9E39A6381C9D9A3CF3C4DE21C216790DA39540D9D4DD83322913891C64"
        + "6165771BCEECA258F62A05AAEEA026308D4A2675FA9FD2895CFA5F75977AE2809D2C7899AF6E0869E64832A5F6"
        + "338163DB2DEBD920C2E1CF0DF71F58DCEB4CE98A9D82A0266CEE82CF81D69481D755922B184E70083BBE7376D3"
        + "D406990AFC2297E17E7D1998251B18300DFF4A0B7E9F5601CAD5AA4C96927B2CA10FC31DB157AA4AC7B5D9DDE2"
        + "690186C2CE939B1810CBDD553DC2AA5590A0F90067A69EF3348B540A00D3D23A275403030AC4C95F8763FC96B2"
        + "F6E3DB6AA4AE305E53E4CC76A237376F9EBE478F39FE9485E2CA344AB578D8FB6ECB";

    private CardCrypto() {}

    static String seal(String field, String value, String key) throws ApiException {
        try {
            SimpleDateFormat time = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US);
            time.setTimeZone(TimeZone.getTimeZone("UTC"));
            String plain = new JSONObject().put(field, value)
                .put("generationtime", time.format(new Date())).toString();
            return jwe(plain, key);
        } catch (Exception e) {
            throw new ApiException("The card could not be encrypted.", 500, e);
        }
    }

    private static String jwe(String plain, String key) throws Exception {
        SecureRandom random = new SecureRandom();
        byte[] content = new byte[32];
        byte[] iv = new byte[12];
        random.nextBytes(content);
        random.nextBytes(iv);

        // Both digests are named: left to the transformation string, Android
        // uses SHA-1 for the mask and the processor cannot open the result.
        Cipher rsa = Cipher.getInstance("RSA/ECB/OAEPWithSHA-256AndMGF1Padding");
        rsa.init(
            Cipher.ENCRYPT_MODE,
            publicKey(key),
            new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256, PSource.PSpecified.DEFAULT)
        );
        String sealedKey = base64Url(rsa.doFinal(content));

        String header = base64Url(
            "{\"alg\":\"RSA-OAEP-256\",\"enc\":\"A256GCM\",\"version\":\"1\"}".getBytes(StandardCharsets.UTF_8)
        );
        Cipher aes = Cipher.getInstance("AES/GCM/NoPadding");
        aes.init(Cipher.ENCRYPT_MODE, new SecretKeySpec(content, "AES"), new GCMParameterSpec(128, iv));
        aes.updateAAD(header.getBytes(StandardCharsets.US_ASCII));
        byte[] sealed = aes.doFinal(plain.getBytes(StandardCharsets.UTF_8));
        int tag = sealed.length - 16;
        return header + "." + sealedKey + "." + base64Url(iv)
            + "." + base64Url(Arrays.copyOfRange(sealed, 0, tag))
            + "." + base64Url(Arrays.copyOfRange(sealed, tag, sealed.length));
    }

    private static PublicKey publicKey(String key) throws Exception {
        String[] parts = key.split("\\|");
        return KeyFactory.getInstance("RSA").generatePublic(
            new RSAPublicKeySpec(new BigInteger(parts[1], 16), new BigInteger(parts[0], 16))
        );
    }

    private static String base64Url(byte[] bytes) {
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }
}
