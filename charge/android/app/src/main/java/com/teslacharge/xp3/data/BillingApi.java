package com.teslacharge.xp3.data;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.net.URLEncoder;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

/**
 * The membership, the balance owed and the wallet: the requests the Tesla app
 * makes for them. Membership questions go to the same GraphQL host as the
 * rest of the account, through {@link TeslaApi}; cards live in Tesla's
 * payment service, which wants the sign-in and, in the path, a token Tesla
 * signs naming the account and the kind of purchase.
 *
 * Nothing here repeats a request that could have moved money. A refused
 * sign-in is the one thing retried, because Tesla acted on nothing.
 */
final class BillingApi {
    private static final String WALLET = "https://static-assets-pay.tesla.com/api/";
    private static final String MEMBERSHIP = "SUPERCHARGE_SUBSCRIPTION";
    private static final String CHARGING = "SUPERCHARGE";
    private static final String PAYMENT_PACKAGE = "@tesla/payment-react-native";
    private static final String PAYMENT_PACKAGE_VERSION = "32.0.0";

    private static final String STATUS = "query GetNTChargingSubscriptionStatus { charging { subscriptionStatus } }";
    private static final String LATEST =
        "query GetLatestChargingSubscription { charging { latestNonTeslaSubscription { autoRenew"
        + " billingOptions { billingPeriod countryCode currencyCode price tax total }"
        + " endDate nextBillingDate optionCode orderRef startDate status billingPeriod } } }";
    private static final String ELIGIBILITY =
        "query getSubscriptionEligibility($isTaxNeeded: Boolean) { charging { subscriptionStatus"
        + " subscriptionEligibility(isTaxNeeded: $isTaxNeeded) { country"
        + " subscriptions { optionCode startDate billingOptions { countryCode currencyCode price tax total billingPeriod } }"
        + " ineligible { optionCode reason message } paymentType } } }";
    private static final String PURCHASE =
        "mutation paySubscription($amountPaid: Float!, $billingPeriod: SubscriptionBillingPeriodTypeEnum!) { charging {"
        + " purchaseChargingSubscription(amountPaid: $amountPaid, billingPeriod: $billingPeriod) {"
        + " paymentDecision purchasedOptionCode subscriptionId subscriptionStatus nextBillingDate } } }";
    private static final String UPDATE =
        "mutation UpdateSubscription($args: UpdateSubscriptionReqType!) { charging { updateSubscription(args: $args) } }";
    private static final String BALANCES =
        "query getPendingBalancesWithOrders { me { charging { balancesWithOrders { ntslaInvolved"
        + " list { amount countryCode currencyCode sessionFeeIds orderReferenceNumber uniqueOrderId signedToken } } } } }";
    private static final String COMPLETE_BALANCE =
        "mutation chargingBalanceCompletePayment($transactionNumber: String!, $orderReferenceNumber: String!, $uniqueOrderId: String!) {"
        + " me { charging { completeBalancePayment(transactionNumber: $transactionNumber,"
        + " orderReferenceNumber: $orderReferenceNumber, uniqueOrderId: $uniqueOrderId) { paymentDecision } } } }";
    private static final String SIGNED_TOKEN =
        "query getSignedToken($countryCode: String!, $currencyCode: String, $paymentAmount: Float!,"
        + " $paymentSource: PaymentGatewayPaymentSourceEnum!, $hideMSPOption: Boolean, $sourceFlow: PaymentSourceFlowEnum) {"
        + " me { payment { getSignedToken(countryCode: $countryCode, currencyCode: $currencyCode, paymentAmount: $paymentAmount,"
        + " paymentSource: $paymentSource, hideMSPOption: $hideMSPOption, sourceFlow: $sourceFlow) } } }";
    private static final String ADDRESS_FIELDS =
        " fragment SparkBillingAddressFragment on SparkBillingAddressType { accountId accountType address1 address2 address3"
        + " addressId addressType city companyName nationalRegistrationNumber companyNumber documentType countryCode county"
        + " emailAddress firstName isSavedBilling isValidAddress lastName middleName phoneNumber stateProvince taxNumber"
        + " taxOfficeName taxResponsibility taxName taxPostalCode eInvoiceRequested eInvoiceType zipCode zipExtension"
        + " personType officeType passportNumber foreignId branchId branchName locale }";
    private static final String ADDRESS =
        "query GetBillingAddressFromSpark($product: SparkBillingAddressProductType) { me { billingAddress {"
        + " spark(product: $product) { ...SparkBillingAddressFragment } } } }" + ADDRESS_FIELDS;
    private static final String SAVE_ADDRESS =
        "mutation updateSparkAddress($address: SparkBillingAddressInputType!, $product: SparkBillingAddressProductType!) {"
        + " me { billingAddress { updateAddressOnSpark(address: $address, product: $product) {"
        + " ...SparkBillingAddressFragment } } } }" + ADDRESS_FIELDS;

