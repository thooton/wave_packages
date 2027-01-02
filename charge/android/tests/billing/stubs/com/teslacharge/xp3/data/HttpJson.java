package com.teslacharge.xp3.data;

import org.json.*;
import java.util.*;

/** Tesla's account and payment service, as far as the billing screens ask of them. */
final class HttpJson {
    static final class Response {
        final int status; final String text;
        Response(int status, String text) { this.status = status; this.text = text; }
        JSONObject object() throws ApiException { try { return new JSONObject(text); } catch (JSONException e) { throw new ApiException("bad", 502, e); } }
        JSONArray array() throws ApiException { try { return new JSONArray(text); } catch (JSONException e) { throw new ApiException("bad", 502, e); } }
    }

    static String status, decision, payment, complete, address, wallet;
    static boolean autoRenew, updated, expireToken;
    static double price, owed;
    static Set<String> dead;
    static Runnable during;
    static List<String> calls;
    static JSONObject lastBody;
    static String lastUrl;
    static int tokens;

    static void reset() {
        status = "EXPIRED"; decision = "ACTIVE"; complete = "ACCEPT"; autoRenew = false; updated = true; expireToken = false;
        price = 12.99; owed = 31.4; dead = new HashSet<>(); during = () -> {}; calls = Collections.synchronizedList(new ArrayList<>());
        payment = "{\"transactionNumber\":\"T1\",\"decision\":\"ACCEPT\"}";
        address = "{\"accountId\":\"A\",\"accountType\":\"PERSON\",\"address1\":\"1 Main St\",\"address2\":null,\"city\":\"Austin\",\"countryCode\":\"US\",\"zipCode\":\"78701\",\"isValidAddress\":true,\"firstName\":\"A\",\"lastName\":\"B\"}";
        wallet = "[{\"paymentInstrumentId\":\"I1\",\"paymentInstrumentType\":\"CREDITCARD\",\"accountType\":\"VISA\",\"lastFourDigits\":\"4242\",\"default\":true,"
            + "\"paymentProcessor\":\"ADYEN\",\"channelBreakdown\":[{\"instrumentId\":\"C1\",\"paymentChannel\":\"SUPERCHARGE\"},{\"instrumentId\":\"C2\",\"paymentChannel\":\"SUPERCHARGE_SUBSCRIPTION\"}]}]";
    }

    static int count(String name) { int n = 0; for (String call : calls) if (call.equals(name)) n++; return n; }

    private static Response answer(String json) { return new Response(200, "{\"data\":" + json + "}"); }

    static Response post(String url, Map<String, String> headers, JSONObject body) throws ApiException {
        if (url.contains("auth.tesla.com")) return new Response(200, "{\"access_token\":\"at" + ++tokens + "\",\"refresh_token\":\"rt" + tokens + "\",\"expires_in\":28800}");
        String operation = url.contains("/payments/v4") ? "payments" : body.optString("operationName");
        if (expireToken) { expireToken = false; calls.add("401"); return new Response(401, "{}"); }
        calls.add(operation);
        if (dead.contains(operation)) throw new ApiException("The connection timed out.", 0);
        lastUrl = url;
        switch (operation) {
            case "getSubscriptionEligibility":
                return answer("{\"charging\":{\"subscriptionStatus\":\"" + status + "\",\"subscriptionEligibility\":{\"country\":\"US\",\"subscriptions\":[{\"optionCode\":\"X\",\"billingOptions\":["
                    + "{\"currencyCode\":\"USD\",\"price\":99,\"tax\":0,\"total\":99,\"billingPeriod\":\"YEARLY\"},{\"currencyCode\":\"USD\",\"price\":12,\"tax\":0.99,\"total\":" + price + ",\"billingPeriod\":\"MONTHLY\"}]}]}}}");
            case "GetLatestChargingSubscription":
                return answer("{\"charging\":{\"latestNonTeslaSubscription\":{\"autoRenew\":" + autoRenew + ",\"billingPeriod\":\"MONTHLY\",\"orderRef\":\"O1\",\"endDate\":\"2099-01-01T00:00:00Z\",\"status\":\"" + status + "\"}}}");
            case "GetBillingAddressFromSpark": return answer("{\"me\":{\"billingAddress\":{\"spark\":" + address + "}}}");
            case "updateSparkAddress": lastBody = body; return answer("{}");
            case "paySubscription": lastBody = body; during.run(); status = decision.equals("REJECT") ? status : "ACTIVE"; autoRenew = true;
                return answer("{\"charging\":{\"purchaseChargingSubscription\":{\"paymentDecision\":\"" + decision + "\"}}}");
            case "UpdateSubscription": lastBody = body; return answer("{\"charging\":{\"updateSubscription\":" + updated + "}}");
            case "getPendingBalancesWithOrders":
                return answer("{\"me\":{\"charging\":{\"balancesWithOrders\":{\"list\":[{\"amount\":" + owed + ",\"currencyCode\":\"USD\",\"countryCode\":\"US\",\"orderReferenceNumber\":\"R\",\"uniqueOrderId\":\"U\",\"signedToken\":\"S/1\"}]}}}}");
            case "payments": lastBody = body; return new Response(200, payment);
            case "chargingBalanceCompletePayment": lastBody = body; return answer("{\"me\":{\"charging\":{\"completeBalancePayment\":{\"paymentDecision\":\"" + complete + "\"}}}}");
            case "getSignedToken": return answer("{\"me\":{\"payment\":{\"getSignedToken\":\"S/1\"}}}");
            default: throw new ApiException("unexpected " + operation, 500);
        }
    }

    static Response get(String url, Map<String, String> headers) { calls.add("GET"); lastUrl = url; return new Response(200, wallet); }
    static Response patch(String url, Map<String, String> headers, JSONObject body) { calls.add("PATCH"); lastUrl = url; lastBody = body; return new Response(200, ""); }
    static Response delete(String url, Map<String, String> headers) { calls.add("DELETE"); lastUrl = url; return new Response(204, ""); }
}
