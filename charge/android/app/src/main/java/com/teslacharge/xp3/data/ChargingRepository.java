package com.teslacharge.xp3.data;

import android.content.Context;
import android.content.SharedPreferences;

import com.xp3.common.ui.Setup;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicBoolean;

public final class ChargingRepository {
    private final TeslaApi api;
    private final TokenStore tokens;
    private final SiteDirectory directory;
    private final SharedPreferences sessionContext;
    private final BillingApi billing;
    /** Held while a payment or a card change is with Tesla, whichever screen asked. */
    private final AtomicBoolean settling = new AtomicBoolean();
    private final Settings settings;

    private static ChargingRepository instance;
    private static String instanceStamp;

    /**
     * The one repository in the process.
     *
     * Tesla rotates the refresh token on every use, so two TokenStores over the
     * same preferences are two clients racing to spend the same single-use
     * credential: whichever refreshes second presents a token that was just
     * invalidated. The Activity and the charging service both need a
     * repository, so they need the same one. The site directory's per-run cache
     * is shared for free. A new setup (imported again, or signed out) makes a
     * new one, over the new settings.
     */
    public static synchronized ChargingRepository get(Context context) {
        Context app = context.getApplicationContext();
        String stamp = Setup.stamp(app);
        if (instance == null || !stamp.equals(instanceStamp)) {
            instance = new ChargingRepository(app, new Settings(Setup.load(app)));
            instanceStamp = stamp;
        }
        return instance;
    }

    private ChargingRepository(Context context, Settings settings) {
        this.settings = settings;
        tokens = new TokenStore(context, settings);
        api = new TeslaApi(tokens, settings);
        billing = new BillingApi(api, tokens, settings);
        directory = new SiteDirectory(api);
        sessionContext = context.getSharedPreferences("session_context", Context.MODE_PRIVATE);
    }

    public JSONObject search(String query, double radiusMiles) throws ApiException {
        try {
            JSONObject origin = api.geocode(query);
            JSONArray raw = api.fetchSites(origin.getDouble("lat"), origin.getDouble("lng"), radiusMiles);
            List<JSONObject> normalized = Normalizer.sortedSites(raw, origin);
            JSONArray sites = new JSONArray();
            for (JSONObject site : normalized) sites.put(site);
            return new JSONObject().put("origin", origin).put("radiusMiles", radiusMiles).put("count", sites.length()).put("sites", sites);
        } catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not search for chargers.", 500, e); }
    }

    public JSONObject site(String locationGuid) throws ApiException {
        try {
            JSONObject raw = api.fetchSite(locationGuid);
            if (raw == null) throw new ApiException("Charging site not found.", 404);
            return Normalizer.siteDetail(raw);
        } catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not load this charger.", 500, e); }
    }

    public JSONObject start(String locationGuid, String chargerId) throws ApiException {
        try {
            JSONObject detail = site(locationGuid); // Always re-read availability and pricebook at start time.
            JSONArray chargers = detail.getJSONArray("chargers");
            JSONObject charger = null;
            for (int i = 0; i < chargers.length(); i++) if (chargerId.equals(chargers.getJSONObject(i).optString("id"))) charger = chargers.getJSONObject(i);
            if (charger == null) throw new ApiException("That stall is not part of this site.", 400);
            if (!charger.optBoolean("available")) throw new ApiException("Stall " + charger.optString("label") + " is not available. Pick another stall.", 409);
            if (detail.isNull("pricebookId")) throw new ApiException("This site has no active price book.", 400);
            JSONObject validation = api.canStartCharging(detail.optLong("trtId"));
            if (!validation.optBoolean("enabled")) {
                JSONArray errors = validation.optJSONArray("errors");
                throw new ApiException(errors != null && errors.length() > 0 ? "Charging could not be authorized: " + errors.optString(0) : "Charging could not be authorized here.", 409);
            }
            int total = detail.optInt("totalStalls", chargers.length());
            int available = detail.optInt("availableStalls", detail.optInt("availableChargers"));
            JSONObject started = api.startSession(chargerId, detail.getLong("pricebookId"), Math.max(0, total - available), total);
            if (started == null || started.optString("authorizationSessionId").length() == 0) {
                throw new ApiException(started == null ? "The charging session could not be started." : started.optString("reason", "The charging session could not be started."), 502);
            }
            JSONObject context = new JSONObject().put("locationGUID", locationGuid)
                .put("siteName", detail.optString("name"))
                .put("siteAddress", detail.optString("address"))
                .put("addressStreet", detail.optString("addressStreet"))
                .put("addressLocality", detail.optString("addressLocality"))
                .put("stallLabel", charger.optString("label"))
                .put("stallPowerKw", charger.optDouble("powerKw"))
                .put("rate", detail.opt("schedule") == JSONObject.NULL ? detail.opt("rate") : detail.opt("schedule"))
                .put("holdAmount", detail.opt("holdAmount"));
            String id = started.getString("authorizationSessionId");
            sessionContext.edit().putString(id, context.toString()).apply();
            JSONObject raw = new JSONObject().put("authorizationSessionId", id).put("sessionEvents", started.optJSONArray("sessionEvents") == null ? new JSONArray() : started.optJSONArray("sessionEvents"));
            context.put("authorizationSessionId", id).put("postId", chargerId);
            return Normalizer.session(raw, context);
        } catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not start the session.", 500, e); }
    }

