package com.teslacharge.xp3.data;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.Calendar;
import java.util.Iterator;
import java.util.Locale;

/**
 * What Tesla's membership, wallet and payment answers mean, and what the
 * screens may offer because of them. No requests are made here: {@link
 * BillingApi} asks and this reads, so the rules deciding whether money may
 * move can be checked on a desktop JVM (tests/billing).
 */
public final class Billing {
    /** A membership that isn't running: the only thing to do is buy it. */
    public static final String RENEW = "renew";
    /** Running and set to renew. */
    public static final String CANCEL = "cancel";
    /** Running, but ends at the end of the period. */
    public static final String RESUME = "resume";
    public static final String NONE = "";

    private Billing() {}

    /**
     * The membership as one object: status, active, autoRenew, startDate,
     * endDate, nextBillingDate, orderRef, period, price, currency, action,
     * and blocked (Tesla's reason it can't be bought now).
     */
    public static JSONObject membership(JSONObject charging, JSONObject latest, String statusNow, String preferredCurrency, long now)
        throws JSONException {
        JSONObject eligibility = Jsons.object(charging, "subscriptionEligibility");
        String status = first(
            Jsons.string(charging, "subscriptionStatus"),
            statusNow,
            Jsons.string(latest, "status")
        );
        String end = Jsons.string(latest, "endDate");
        String next = Jsons.string(latest, "nextBillingDate");
        boolean autoRenew = latest != null && latest.optBoolean("autoRenew", false);
        String orderRef = Jsons.string(latest, "orderRef");
        String period = first(Jsons.string(latest, "billingPeriod"), "MONTHLY");

        boolean running = running(status, end, now);
        JSONObject offer = offer(eligibility, period, preferredCurrency);
        // The plan last held may no longer be sold; monthly always has been.
        if (offer == null) offer = offer(eligibility, "MONTHLY", preferredCurrency);
        JSONObject billed = running ? billedNow(latest, period) : null;
        JSONObject price = running && billed != null ? billed : offer;

        JSONObject result = new JSONObject();
        Jsons.put(result, "status", status);
        result.put("active", running);
        result.put("autoRenew", autoRenew);
        Jsons.put(result, "startDate", Jsons.string(latest, "startDate"));
        Jsons.put(result, "endDate", end);
        Jsons.put(result, "nextBillingDate", next);
        Jsons.put(result, "orderRef", orderRef);
        result.put("period", price == null ? period : price.optString("billingPeriod", period));
        Jsons.put(result, "price", price == null ? null : Jsons.number(price, "total"));
        Jsons.put(result, "currency", price == null ? null : Jsons.string(price, "currencyCode"));

        String action = NONE;
        String blocked = null;
        if (processing(status)) {
            // A purchase Tesla is still settling must not be bought again.
            action = NONE;
        } else if (running) {
            if (orderRef != null) action = autoRenew ? CANCEL : RESUME;
        } else if (offer != null && Jsons.number(offer, "total") != null) {
            action = RENEW;
        } else {
            blocked = ineligible(eligibility);
        }
        result.put("action", action);
        Jsons.put(result, "blocked", blocked);
        return result;
    }

    /** A cancelled membership still gives member prices until its end date. */
    static boolean running(String status, String endDate, long now) {
        if (status == null) return false;
        if ("ACTIVE".equals(status) || "TRIAL".equals(status) || "GRACE_PERIOD".equals(status)) return true;
        return "CANCELLED".equals(status) && time(endDate) > now;
    }

    private static boolean processing(String status) {
        return "PENDING_ACTIVATION".equals(status) || "PENDING_PAYMENT".equals(status)
            || "INTENT_PROCESSING".equals(status);
    }

    private static JSONObject offer(JSONObject eligibility, String period, String currency) {
        JSONArray plans = Jsons.array(eligibility, "subscriptions");
        for (int i = 0; i < plans.length(); i++) {
            JSONArray options = Jsons.array(plans.optJSONObject(i), "billingOptions");
            for (int j = 0; j < options.length(); j++) {
                JSONObject option = options.optJSONObject(j);
                if (option == null || !period.equals(option.optString("billingPeriod"))) continue;
                // Never a price in a currency the account isn't set up in.
                if (currency != null && !currency.equalsIgnoreCase(option.optString("currencyCode", currency))) continue;
                return option;
            }
        }
        return null;
    }

    private static JSONObject billedNow(JSONObject latest, String period) {
        Object raw = latest == null ? null : latest.opt("billingOptions");
        if (raw instanceof JSONObject) return (JSONObject) raw;
        JSONArray options = raw instanceof JSONArray ? (JSONArray) raw : new JSONArray();
        for (int i = 0; i < options.length(); i++) {
            JSONObject option = options.optJSONObject(i);
            if (option != null && period.equals(option.optString("billingPeriod", period))) return option;
        }
        return null;
    }

    private static String ineligible(JSONObject eligibility) {
        Object raw = eligibility == null ? null : eligibility.opt("ineligible");
        JSONObject reason = raw instanceof JSONObject ? (JSONObject) raw
            : raw instanceof JSONArray ? ((JSONArray) raw).optJSONObject(0) : null;
        String message = first(Jsons.string(reason, "message"), words(Jsons.string(reason, "reason")));
        return message == null ? "Not offered on this account" : message;
    }

