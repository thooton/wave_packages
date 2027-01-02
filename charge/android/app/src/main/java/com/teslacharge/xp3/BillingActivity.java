package com.teslacharge.xp3;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import com.teslacharge.xp3.data.Billing;
import com.teslacharge.xp3.data.Jsons;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** The charging membership and what is owed, with what can be done about each. */
public final class BillingActivity extends BillingPage {

    private int generation;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        open("Membership and cards");
    }

    @Override
    protected void onResume() {
        super.onResume();
        // Also on the way back from the cards, which may have changed.
        if (repository != null && !isFinishing()) load();
    }

    @Override
    protected void load() {
        final int asked = ++generation;
        show(spinner());
        async(
            () -> repository.billing(),
            value -> {
                if (asked == generation) render(value);
            },
            error -> {
                if (asked == generation) showError(error);
            }
        );
    }

    private void render(JSONObject value) {
        LinearLayout page = vertical();
        page.addView(section("Membership"));
        JSONObject membership = value.optJSONObject("membership");
        if (membership == null) page.addView(warning(value.optString("membershipError", "Membership unavailable")));
        else addMembership(page, membership);
        addCard(page, value, "membershipCard");
        page.addView(cardsButton("Membership cards", true));
        if (membership != null) addMembershipAction(page, membership, value);

        page.addView(section("Charging"));
        JSONArray balances = value.optJSONArray("balances");
        if (balances == null) page.addView(warning(value.optString("balancesError", "Balance unavailable")));
        else if (balances.length() == 0) page.addView(metric("Owed", SiteAdapter.money(0, value.optString("currency"))));
        else for (int i = 0; i < balances.length(); i++) {
            JSONObject balance = balances.optJSONObject(i);
            page.addView(metric("Owed", money(balance, "amount")));
        }
        addCard(page, value, "chargingCard");
        page.addView(cardsButton("Charging cards", false));
        for (int i = 0; balances != null && i < balances.length(); i++) {
            final JSONObject balance = balances.optJSONObject(i);
            View pay = primaryAction("Pay " + money(balance, "amount"));
            pay.setOnClickListener(view -> askBalance(balance));
            page.addView(pay);
        }
        showPage(page);
    }

    private void addMembership(LinearLayout page, JSONObject membership) {
        page.addView(metric("Status", Billing.statusLabel(membership)));
        if (!membership.isNull("price")) page.addView(metric("Price", price(membership)));
        boolean active = membership.optBoolean("active");
        boolean renews = active && membership.optBoolean("autoRenew");
        long next = Billing.time(Jsons.string(membership, "nextBillingDate"));
        long end = Billing.time(Jsons.string(membership, "endDate"));
        if (renews && next > 0) page.addView(metric("Renews", date(next)));
        else if (end > 0) page.addView(metric(renews ? "Paid until" : end < System.currentTimeMillis() ? "Ended" : "Ends", date(end)));
        if (!membership.isNull("blocked")) page.addView(warning(membership.optString("blocked")));
    }

    private void addMembershipAction(LinearLayout page, JSONObject membership, JSONObject value) {
        String action = membership.optString("action");
        if (Billing.RENEW.equals(action)) {
            View renew = primaryAction("Renew for " + money(membership, "price"));
            renew.setOnClickListener(view -> {
                JSONObject card = value.optJSONObject("membershipCard");
                // Known to be missing, as opposed to not known.
                if (card == null && value.isNull("membershipCardError")) toast("No membership card");
                else askRenew(membership, card);
            });
            page.addView(renew);
        } else if (Billing.CANCEL.equals(action)) {
            View cancel = action("Cancel membership");
            cancel.setOnClickListener(view -> {
                long end = Billing.time(Jsons.string(membership, "endDate"));
                if (end == 0) end = Billing.time(Jsons.string(membership, "nextBillingDate"));
                confirm(
                    "Cancel membership?", end == 0 ? "" : "Member until " + date(end), "Cancel it", "Keep it",
                    () -> autoRenew(false)
                );
            });
            page.addView(cancel);
        } else if (Billing.RESUME.equals(action)) {
            View resume = primaryAction("Turn on auto-renew");
            resume.setOnClickListener(view -> confirm(
                "Turn on auto-renew?",
                membership.isNull("price") ? "" : price(membership) + card(value.optJSONObject("membershipCard")),
                "Turn on", "Not now", () -> autoRenew(true)
            ));
            page.addView(resume);
        }
    }

    private void addCard(LinearLayout page, JSONObject value, String key) {
        if (!value.isNull(key + "Error")) {
            page.addView(warning(value.optString(key + "Error")));
            return;
        }
        JSONObject card = value.optJSONObject(key);
        page.addView(metric("Card", card == null || card.isNull("label") ? "None" : card.optString("label")));
        if (card != null && card.optBoolean("expired")) page.addView(warning("Card expired"));
    }

    private View cardsButton(String label, boolean membership) {
        View button = action(label);
        button.setOnClickListener(view -> startActivity(
            new Intent(this, CardsActivity.class).putExtra(CardsActivity.MEMBERSHIP, membership)
        ));
        return button;
    }

    private void askRenew(JSONObject membership, JSONObject card) {
        confirm(
            "Renew membership?", price(membership) + card(card), "Pay " + money(membership, "price"), "Not now",
            () -> change(
                "Paying " + money(membership, "price") + "\u2026",
                () -> {
                    repository.renewMembership(membership.optDouble("price"), membership.optString("period"));
                    return null;
                },
                () -> {
                    toast("Membership renewed");
                    load();
                }
            )
        );
    }

    private void autoRenew(boolean on) {
        change(
            on ? "Turning on\u2026" : "Cancelling\u2026",
            () -> {
                repository.setAutoRenew(on);
                return null;
            },
            () -> {
                toast(on ? "Auto-renew is on" : "Membership cancelled");
                load();
            }
        );
    }

    /** Which card pays is Tesla's to say, so it is asked before the question is put. */
    private void askBalance(JSONObject balance) {
        final JSONObject[] card = new JSONObject[1];
        change(
            "Checking the card\u2026",
            () -> {
                card[0] = repository.cardForBalance(balance);
                return null;
            },
            () -> confirm(
                "Pay balance?", money(balance, "amount") + card(card[0]), "Pay " + money(balance, "amount"), "Not now",
                () -> change(
                    "Paying " + money(balance, "amount") + "\u2026",
                    () -> {
                        repository.payBalance(balance, card[0]);
                        return null;
                    },
                    () -> {
                        toast("Balance paid");
                        load();
                    }
                )
            )
        );
    }

    private static String card(JSONObject card) {
        return card == null || card.isNull("label") ? "" : "\n" + card.optString("label");
    }

    private static String money(JSONObject from, String key) {
        return SiteAdapter.money(from.optDouble(key), from.optString("currency"));
    }

    private static String price(JSONObject membership) {
        String period = membership.optString("period");
        return money(membership, "price")
            + ("MONTHLY".equals(period) ? " a month" : "YEARLY".equals(period) ? " a year" : "QUARTERLY".equals(period) ? " a quarter" : "");
    }

    private static String date(long time) {
        return new SimpleDateFormat("MMM d, yyyy", Locale.US).format(new Date(time));
    }
}