    /**
     * The card a session will be billed to, as a label to show, or null when
     * Tesla has no instrument on file. Not a precondition for charging, since
     * Tesla settles the session either way, so a caller that cannot answer
     * this should carry on without it.
     */
    public String paymentMethod() throws ApiException {
        return Normalizer.paymentMethod(api.paymentInstrument());
    }

    /**
     * The account behind the app, in one call: the card a session will be
     * billed to, what past sessions still owe, and the car the network knows
     * about, plus the currency all of that is priced in.
     *
     * Each part is fetched on its own and reported as it came back, because one
     * failing is no reason to hide the two that loaded: a card that will not
     * load is worth saying so about next to a balance that did. Only a run
     * where nothing at all arrived throws, since that is not three coincidences
     * but a connection or a sign-in.
     */
    public JSONObject account() throws ApiException {
        try {
            JSONObject result = new JSONObject();
            ApiException failure = null;
            int loaded = 0;

            try {
                JSONObject payment = Normalizer.paymentInstrument(api.paymentInstrument());
                if (payment != null) result.put("payment", payment);
                loaded++;
            } catch (ApiException e) {
                failure = e;
                result.put("paymentError", e.getMessage());
            }

            try {
                result.put("balances", Normalizer.balances(api.pendingBalances()));
                loaded++;
            } catch (ApiException e) {
                if (failure == null) failure = e;
                result.put("balancesError", e.getMessage());
            }

            try {
                JSONArray evs = api.getNonTeslaEvs();
                JSONObject vehicle = Normalizer.vehicle(evs.optJSONObject(0));
                if (vehicle != null) result.put("vehicle", vehicle);
                loaded++;
            } catch (ApiException e) {
                if (failure == null) failure = e;
                result.put("vehicleError", e.getMessage());
            }

            if (loaded == 0) throw failure;

            // When the credentials this build carries stop working. It is the
            // one fact on this screen that needs no network and the only
            // warning there is: the token cannot be renewed from the phone, so
            // a lapse is a rebuild and a sideload, and finding that out at a
            // stall is finding it out too late.
            long signInExpiry = tokens.getRefreshExpiresAt();
            if (signInExpiry > 0) result.put("signInExpiresAt", signInExpiry);

            // The currency this account is billed in, which is the one Tesla is
            // asked for the payment instrument in. Carried even though the
            // balances name their own, because a zero balance is a list with
            // nothing in it to read a currency off.
            result.put("currency", settings.currency);
            return result;
        } catch (ApiException e) {
            throw e;
        } catch (Exception e) {
            throw new ApiException("Could not load your account.", 500, e);
        }
    }

    /**
     * The membership, what is owed, and the card each is billed to. Like
     * {@link #account}, each part that fails is reported on its own, and only
     * a run where nothing arrived throws.
     */
    public JSONObject billing() throws ApiException {
        try {
            JSONObject result = new JSONObject();
            ApiException failure = null;
            int loaded = 0;
            try {
                result.put("membership", billing.membership());
                loaded++;
            } catch (ApiException e) {
                failure = e;
                result.put("membershipError", e.getMessage());
            }
            try {
                result.put("balances", billing.balances());
                loaded++;
            } catch (ApiException e) {
                if (failure == null) failure = e;
                result.put("balancesError", e.getMessage());
            }
            for (int i = 0; i < 2; i++) {
                String key = i == 0 ? "membershipCard" : "chargingCard";
                try {
                    JSONObject card = Normalizer.paymentInstrument(billing.instrument(i == 0));
                    if (card != null) result.put(key, card);
                    loaded++;
                } catch (ApiException e) {
                    if (failure == null) failure = e;
                    result.put(key + "Error", e.getMessage());
                }
            }
            if (loaded == 0) throw failure;
            result.put("currency", settings.currency);
            return result;
        } catch (ApiException e) {
            throw e;
        } catch (Exception e) {
            throw new ApiException("Could not load your membership.", 500, e);
        }
    }