    /** The status as a person would say it. */
    public static String statusLabel(JSONObject membership) {
        String status = Jsons.string(membership, "status");
        if (status == null) return "Not a member";
        if (membership.optBoolean("active") && !membership.optBoolean("autoRenew") && !"GRACE_PERIOD".equals(status)) {
            return "Active, not renewing";
        }
        if ("GRACE_PERIOD".equals(status) || "PAST_DUE".equals(status)) return "Payment overdue";
        return words(status);
    }

    /** Whether Tesla took the membership payment; anything unrecognised is a no. */
    static boolean purchased(JSONObject purchase) {
        String decision = Jsons.string(purchase, "paymentDecision");
        return "ACTIVE".equals(decision) || "PENDING_ACTIVATION".equals(decision);
    }

    /** Whether the wallet took a payment. A decision with no transaction behind it is a no. */
    static boolean paid(JSONObject response) {
        if (Jsons.string(response, "transactionNumber") == null) return false;
        String decision = Jsons.string(response, "decision");
        return "ACCEPT".equals(decision) || "PENDING".equals(decision) || "AUTHORIZED".equals(decision);
    }

    static boolean saved(JSONObject response) {
        return "SAVED".equals(Jsons.string(response, "decision")) || paid(response);
    }

    /** The card's bank wants to question the cardholder on a web page, which the phone cannot show. */
    static boolean challenged(JSONObject response) {
        String decision = Jsons.string(response, "decision");
        return decision != null && decision.toUpperCase(Locale.US).endsWith("SHOPPER");
    }

    /** Every balance still owed: orderId, orderReference, signedToken, amount, currency, country. */
    static JSONArray owed(JSONArray list) throws JSONException {
        JSONArray result = new JSONArray();
        for (int i = 0; list != null && i < list.length(); i++) {
            JSONObject raw = list.optJSONObject(i);
            Double amount = Jsons.number(raw, "amount");
            if (amount == null || amount <= .005) continue;
            JSONObject balance = new JSONObject().put("amount", amount.doubleValue());
            Jsons.put(balance, "currency", first(Jsons.string(raw, "currencyCode"), "USD"));
            Jsons.put(balance, "country", Jsons.string(raw, "countryCode"));
            Jsons.put(balance, "orderId", Jsons.string(raw, "uniqueOrderId"));
            Jsons.put(balance, "orderReference", Jsons.string(raw, "orderReferenceNumber"));
            Jsons.put(balance, "signedToken", Jsons.string(raw, "signedToken"));
            JSONArray sessions = raw.optJSONArray("sessionFeeIds");
            balance.put("sessions", sessions == null ? 1 : Math.max(1, sessions.length()));
            result.put(balance);
        }
        return result;
    }

    /**
     * The wallet's cards. The list is found wherever the answer holds it,
     * and an answer holding none at all is an error, never "no cards".
     */
    static JSONArray cards(String text) throws ApiException {
        try {
            String trimmed = text == null ? "" : text.trim();
            JSONArray raw = trimmed.startsWith("[") ? new JSONArray(trimmed) : itemsIn(new JSONObject(trimmed), 3);
            if (raw == null) throw new ApiException("Tesla's card list could not be read.", 502);
            JSONArray result = new JSONArray();
            for (int i = 0; i < raw.length(); i++) {
                JSONObject item = raw.optJSONObject(i);
                if (item != null && Jsons.string(item, "paymentInstrumentId") != null) result.put(card(item));
            }
            return result;
        } catch (JSONException e) {
            throw new ApiException("Tesla's card list could not be read.", 502, e);
        }
    }

    private static JSONArray itemsIn(JSONObject object, int depth) {
        JSONArray empty = null;
        Iterator<String> keys = object.keys();
        while (keys.hasNext()) {
            Object value = object.opt(keys.next());
            if (value instanceof JSONArray) {
                JSONArray array = (JSONArray) value;
                if (array.length() == 0) empty = array;
                else if (array.opt(0) instanceof JSONObject
                    && array.optJSONObject(0).has("paymentInstrumentId")) return array;
            } else if (value instanceof JSONObject && depth > 0) {
                JSONArray found = itemsIn((JSONObject) value, depth - 1);
                if (found != null && found.length() > 0) return found;
                if (found != null) empty = found;
            }
        }
        return empty;
    }

