package com.teslacharge.xp3;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** The cards Tesla holds for the membership, or for charging: two wallets, each with its own default. */
public final class CardsActivity extends BillingPage {

    static final String MEMBERSHIP = "membership";

    private boolean membership;
    private int generation;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        membership = getIntent().getBooleanExtra(MEMBERSHIP, false);
        open(membership ? "Membership cards" : "Charging cards");
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (repository != null && !isFinishing()) load();
    }

    @Override
    protected void load() {
        final int asked = ++generation;
        show(spinner());
        async(
            () -> repository.cards(membership),
            value -> {
                if (asked == generation) render(value);
            },
            error -> {
                if (asked == generation) showError(error);
            }
        );
    }

    private void render(JSONArray cards) {
        LinearLayout page = vertical();
        if (cards.length() == 0) page.addView(emptyMessage("No cards"));
        for (int i = 0; i < cards.length(); i++) {
            final JSONObject card = cards.optJSONObject(i);
            String state = state(card);
            Button row = action(card.optString("label") + (state.length() == 0 ? "" : "\n" + state));
            row.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));
            ((LinearLayout.LayoutParams) row.getLayoutParams()).setMargins(dp(8), dp(5), dp(8), dp(3));
            row.setSingleLine(false);
            row.setMaxLines(2);
            row.setPadding(dp(8), 0, dp(8), 0);
            if (card.optBoolean("expired")) row.setTextColor(color(R.color.warning));
            row.setOnClickListener(view -> choose(card));
            page.addView(row);
        }
        View add = primaryAction("Add a card");
        add.setOnClickListener(view -> startActivity(
            new Intent(this, AddCardActivity.class).putExtra(MEMBERSHIP, membership)
        ));
        page.addView(add);
        showPage(page);
    }

    private static String state(JSONObject card) {
        String expiry = card.isNull("expiry") ? ""
            : (card.optBoolean("expired") ? "Expired " : "Expires ") + card.optString("expiry");
        if (!card.optBoolean("default")) return expiry;
        return expiry.length() == 0 ? "Default" : "Default, " + expiry.toLowerCase(java.util.Locale.US);
    }

    private void choose(JSONObject card) {
        final List<String> items = new ArrayList<>();
        final boolean canDefault = !card.optBoolean("default") && !card.optBoolean("expired");
        if (canDefault) items.add("Make default");
        items.add("Remove");
        listDialog(card.optString("label"), items, which -> {
            if (canDefault && which == 0) {
                change("Saving\u2026", () -> {
                    repository.makeCardDefault(membership, card);
                    return null;
                }, this::load);
            } else {
                confirm("Remove this card?", card.optString("label"), "Remove", "Keep it", () -> change(
                    "Removing\u2026",
                    () -> {
                        repository.removeCard(membership, card);
                        return null;
                    },
                    this::load
                ));
            }
        }, null);
    }
}