    /**
     * Buys the membership at the price that was agreed to. The price and the
     * status are read again first: a membership already running is never
     * bought twice, and a price that has moved is never charged unseen.
     */
    public void renewMembership(double agreed, String period) throws ApiException {
        settle(() -> {
            JSONObject now = billing.membership();
            if (!Billing.RENEW.equals(now.optString("action"))) {
                throw new ApiException("Nothing was charged. Status: " + Billing.statusLabel(now) + ".", 409);
            }
            if (!period.equals(now.optString("period")) || Math.abs(now.optDouble("price") - agreed) > .004) {
                throw new ApiException("Nothing was charged. Tesla's price has changed.", 409);
            }
            JSONObject address = billing.billingAddress();
            if (address == null) throw new ApiException("Nothing was charged. Your Tesla account has no billing address.", 409);
            try {
                billing.confirmAddress(address);
            } catch (ApiException e) {
                // The address is already on the account; the purchase itself
                // says whether Tesla minds.
                if (e.status == 401 || e.status == 0) throw unpaid(e); // no sign-in, or no connection
            }
            JSONObject purchase;
            try {
                purchase = billing.purchase(now.optDouble("price"), period);
            } catch (ApiException e) {
                throw unconfirmed(e);
            }
            if (!Billing.purchased(purchase)) {
                String decision = Jsons.string(purchase, "paymentDecision");
                throw new ApiException("Tesla declined the payment" + (decision == null ? "." : " (" + Billing.words(decision) + ")."), 402);
            }
            return null;
        });
    }

    public void setAutoRenew(boolean on) throws ApiException {
        settle(() -> {
            JSONObject now = billing.membership();
            String wanted = on ? Billing.RESUME : Billing.CANCEL;
            if (!wanted.equals(now.optString("action"))) {
                throw new ApiException("Nothing was changed. Status: " + Billing.statusLabel(now) + ".", 409);
            }
            if (!billing.setAutoRenew(now.optString("orderRef"), now.optString("period"), on)) {
                throw new ApiException("Tesla did not change the membership.", 502);
            }
            return null;
        });
    }

    /** The card a balance will be paid with, to be agreed to before paying. */
    public JSONObject cardForBalance(JSONObject balance) throws ApiException {
        JSONObject card = Billing.payingCard(billing.cardsForBalance(balance));
        if (card == null) throw new ApiException("No default card to pay with.", 409);
        return card;
    }

    /** Pays one balance, read again first, at the amount and with the card agreed to. */
    public void payBalance(JSONObject agreed, JSONObject card) throws ApiException {
        settle(() -> {
            JSONObject balance = null;
            JSONArray now = billing.balances();
            for (int i = 0; i < now.length(); i++) {
                if (now.getJSONObject(i).optString("orderId").equals(agreed.optString("orderId"))) balance = now.getJSONObject(i);
            }
            if (balance == null) throw new ApiException("Nothing was charged. That balance is no longer owed.", 409);
            if (Math.abs(balance.optDouble("amount") - agreed.optDouble("amount")) > .004
                || !balance.optString("currency").equals(agreed.optString("currency"))) {
                throw new ApiException("Nothing was charged. The balance has changed.", 409);
            }
            JSONObject paid;
            JSONObject address = billing.billingAddress();
            try {
                paid = billing.payBalance(balance, card.optString("id"), address);
            } catch (ApiException e) {
                throw unconfirmed(e);
            }
            if (Billing.challenged(paid)) throw challenge();
            if (!Billing.paid(paid)) throw new ApiException("Tesla declined the payment.", 402);
            String decision;
            try {
                decision = billing.completeBalance(balance, paid.optString("transactionNumber"));
            } catch (ApiException e) {
                throw new ApiException("The card was charged, but Tesla hasn't marked the balance as paid. Don't pay it again yet.", e.status, e);
            }
            if ("REJECT".equals(decision)) throw new ApiException("Tesla declined the payment.", 402);
            return null;
        });
    }

    public JSONArray cards(boolean membership) throws ApiException {
        return billing.cards(membership);
    }

    public void makeCardDefault(boolean membership, JSONObject card) throws ApiException {
        settle(() -> {
            billing.makeDefault(membership, card.optString("id"));
            return null;
        });
    }

    public void removeCard(boolean membership, JSONObject card) throws ApiException {
        settle(() -> {
            billing.remove(membership, card);
            return null;
        });
    }