    private static JSONObject card(JSONObject item) throws JSONException {
        JSONObject card = new JSONObject();
        card.put("id", item.optString("paymentInstrumentId"));
        String brand = first(brandLabel(Jsons.string(item, "accountType")), words(Jsons.string(item, "paymentInstrumentType")), "Card");
        String digits = Jsons.string(item, "lastFourDigits");
        card.put("label", digits == null ? first(Jsons.string(item, "displayName"), brand) : brand + " ending in " + digits);
        Jsons.put(card, "type", Jsons.string(item, "paymentInstrumentType"));
        Jsons.put(card, "processor", Jsons.string(item, "paymentProcessor"));
        card.put("default", item.optBoolean("default", false));
        int month = whole(item, "expiryMonth", "expirationMonth");
        int year = whole(item, "expiryYear", "expirationYear");
        if (year > 0 && year < 100) year += 2000;
        if (month > 0 && year > 0) {
            card.put("expiry", String.format(Locale.US, "%02d/%d", month, year));
            card.put("expired", expired(month, year));
        }
        // One card is filed once per kind of purchase; removing it removes each.
        JSONArray channels = item.optJSONArray("channelBreakdown");
        card.put("channels", channels == null ? new JSONArray() : channels);
        return card;
    }

    /** The card a balance is paid with: the default, or the only one there is. */
    static JSONObject payingCard(JSONArray cards) {
        for (int i = 0; i < cards.length(); i++) {
            JSONObject card = cards.optJSONObject(i);
            if (card != null && card.optBoolean("default") && !card.optBoolean("expired")) return card;
        }
        JSONObject only = cards.length() == 1 ? cards.optJSONObject(0) : null;
        return only == null || only.optBoolean("expired") ? null : only;
    }

    private static int whole(JSONObject item, String... names) {
        for (String name : names) {
            Long value = Jsons.longNumber(item, name);
            if (value != null) return value.intValue();
        }
        return 0;
    }

    static boolean expired(int month, int year) {
        Calendar now = Calendar.getInstance();
        int thisYear = now.get(Calendar.YEAR);
        return year < thisYear || (year == thisYear && month < now.get(Calendar.MONTH) + 1);
    }

    /** What is wrong with a card as typed, or null. */
    public static String cardProblem(String number, String expiry, String code, String name) {
        String brand = brand(number);
        if (!luhn(number)) return "Check the card number.";
        if (brand == null) return "That kind of card isn't supported.";
        int[] date = expiry(expiry);
        if (date == null) return "Check the expiry date.";
        if (expired(date[0], date[1])) return "That card has expired.";
        if (!code.matches("amex".equals(brand) ? "\\d{4}" : "\\d{3}")) return "Check the security code.";
        if (name.trim().length() < 2) return "Enter the name on the card.";
        return null;
    }

    /** "0728" or "07/28" as {7, 2028}, or null. */
    static int[] expiry(String typed) {
        String digits = typed == null ? "" : typed.replaceAll("\\D", "");
        if (digits.length() != 4) return null;
        int month = Integer.parseInt(digits.substring(0, 2));
        return month < 1 || month > 12 ? null : new int[] { month, 2000 + Integer.parseInt(digits.substring(2)) };
    }

    static boolean luhn(String number) {
        if (number == null || !number.matches("\\d{13,19}")) return false;
        int sum = 0;
        for (int i = 0; i < number.length(); i++) {
            int digit = number.charAt(number.length() - 1 - i) - '0';
            if (i % 2 == 1 && (digit *= 2) > 9) digit -= 9;
            sum += digit;
        }
        return sum % 10 == 0;
    }

    /** The processor's name for the card's network, from its first digits. */
    static String brand(String number) {
        if (number == null) return null;
        if (number.startsWith("4")) return "visa";
        if (number.matches("(5[1-5]|222[1-9]|22[3-9]|2[3-6]|27[01]|2720).*")) return "mc";
        if (number.matches("3[47].*")) return "amex";
        if (number.matches("(6011|65|64[4-9]).*")) return "discover";
        return null;
    }

    private static String brandLabel(String brand) {
        if (brand == null) return null;
        String name = brand.toLowerCase(Locale.US).replaceAll("[^a-z]", "");
        if (name.equals("mc") || name.equals("mastercard")) return "Mastercard";
        if (name.startsWith("amex") || name.startsWith("americanexpress")) return "Amex";
        return words(brand);
    }

    /** "PENDING_PAYMENT" as "Pending payment". */
    static String words(String code) {
        if (code == null || code.length() == 0) return null;
        String text = code.replace('_', ' ').toLowerCase(Locale.US);
        return Character.toUpperCase(text.charAt(0)) + text.substring(1);
    }

    /** Milliseconds of a date as Tesla writes them (a number, or ISO 8601), or 0. */
    public static long time(String value) {
        if (value == null) return 0;
        try {
            if (value.matches("\\d{10}")) return Long.parseLong(value) * 1000;
            if (value.matches("\\d{13}")) return Long.parseLong(value);
            if (value.matches("\\d{4}-\\d{2}-\\d{2}")) {
                return java.time.LocalDate.parse(value).atStartOfDay(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli();
            }
            if (value.matches(".*T.*(Z|[+-]\\d{2}:?\\d{2})")) return java.time.OffsetDateTime.parse(value).toInstant().toEpochMilli();
            return java.time.LocalDateTime.parse(value).toInstant(java.time.ZoneOffset.UTC).toEpochMilli();
        } catch (RuntimeException e) {
            return 0;
        }
    }

    private static String first(String... values) {
        for (String value : values) if (value != null && value.length() > 0) return value;
        return null;
    }
}
