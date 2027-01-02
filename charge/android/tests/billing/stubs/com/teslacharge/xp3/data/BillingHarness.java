package com.teslacharge.xp3.data;

import org.json.*;
import java.math.BigInteger;
import java.security.*;
import java.security.interfaces.*;
import java.security.spec.MGF1ParameterSpec;
import java.util.*;
import java.util.concurrent.*;
import javax.crypto.Cipher;
import javax.crypto.spec.*;

public final class BillingHarness {
    private static int checks;
    interface Act { void run() throws ApiException; }

    static void check(String what, boolean ok) {
        checks++;
        if (!ok) throw new AssertionError(what + " " + HttpJson.calls);
    }

    static String refused(Act act) {
        try { act.run(); } catch (ApiException e) { return e.getMessage(); }
        throw new AssertionError("should have been refused " + HttpJson.calls);
    }

    public static void main(String[] args) throws Exception {
        HttpJson.reset();
        ChargingRepository repo = ChargingRepository.get(new android.content.Context());

        // Renewing: once, at the price agreed to, after the address.
        JSONObject billing = repo.billing().getJSONObject("membership");
        check("expired offers renewal", Billing.RENEW.equals(billing.optString("action")) && billing.optDouble("price") == 12.99);
        check("expired label", "Expired".equals(Billing.statusLabel(billing)));
        HttpJson.calls.clear();
        repo.renewMembership(12.99, "MONTHLY");
        JSONObject sent = HttpJson.lastBody.getJSONObject("variables");
        check("amount and period", sent.getDouble("amountPaid") == 12.99 && sent.getString("billingPeriod").equals("MONTHLY"));
        check("one purchase", HttpJson.count("paySubscription") == 1);
        check("address first", HttpJson.calls.indexOf("updateSparkAddress") < HttpJson.calls.indexOf("paySubscription"));
        check("already running", refused(() -> repo.renewMembership(12.99, "MONTHLY")).startsWith("Nothing was charged. Status: Active"));
        check("still one purchase", HttpJson.count("paySubscription") == 1);

        HttpJson.reset(); HttpJson.price = 13.99;
        check("price moved", refused(() -> repo.renewMembership(12.99, "MONTHLY")).contains("price has changed"));
        check("nothing bought", HttpJson.count("paySubscription") == 0);
        for (String busy : new String[] { "PENDING_PAYMENT", "PENDING_ACTIVATION", "INTENT_PROCESSING", "ACTIVE", "TRIAL", "GRACE_PERIOD" }) {
            HttpJson.reset(); HttpJson.status = busy;
            refused(() -> repo.renewMembership(12.99, "MONTHLY"));
            check(busy + " not bought", HttpJson.count("paySubscription") == 0);
        }
        HttpJson.reset(); HttpJson.decision = "REJECT";
        check("declined", refused(() -> repo.renewMembership(12.99, "MONTHLY")).equals("Tesla declined the payment (Reject)."));
        HttpJson.reset(); HttpJson.dead.add("paySubscription");
        check("lost answer", refused(() -> repo.renewMembership(12.99, "MONTHLY")).contains("may still have gone through"));
        check("not resent", HttpJson.count("paySubscription") == 1);
        HttpJson.reset(); HttpJson.dead.add("updateSparkAddress");
        check("no connection", refused(() -> repo.renewMembership(12.99, "MONTHLY")).startsWith("Nothing was charged."));
        HttpJson.reset(); HttpJson.address = "null";
        check("no address", refused(() -> repo.renewMembership(12.99, "MONTHLY")).contains("no billing address"));
        HttpJson.reset(); HttpJson.expireToken = true;
        repo.renewMembership(12.99, "MONTHLY");
        check("sign-in renewed", HttpJson.count("401") == 1 && HttpJson.count("paySubscription") == 1);

        // Two at once: the second is turned away, not queued.
        HttpJson.reset();
        CountDownLatch buying = new CountDownLatch(1), release = new CountDownLatch(1);
        HttpJson.during = () -> { buying.countDown(); try { release.await(); } catch (InterruptedException ignored) { } };
        ExecutorService other = Executors.newSingleThreadExecutor();
        Future<?> first = other.submit(() -> { repo.renewMembership(12.99, "MONTHLY"); return null; });
        buying.await();
        check("second turned away", refused(() -> repo.renewMembership(12.99, "MONTHLY")).contains("still with Tesla"));
        release.countDown(); first.get(); other.shutdown();
        check("bought once", HttpJson.count("paySubscription") == 1);

        // Cancelling and taking it back.
        HttpJson.reset(); HttpJson.status = "ACTIVE"; HttpJson.autoRenew = true;
        repo.setAutoRenew(false);
        JSONObject change = HttpJson.lastBody.getJSONObject("variables").getJSONObject("args");
        check("cancel", !change.getBoolean("autoRenew") && change.getString("orderRefId").equals("O1"));
        HttpJson.updated = false;
        refused(() -> repo.setAutoRenew(false));
        HttpJson.reset(); HttpJson.status = "ACTIVE";
        check("resume offered", Billing.RESUME.equals(repo.billing().getJSONObject("membership").optString("action")));
        refused(() -> repo.setAutoRenew(false));
        check("nothing to cancel", HttpJson.count("UpdateSubscription") == 0);
        HttpJson.status = "CANCELLED";
        check("cancelled, paid up", Billing.RESUME.equals(repo.billing().getJSONObject("membership").optString("action")));

        // The balance.
        HttpJson.reset();
        JSONObject balance = repo.billing().getJSONArray("balances").getJSONObject(0);
        JSONObject card = repo.cardForBalance(balance);
        check("signed path", HttpJson.lastUrl.startsWith("https://static-assets-pay.tesla.com/api/wallets/S%2F1?client=NATIVE"));
        check("card named", card.getString("label").equals("Visa ending in 4242"));
        repo.payBalance(balance, card);
        check("completed", HttpJson.lastBody.getJSONObject("variables").getString("transactionNumber").equals("T1"));
        check("one payment", HttpJson.count("payments") == 1);
        HttpJson.owed = 40;
        check("balance moved", refused(() -> repo.payBalance(balance, card)).contains("balance has changed"));
        HttpJson.owed = 0;
        check("balance gone", refused(() -> repo.payBalance(balance, card)).contains("no longer owed"));
        check("still one payment", HttpJson.count("payments") == 1);
        HttpJson.reset(); HttpJson.payment = "{\"transactionNumber\":\"T\",\"decision\":\"REJECT\"}";
        check("declined balance", refused(() -> repo.payBalance(balance, card)).contains("declined"));
        check("not completed", HttpJson.count("chargingBalanceCompletePayment") == 0);
        HttpJson.payment = "{\"transactionNumber\":\"T\",\"decision\":\"REDIRECTSHOPPER\"}";
        check("bank page", refused(() -> repo.payBalance(balance, card)).contains("bank"));
        HttpJson.reset(); HttpJson.dead.add("chargingBalanceCompletePayment");
        check("charged, unmarked", refused(() -> repo.payBalance(balance, card)).contains("Don't pay it again"));

        // Cards.
        HttpJson.reset();
        JSONObject held = repo.cards(true).getJSONObject(0);
        check("membership wallet", HttpJson.lastUrl.contains("paymentChannel=SUPERCHARGE_SUBSCRIPTION"));
        repo.makeCardDefault(true, held);
        check("default", HttpJson.lastUrl.endsWith("/wallets/S%2F1/instruments/I1") && HttpJson.lastBody.getBoolean("default"));
        repo.removeCard(true, held);
        check("each filing removed", HttpJson.count("DELETE") == 2);
        HttpJson.wallet = "{\"wallet\":{\"items\":[]}}";
        check("empty wallet", repo.cards(true).length() == 0);
        HttpJson.wallet = "{\"error\":\"x\"}";
        refused(() -> repo.cards(true));
        HttpJson.payment = "{\"decision\":\"SAVED\"}";
        repo.addCard(true, "4242424242424242", "1298", "123", "A Driver");
        JSONObject filed = HttpJson.lastBody.getJSONArray("paymentDetails").getJSONObject(0);
        check("nothing charged", filed.getDouble("amount") == 0 && filed.getBoolean("saveToProfile"));
        check("number and code sealed", !HttpJson.lastBody.toString().contains("4242424242424242") && !HttpJson.lastBody.toString().contains("\"123\""));
        HttpJson.payment = "{\"decision\":\"REJECT\"}";
        refused(() -> repo.addCard(true, "4242424242424242", "1298", "123", "A Driver"));
        HttpJson.calls.clear();
        for (String[] typed : new String[][] {
            { "4242424242424241", "1298", "123", "A Driver" }, { "4242424242424242", "1398", "123", "A Driver" },
            { "4242424242424242", "0120", "123", "A Driver" }, { "4242424242424242", "1298", "12", "A Driver" },
            { "378282246310005", "1298", "123", "A Driver" }, { "4242424242424242", "1298", "123", " " },
            { "3530111333300000", "1298", "123", "A Driver" } }) {
            refused(() -> repo.addCard(true, typed[0], typed[1], typed[2], typed[3]));
        }
        check("bad cards never sent", HttpJson.calls.isEmpty());
        for (String good : new String[] { "5555555555554444", "2223003122003222", "6011111111111117" }) check(good, Billing.cardProblem(good, "1298", "123", "A B") == null);
        check("amex", Billing.cardProblem("378282246310005", "1298", "1234", "A B") == null);

        seal();
        System.out.println(checks + " checks passed");
    }