    /** Files a card with Tesla. Its number and code are not kept here or logged. */
    public void addCard(boolean membership, String number, String expiry, String code, String name) throws ApiException {
        String problem = Billing.cardProblem(number, expiry, code, name);
        if (problem != null) throw new ApiException(problem, 400);
        settle(() -> {
            JSONObject address = billing.billingAddress();
            if (address == null) throw new ApiException("Your Tesla account has no billing address.", 409);
            JSONObject saved = billing.addCard(membership, number, Billing.expiry(expiry), code, name, address);
            if (Billing.challenged(saved)) throw challenge();
            if (!Billing.saved(saved)) throw new ApiException("Tesla didn't accept the card.", 402);
            return null;
        });
    }

    private void settle(Callable<Void> change) throws ApiException {
        if (!settling.compareAndSet(false, true)) throw new ApiException("Another change is still with Tesla.", 409);
        try {
            change.call();
        } catch (ApiException e) {
            throw e;
        } catch (Exception e) {
            throw new ApiException("The service returned an unreadable response.", 500, e);
        } finally {
            settling.set(false);
        }
    }

    /** A payment request that failed may still have been acted on; only a refusal says it wasn't. */
    private static ApiException unconfirmed(ApiException e) {
        if (e.status == 401) return unpaid(e);
        return new ApiException(e.getMessage() + "\n\nTesla didn't confirm the payment. It may still have gone through.", e.status, e);
    }

    private static ApiException unpaid(ApiException e) {
        return new ApiException("Nothing was charged. " + e.getMessage(), e.status, e);
    }

    private static ApiException challenge() {
        return new ApiException("The card's bank wants to verify you on a web page, which Charge can't open.", 402);
    }

    public JSONObject activeSession() throws ApiException {
        try {
            JSONArray active = api.activeSessions();
            if (active.length() == 0) return null;
            JSONObject basic = active.getJSONObject(0);
            String id = basic.optString("authorizationSessionId");
            JSONObject info = api.sessionInfo(id);
            return Normalizer.session(info, context(id, basic));
        } catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not check active sessions.", 500, e); }
    }

    public JSONObject session(String id) throws ApiException {
        try { return Normalizer.session(api.sessionInfo(id), context(id, null)); }
        catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not update the charging session.", 500, e); }
    }

    public JSONObject stop(String id) throws ApiException {
        try {
            JSONObject result = api.stopSession(id);
            if (!result.optBoolean("isRequestDelivered")) throw new ApiException("The stop request was not accepted.", 502);
            JSONObject info;
            try { info = api.sessionInfo(id); } catch (ApiException ignored) { info = new JSONObject().put("authorizationSessionId", id); }
            return Normalizer.session(info, context(id, null));
        } catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not stop the session.", 500, e); }
    }

    /**
     * One page of history, newest first, pages counted from one. An empty page
     * ends the history whatever Tesla says about having more: a caller that
     * kept asking on the strength of the flag alone would page forever.
     */
    public HistoryPage history(int pageNumber) throws ApiException {
        try {
            JSONObject page = api.chargingHistory(pageNumber);
            // Nothing else to fetch: Tesla addresses each session itself, and a
            // history row shows nothing that has to be looked up.
            List<JSONObject> sessions = Normalizer.history(Jsons.array(page, "data"));
            return new HistoryPage(sessions, page.optBoolean("hasMoreData") && !sessions.isEmpty());
        }
        catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not load charging history.", 500, e); }
    }

    /**
     * Finds the charger behind one past session and attaches it: the
     * locationGUID its live screen opens by, and the label painted on the stall
     * it used. Neither appears in the history list, so this is not part of
     * loading a page - it is asked for when a session is actually opened.
     *
     * Never throws. A site that cannot be found leaves the session as it was,
     * which is still a complete receipt.
     */
    public void historySite(JSONObject session) {
        directory.resolve(session);
    }

    /** Whether {@link #historySite} would answer without a network round trip,
     *  which is the difference between a receipt that draws now and one that
     *  has to wait. */
    public boolean knowsHistorySite(JSONObject session) {
        return directory.knows(session);
    }

    public JSONObject sessionFees(String id) throws ApiException {
        try { return Normalizer.sessionFees(api.sessionSummary(id)); }
        catch (ApiException e) { throw e; }
        catch (Exception e) { throw new ApiException("Could not load the session fees.", 500, e); }
    }

    private JSONObject context(String id, JSONObject fallback) {
        try {
            String stored = sessionContext.getString(id, null);
            if (stored != null) return new JSONObject(stored);
            JSONObject result = fallback == null ? new JSONObject() : Jsons.copy(fallback);
            result.put("authorizationSessionId", id);
            return result;
        } catch (JSONException ignored) { return new JSONObject(); }
    }
}
