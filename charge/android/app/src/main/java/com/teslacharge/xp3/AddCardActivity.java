package com.teslacharge.xp3;

import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import com.teslacharge.xp3.data.Billing;

/**
 * A card typed in once and handed to Tesla. What is typed stays in these
 * fields: it isn't saved with the screen, offered to autofill, or shown in a
 * screenshot or the recent apps.
 */
public final class AddCardActivity extends BillingPage {

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (!open("Add a card")) return;
        final boolean membership = getIntent().getBooleanExtra(CardsActivity.MEMBERSHIP, false);

        LinearLayout page = vertical();
        final EditText number = field(page, "Card number", InputType.TYPE_CLASS_NUMBER, 19);
        final EditText expiry = field(page, "Expires (MMYY)", InputType.TYPE_CLASS_NUMBER, 4);
        final EditText code = field(page, "Security code", InputType.TYPE_CLASS_NUMBER, 4);
        final EditText name = field(
            page, "Name on card",
            InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PERSON_NAME | InputType.TYPE_TEXT_FLAG_CAP_WORDS, 60
        );
        View add = primaryAction("Add card");
        add.setOnClickListener(view -> {
            final String typedNumber = number.getText().toString();
            final String typedExpiry = expiry.getText().toString();
            final String typedCode = code.getText().toString();
            final String typedName = name.getText().toString();
            String problem = Billing.cardProblem(typedNumber, typedExpiry, typedCode, typedName);
            if (problem != null) {
                toast(problem);
                return;
            }
            change(
                "Adding card\u2026",
                () -> {
                    repository.addCard(membership, typedNumber, typedExpiry, typedCode, typedName);
                    return null;
                },
                () -> {
                    toast("Card added");
                    finish();
                }
            );
        });
        page.addView(add);
        showPage(page);
    }

    /** What was typed would be lost, and there is nothing here to read again. */
    @Override
    protected boolean refreshes() {
        return false;
    }

    private EditText field(LinearLayout page, String label, int type, int length) {
        page.addView(section(label));
        EditText field = new EditText(this);
        field.setInputType(type);
        field.setFilters(new InputFilter[] { new InputFilter.LengthFilter(length) });
        field.setSingleLine(true);
        field.setTextSize(15);
        field.setContentDescription(label);
        field.setSaveEnabled(false);
        // A one-line field has nowhere for Up and Down to go but the next
        // control, and left to itself it keeps them.
        field.setOnKeyListener((view, key, event) -> {
            if (key != KeyEvent.KEYCODE_DPAD_DOWN && key != KeyEvent.KEYCODE_DPAD_UP) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                View next = view.focusSearch(key == KeyEvent.KEYCODE_DPAD_DOWN ? View.FOCUS_DOWN : View.FOCUS_UP);
                if (next != null) next.requestFocus();
            }
            return true;
        });
        field.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(40));
        params.setMargins(dp(8), 0, dp(8), 0);
        page.addView(field, params);
        return field;
    }
}