    private final TeslaApi api;
    private final TokenStore tokens;
    private final Settings settings;
    private final String device = UUID.randomUUID().toString();

    BillingApi(TeslaApi api, TokenStore tokens, Settings settings) {
        this.api = api;
        this.tokens = tokens;
        this.settings = settings;
    }

    // ---- Membership ----

    JSONObject membership() throws ApiException {
        try {
            JSONObject eligible = api.ownership(
                ELIGIBILITY, new JSONObject().put("isTaxNeeded", true), "getSubscriptionEligibility", "charging_subscription_screen"
            );
            JSONObject latest = api.ownership(
                LATEST, new JSONObject(), "GetLatestChargingSubscription", "charging_subscription_screen"
            );
            JSONObject charging = Jsons.object(eligible, "charging");
            String status = null;
            if (Jsons.string(charging, "subscriptionStatus") == null) {
                JSONObject asked = api.ownership(
                    STATUS, new JSONObject(), "GetNTChargingSubscriptionStatus", "charging_subscription_screen"
                );
                status = Jsons.string(Jsons.object(asked, "charging"), "subscriptionStatus");
            }
            return Billing.membership(
                charging, Jsons.object(latest, "charging", "latestNonTeslaSubscription"), status, settings.currency,
                System.currentTimeMillis()
            );
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    /** Buys one period with the card Tesla has on file for the membership. */
    JSONObject purchase(double amount, String period) throws ApiException {
        try {
            JSONObject data = api.ownership(
                PURCHASE, new JSONObject().put("amountPaid", amount).put("billingPeriod", period),
                "paySubscription", "charging_subscription_checkout_screen"
            );
            return Jsons.object(data, "charging", "purchaseChargingSubscription");
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    boolean setAutoRenew(String orderRef, String period, boolean on) throws ApiException {
        try {
            JSONObject args = new JSONObject().put("autoRenew", on).put("orderRefId", orderRef).put("billingPeriod", period);
            JSONObject data = api.ownership(
                UPDATE, new JSONObject().put("args", args), "UpdateSubscription", "charging_subscription_screen"
            );
            JSONObject charging = Jsons.object(data, "charging");
            return charging != null && Boolean.TRUE.equals(charging.opt("updateSubscription"));
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    /** The billing address on the account, or null. */
    JSONObject billingAddress() throws ApiException {
        try {
            JSONObject data = api.ownership(
                ADDRESS, new JSONObject().put("product", "CHARGING_SUBSCRIPTION"), "GetBillingAddressFromSpark",
                "charging_subscription_checkout_screen"
            );
            JSONObject address = Jsons.object(data, "me", "billingAddress", "spark");
            return Jsons.string(address, "address1") == null ? null : address;
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    /** The address sent back as it came, which is what the Tesla app does before a purchase. */
    void confirmAddress(JSONObject address) throws ApiException {
        try {
            JSONObject input = new JSONObject();
            Iterator<String> keys = address.keys();
            while (keys.hasNext()) {
                String key = keys.next();
                if (!address.isNull(key)) input.put(key, address.get(key));
            }
            input.remove("isSavedBilling");
            input.remove("isValidAddress");
            input.put("locale", settings.locale);
            api.ownership(
                SAVE_ADDRESS, new JSONObject().put("address", input).put("product", "CHARGING_SUBSCRIPTION"),
                "updateSparkAddress", "charging_subscription_checkout_screen"
            );
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    // ---- Balance ----

    JSONArray balances() throws ApiException {
        try {
            JSONObject data = api.ownership(
                BALANCES, new JSONObject(), "getPendingBalancesWithOrders", "charging_balance_screen"
            );
            return Billing.owed(Jsons.array(data, "me", "charging", "balancesWithOrders", "list"));
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    JSONArray cardsForBalance(JSONObject balance) throws ApiException {
        return wallet(
            Jsons.string(balance, "signedToken"), CHARGING, balance.optDouble("amount"), balance.optString("currency"),
            balance.optString("country", settings.country)
        );
    }

    /** Charges the card. What comes back says whether it was taken. */
    JSONObject payBalance(JSONObject balance, String instrument, JSONObject address) throws ApiException {
        try {
            JSONObject payment = paymentDetails(false).put("instrumentId", instrument).put("makeDefault", false)
                .put("metaData", new JSONObject().put("addressEnforced", false)).put("type", "PROFILE");
            return pay(
                "PROFILE", payment, Jsons.string(balance, "signedToken"), balance.optDouble("amount"),
                balance.optString("currency"), address
            );
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    /** Tells the charging side which transaction settled the order. */
    String completeBalance(JSONObject balance, String transaction) throws ApiException {
        try {
            JSONObject data = api.ownership(
                COMPLETE_BALANCE,
                new JSONObject().put("transactionNumber", transaction)
                    .put("orderReferenceNumber", balance.optString("orderReference"))
                    .put("uniqueOrderId", balance.optString("orderId")),
                "chargingBalanceCompletePayment", "charging_balance_screen"
            );
            return Jsons.string(Jsons.object(data, "me", "charging", "completeBalancePayment"), "paymentDecision");
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    // ---- Cards ----

    JSONObject instrument(boolean membership) throws ApiException {
        try {
            JSONObject variables = new JSONObject().put("paymentSource", source(membership))
                .put("countryCode", settings.country).put("currencyCode", settings.currency)
                .put("sourceFlow", flow(membership));
            JSONObject data = api.ownership(
                GraphqlQueries.GET_PAYMENT_INSTRUMENT, variables, "GetInstrumentBySource", "charging_subscription_screen"
            );
            return Jsons.object(data, "me", "payment", "getInstrumentBySource");
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    JSONArray cards(boolean membership) throws ApiException {
        return wallet(signedToken(membership), source(membership), 0, settings.currency, settings.country);
    }

    void makeDefault(boolean membership, String id) throws ApiException {
        try {
            JSONObject body = new JSONObject().put("clientDeviceProperties", client()).put("default", true);
            String url = WALLET + "wallets/" + encode(signedToken(membership)) + "/instruments/" + encode(id);
            rest("PATCH", url, body);
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    void remove(boolean membership, JSONObject card) throws ApiException {
        try {
            String base = WALLET + "wallets/" + encode(signedToken(membership)) + "/instruments/";
            JSONArray channels = Jsons.array(card, "channels");
            if (channels.length() == 0) throw new ApiException("Tesla doesn't say how this card is filed.", 502);
            for (int i = 0; i < channels.length(); i++) {
                JSONObject channel = channels.getJSONObject(i);
                StringBuilder query = new StringBuilder();
                add(query, "paymentChannel", channel.optString("paymentChannel"));
                add(query, "paymentInstrumentType", card.optString("type"));
                add(query, "paymentProcessor", card.optString("processor"));
                JSONObject client = client();
                flatten(query, client.optJSONObject("mobileAppProperties"));
                client.remove("mobileAppProperties");
                flatten(query, client);
                rest("DELETE", base + encode(channel.getString("instrumentId")) + "?" + query, null);
            }
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    /** Files a card with Tesla, sealed field by field; nothing is charged. */
    JSONObject addCard(boolean membership, String number, int[] expiry, String code, String name, JSONObject address)
        throws ApiException {
        try {
            String brand = Billing.brand(number);
            String month = String.format(Locale.US, "%02d", expiry[0]);
            String year = String.valueOf(expiry[1]);
            JSONObject payment = paymentDetails(true)
                .put("cardBrand", brand).put("cardType", brand)
                .put("encryptedCardNumber", CardCrypto.seal("number", number, CardCrypto.LIVE_KEY))
                .put("encryptedExpiryMonth", CardCrypto.seal("expiryMonth", month, CardCrypto.LIVE_KEY))
                .put("encryptedExpiryYear", CardCrypto.seal("expiryYear", year, CardCrypto.LIVE_KEY))
                .put("encryptedSecurityCode", CardCrypto.seal("cvc", code, CardCrypto.LIVE_KEY))
                .put("expirationMonth", month).put("expirationYear", year)
                .put("lastFourDigits", number.substring(number.length() - 4))
                .put("nameOnTheInstrument", name.trim())
                .put("paymentProcessor", "ADYEN").put("type", "CREDITCARD");
            Jsons.put(payment, "emailAddress", Jsons.string(address, "emailAddress"));
            return pay("CREDITCARD", payment, signedToken(membership), 0, settings.currency, address);
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    private JSONArray wallet(String signed, String source, double amount, String currency, String country) throws ApiException {
        StringBuilder query = new StringBuilder();
        add(query, "client", "NATIVE");
        add(query, "countryCode", country);
        add(query, "currencyCode", currency);
        add(query, "exactMatch", "true");
        add(query, "exactOnly", "true");
        add(query, "mobileAppVersion", settings.appVersion);
        add(query, "paymentAmount", plain(amount));
        add(query, "paymentChannel", source);
        return Billing.cards(rest("GET", WALLET + "wallets/" + encode(signed) + "?" + query, null).text);
    }

    private String signedToken(boolean membership) throws ApiException {
        try {
            JSONObject variables = new JSONObject().put("countryCode", settings.country)
                .put("currencyCode", settings.currency).put("paymentAmount", 0)
                .put("paymentSource", source(membership)).put("sourceFlow", flow(membership));
            JSONObject data = api.ownership(SIGNED_TOKEN, variables, "getSignedToken", "charging_manage_payment_screen");
            String signed = Jsons.string(Jsons.object(data, "me", "payment"), "getSignedToken");
            if (signed == null) throw new ApiException("Tesla didn't open the wallet.", 502);
            return signed;
        } catch (JSONException e) {
            throw unreadable(e);
        }
    }

    private static String source(boolean membership) {
        return membership ? MEMBERSHIP : CHARGING;
    }

    private String flow(boolean membership) {
        return membership || "NTSLA".equals(settings.vehicle) ? "NON_TESLA_CHARGING" : "TESLA_CHARGING";
    }

    // ---- The payment service ----

    private static JSONObject paymentDetails(boolean save) throws JSONException {
        return new JSONObject().put("saveToProfile", save).put("returnUrl", "tesla://ChargingManagePaymentScreen");
    }

    private JSONObject pay(String type, JSONObject payment, String signed, double amount, String currency, JSONObject address)
        throws ApiException, JSONException {
        payment.put("amount", amount).put("currency", currency).put("paymentType", type);
        JSONObject client = client();
        JSONObject app = client.getJSONObject("mobileAppProperties");
        JSONObject body = new JSONObject().put("signedData", signed).put("paymentType", type)
            .put("paymentDetails", new JSONArray().put(payment))
            .put("clientDeviceProperties", client)
            .put("browserInfo", new JSONObject().put("userAgent", settings.userAgent))
            .put("metadata", new JSONObject().put("bundleId", app.optString("bundleId"))
                .put("inputSource", client.optString("platformType")).put("methodLogic", "FRONTEND")
                .put("paymentVersion", PAYMENT_PACKAGE_VERSION)
                .put("mobileAppVersion", settings.appVersion))
            .put("user", new JSONObject().put("authenticated", true));
        if (address != null) {
            JSONObject billing = new JSONObject();
            Jsons.put(billing, "addressLine1", Jsons.string(address, "address1"));
            Jsons.put(billing, "addressLine2", Jsons.string(address, "address2"));
            Jsons.put(billing, "city", Jsons.string(address, "city"));
            Jsons.put(billing, "stateProvince", Jsons.string(address, "stateProvince"));
            Jsons.put(billing, "zipCode", Jsons.string(address, "zipCode"));
            Jsons.put(billing, "postalCode", Jsons.string(address, "zipCode"));
            Jsons.put(billing, "countryCode", Jsons.string(address, "countryCode"));
            JSONObject contact = new JSONObject();
            Jsons.put(contact, "firstName", Jsons.string(address, "firstName"));
            Jsons.put(contact, "lastName", Jsons.string(address, "lastName"));
            Jsons.put(contact, "email", Jsons.string(address, "emailAddress"));
            Jsons.put(contact, "phone", Jsons.string(address, "phoneNumber"));
            body.put("billingAddress", billing).put("billingContact", contact);
        }
        return rest("POST", WALLET + "payments/v4", body).object();
    }

    private JSONObject client() throws JSONException {
        boolean ios = settings.userAgent.contains("/ios/");
        return new JSONObject().put("client", "NATIVE").put("libraryType", "PAYMENT-REACT-NATIVE")
            .put("paymentPackageName", PAYMENT_PACKAGE)
            .put("paymentPackageVersion", PAYMENT_PACKAGE_VERSION)
            .put("platformType", ios ? "ios" : "android")
            .put("mobileAppProperties", new JSONObject()
                .put("bundleId", ios ? "com.teslamotors.TeslaApp" : "com.teslamotors.tesla")
                .put("deviceId", device).put("deviceType", ios ? "ios" : "android")
                .put("version", settings.appVersion));
    }

    private HttpJson.Response rest(String method, String url, JSONObject body) throws ApiException {
        String token = tokens.getAccessToken();
        HttpJson.Response response = send(method, url, body, token);
        if (response.status == 401) response = send(method, url, body, tokens.refreshRejected(token));
        if (response.status >= 200 && response.status < 300) return response;
        String said = null;
        try {
            JSONObject answer = new JSONObject(response.text);
            said = Jsons.string(answer, "errorMessage");
            if (said == null) said = Jsons.string(answer, "message");
        } catch (JSONException ignored) {
            // A page rather than an answer: the status is all there is to say.
        }
        // Only a sentence is worth showing; a code or a page of text is not.
        if (said == null || said.length() > 160 || said.indexOf(' ') < 0) {
            said = "Tesla's payment service refused the request (" + response.status + ").";
        }
        throw new ApiException(said, response.status);
    }

    private HttpJson.Response send(String method, String url, JSONObject body, String token) throws ApiException {
        Map<String, String> headers = new LinkedHashMap<>();
        headers.put("content-type", "application/json;charset=UTF-8");
        headers.put("accept", "application/json");
        headers.put("authorization", "Bearer " + token);
        headers.put("user-authorization", "Bearer " + token);
        headers.put("x-tesla-user-agent", settings.userAgent);
        if ("POST".equals(method)) return HttpJson.post(url, headers, body);
        if ("PATCH".equals(method)) return HttpJson.patch(url, headers, body);
        if ("DELETE".equals(method)) return HttpJson.delete(url, headers);
        return HttpJson.get(url, headers);
    }

    private static void flatten(StringBuilder query, JSONObject values) {
        Iterator<String> keys = values.keys();
        while (keys.hasNext()) {
            String key = keys.next();
            add(query, key, values.optString(key));
        }
    }

    private static void add(StringBuilder query, String name, String value) {
        if (query.length() > 0) query.append('&');
        query.append(name).append('=').append(encode(value));
    }

    /** 0 as "0", not "0.0". */
    private static String plain(double amount) {
        return amount == Math.rint(amount) ? String.valueOf((long) amount) : String.valueOf(amount);
    }

    private static String encode(String value) {
        try {
            return URLEncoder.encode(value == null ? "" : value, "UTF-8").replace("+", "%20");
        } catch (java.io.UnsupportedEncodingException impossible) {
            throw new IllegalStateException(impossible);
        }
    }

    private static ApiException unreadable(JSONException e) {
        return new ApiException("The service returned an unreadable response.", 502, e);
    }
}
