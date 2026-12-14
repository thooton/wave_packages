package com.android.mms.ui;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import android.widget.Toast;

import com.android.mms.data.Contact;
import com.android.mms.data.ContactList;
import com.android.mms.data.Conversation;
import com.android.mms.data.WaveMmAttachments;
import com.android.mms.data.WorkingMessage;
import com.android.mms.model.SlideshowModel;
import com.android.mms.transaction.WaveMmSend;
import com.android.mms.wave.WaveMmConfig;
import com.android.mms.wave.WaveMmHost;
import com.android.mms.wave.mm.MediaClient;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/**
 * FEAT(imessage): compose-bar hint updates ("Type iMessage" vs "Type SMS message" / "Type MMS
 * message") while preserving Sonim's native compose box aesthetic.
 */
public final class WaveMmUi {
    public static final String HINT_SMS = "Type SMS message";
    public static final String HINT_MMS = "Type MMS message";
    public static final String HINT_IMESSAGE = "Type iMessage";
    public static final String HINT_RCS = "Type RCS message";

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile WeakReference<ComposeMessageActivity> sActiveCompose =
            new WeakReference<ComposeMessageActivity>(null);

    private WaveMmUi() {}

    /**
     * Called from ComposeMessageActivity.waveUpdateComposeHint() (hooked in onKeyboardStateChanged
     * and updateSendButtonState). Runs on the UI thread.
     */
    public static void updateComposeHint(
            ComposeMessageActivity activity,
            EditText textEditor,
            boolean isSmsEnabled,
            WorkingMessage workingMessage,
            Conversation conversation,
            RecipientsEditor recipientsEditor
    ) {
        if (activity == null || textEditor == null) return;
        if (sActiveCompose.get() != activity) {
            sActiveCompose = new WeakReference<ComposeMessageActivity>(activity);
        }
        if (!isSmsEnabled) return;

        try {
            String hint = resolveHint(activity, textEditor, workingMessage, conversation, recipientsEditor);
            CharSequence current = textEditor.getHint();
            if (current == null || !hint.equals(current.toString())) {
                textEditor.setHint(hint);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Called from background threads when iMessage connection status or target capability changes. */
    public static void refreshActiveComposeHint() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                ComposeMessageActivity a = sActiveCompose.get();
                if (a == null || a.isFinishing() || a.isDestroyed()) return;
                try {
                    a.waveUpdateComposeHint();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static String resolveHint(
            ComposeMessageActivity activity,
            EditText textEditor,
            WorkingMessage wm,
            Conversation conv,
            RecipientsEditor recipientsEditor
    ) {
        boolean editorVisible = recipientsEditor != null && recipientsEditor.getVisibility() == View.VISIBLE;
        // Emulate real iOS / OpenBubbles: never fire Apple IDS lookups merely for opening a
        // conversation to read it or mid-keystroke while typing in the To: field.
        boolean allowQuery = (textEditor != null && textEditor.length() > 0)
                || (wm != null && wm.hasAttachment())
                || (editorVisible && !recipientsEditor.hasFocus());
        int route = resolveBridgeRoute(activity, conv, recipientsEditor, allowQuery);
        if (route == WaveMmConfig.CAP_RCS) {
            return HINT_RCS;
        }
        if (hasIMessageOnlyAttachment(wm) || route == WaveMmConfig.CAP_REGISTERED) {
            return HINT_IMESSAGE;
        }
        return wm != null && wm.requiresMms() ? HINT_MMS : HINT_SMS;
    }

    static boolean canUseIMessage(ComposeMessageActivity activity, Conversation conv,
                                  RecipientsEditor recipientsEditor) {
        return WaveMmConfig.isCapable(resolveBridgeRoute(activity, conv, recipientsEditor, false));
    }

    private static int resolveBridgeRoute(ComposeMessageActivity activity, Conversation conv,
                                          RecipientsEditor recipientsEditor, boolean allowQuery) {
        WaveMmHost host = WaveMmHost.sending();
        if (host == null) return WaveMmConfig.CAP_UNKNOWN;
        WaveMmConfig cfg = host.config();
        List<String> targets = collectNormalizedTargets(activity, conv, recipientsEditor, cfg);
        if (targets.isEmpty()) return WaveMmConfig.CAP_UNKNOWN;
        List<String> unknown = new ArrayList<>();
        boolean allIMessage = true;
        boolean allBridge = true;
        boolean anyRcs = false;
        boolean anyUnregistered = false;
        for (String target : targets) {
            int cap = cfg.getCapability(target);
            if (cap == WaveMmConfig.CAP_REGISTERED) continue;
            allIMessage = false;
            if (cap == WaveMmConfig.CAP_RCS) {
                anyRcs = true;
                continue;
            }
            if (cap == WaveMmConfig.CAP_UNREGISTERED) {
                allBridge = false;
                anyUnregistered = true;
            } else {
                unknown.add(target);
                if (targets.size() != 1 || !target.startsWith("mailto:")) allBridge = false;
            }
        }
        if (allowQuery && !unknown.isEmpty()) {
            // If any member of a group is already known to be on neither service, the group can't
            // use the bridge, so don't query for the remaining members.
            if (targets.size() > 1 && anyUnregistered) return WaveMmConfig.CAP_UNKNOWN;
            boolean editorVisible = recipientsEditor != null && recipientsEditor.getVisibility() == View.VISIBLE;
            // Existing carrier MMS group threads never convert to iMessage groups (matching iOS).
            if (targets.size() > 1 && !editorVisible && conv != null && conv.getThreadId() > 0
                    && conv.getDate() > 0 && isExistingNonIMessageGroup(cfg, targets)) {
                return WaveMmConfig.CAP_UNKNOWN;
            }
            host.requestTargetCheckAsync(unknown);
        }
        if (allIMessage) return WaveMmConfig.CAP_REGISTERED;
        if (allBridge && anyRcs) return WaveMmConfig.CAP_RCS;
        if (allBridge) return WaveMmConfig.CAP_REGISTERED;
        return WaveMmConfig.CAP_UNKNOWN;
    }

    private static boolean isExistingNonIMessageGroup(WaveMmConfig cfg, List<String> targets) {
        String convKey = WaveMmConfig.conversationKeyForTargets(targets);
        if (cfg.getSenderGuid(convKey) != null) return false;
        for (String t : targets) {
            if (!cfg.wasEverRegistered(t)) return true;
        }
        return false;
    }

    private static boolean hasIMessageOnlyAttachment(WorkingMessage wm) {
        return wm != null && wm.hasAttachment() && wm.getSlideshow() != null
                && wm.getSlideshow().waveIMessageOnly;
    }

    /** -1 uses the stock size check; 0 sends; 1 leaves the attachment in the composer. */
    static int checkAttachmentSend(ComposeMessageActivity activity, WorkingMessage wm) {
        if (wm == null || !wm.hasAttachment() || wm.getSlideshow() == null) return -1;
        SlideshowModel slideshow = wm.getSlideshow();
        boolean eligible = activity.waveCanUseIMessage();
        if (!slideshow.waveIMessageOnly
                && (!eligible || !WaveMmSend.hasMedia(slideshow.toPduBody()))) return -1;
        if (!eligible) {
            Toast.makeText(activity, "iMessage is unavailable for this attachment. Not sent as MMS.",
                    Toast.LENGTH_LONG).show();
            return 1;
        }
        if (slideshow.getTotalMessageSize() > MediaClient.OUTGOING_MESSAGE_LIMIT) {
            Toast.makeText(activity, WaveMmAttachments.LIMIT_MESSAGE, Toast.LENGTH_LONG).show();
            return 1;
        }
        slideshow.waveIMessageOnly = true;
        return 0;
    }

    static int attachmentDisplayLimit(ComposeMessageActivity activity, WorkingMessage wm, int mmsLimit) {
        return hasIMessageOnlyAttachment(wm) || activity.waveCanUseIMessage()
                ? MediaClient.OUTGOING_MESSAGE_LIMIT : mmsLimit;
    }

    static boolean showAttachmentLimit(Context context, int result) {
        if (result != WaveMmAttachments.LIMIT_ERROR) return false;
        MAIN.post(() -> Toast.makeText(context, WaveMmAttachments.LIMIT_MESSAGE, Toast.LENGTH_LONG).show());
        return true;
    }

    private static List<String> collectNormalizedTargets(
            ComposeMessageActivity activity,
            Conversation conv,
            RecipientsEditor recipientsEditor,
            WaveMmConfig cfg
    ) {
        boolean editorVisible = recipientsEditor != null && recipientsEditor.getVisibility() == View.VISIBLE;
        ContactList contacts;
        try {
            contacts = editorVisible ? recipientsEditor.constructContactsFromInput(false)
                    : conv == null ? null : conv.getRecipients();
        } catch (RuntimeException e) {
            return java.util.Collections.emptyList();
        }
        if (contacts == null || contacts.isEmpty()) return java.util.Collections.emptyList();
        int count = contacts.size();
        List<String> out = new ArrayList<String>(count);
        List<String> myHandles = cfg.getHandles();
        for (int i = 0; i < count; i++) {
            Contact contact = contacts.get(i);
            if (contact == null) return java.util.Collections.emptyList();
            String num = contact.getNumber();
            if (TextUtils.isEmpty(num)) return java.util.Collections.emptyList();
            String target = WaveMmConfig.toIMessageTarget(activity, num);
            if (target == null) return java.util.Collections.emptyList();
            if (WaveMmConfig.isOwnHandle(target, myHandles)) continue;
            boolean dup = false;
            for (String existing : out) {
                if (existing.equalsIgnoreCase(target)) {
                    dup = true;
                    break;
                }
            }
            if (!dup) out.add(target);
        }
        return out;
    }
}