    /** What is sealed opens with the private key, and only as it was sealed. */
    private static void seal() throws Exception {
        KeyPairGenerator maker = KeyPairGenerator.getInstance("RSA"); maker.initialize(2048);
        KeyPair pair = maker.generateKeyPair();
        RSAPublicKey pub = (RSAPublicKey) pair.getPublic();
        String key = pub.getPublicExponent().toString(16) + "|" + pub.getModulus().toString(16);
        String[] parts = CardCrypto.seal("number", "4242424242424242", key).split("\\.");
        check("five parts", parts.length == 5);
        Base64.Decoder decode = Base64.getUrlDecoder();
        Cipher rsa = Cipher.getInstance("RSA/ECB/OAEPPadding");
        rsa.init(Cipher.DECRYPT_MODE, pair.getPrivate(), new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256, PSource.PSpecified.DEFAULT));
        Cipher aes = Cipher.getInstance("AES/GCM/NoPadding");
        aes.init(Cipher.DECRYPT_MODE, new SecretKeySpec(rsa.doFinal(decode.decode(parts[1])), "AES"), new GCMParameterSpec(128, decode.decode(parts[2])));
        aes.updateAAD(parts[0].getBytes("US-ASCII"));
        byte[] text = decode.decode(parts[3]), tag = decode.decode(parts[4]), whole = Arrays.copyOf(text, text.length + tag.length);
        System.arraycopy(tag, 0, whole, text.length, tag.length);
        JSONObject opened = new JSONObject(new String(aes.doFinal(whole), "UTF-8"));
        check("number", opened.getString("number").equals("4242424242424242") && opened.has("generationtime"));
        check("live key", new BigInteger(CardCrypto.LIVE_KEY.split("\\|")[1], 16).bitLength() == 2048);
    }
}
