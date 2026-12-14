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
import com.android.mms.data.WaveIMessageAttachments;
import com.android.mms.data.WorkingMessage;
import com.android.mms.model.SlideshowModel;
import com.android.mms.transaction.WaveIMessageSend;
import com.android.mms.wave.WaveIMessageConfig;
import com.android.mms.wave.WaveIMessageHost;
import com.android.mms.wave.imsg.MediaClient;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/**
 * FEAT(imessage): compose-bar hint updates ("Type iMessage" vs "Type SMS message" / "Type MMS
 * message") while preserving Sonim's native compose box aesthetic.
 */
public final class WaveIMessageUi {
    public static final String HINT_SMS = "Type SMS message";
    public static final String HINT_MMS = "Type MMS message";
    public static final String HINT_IMESSAGE = "Type iMessage";
    public static final String HINT_RCS = "Type RCS message";

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile WeakReference<ComposeMessageActivity> sActiveCompose =
            new WeakReference<ComposeMessageActivity>(null);

    private WaveIMessageUi() {}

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
            String hint = resolveHint(activity, workingMessage, conversation, recipientsEditor);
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
            WorkingMessage wm,
            Conversation conv,
            RecipientsEditor recipientsEditor
    ) {
        int route = resolveBridgeRoute(activity, conv, recipientsEditor);
        if (route == WaveIMessageConfig.CAP_RCS) {
            return HINT_RCS;
        }
        if (hasIMessageOnlyAttachment(wm) || route == WaveIMessageConfig.CAP_REGISTERED) {
            return HINT_IMESSAGE;
        }
        return wm != null && wm.requiresMms() ? HINT_MMS : HINT_SMS;
    }

    static boolean canUseIMessage(ComposeMessageActivity activity, Conversation conv,
                                  RecipientsEditor recipientsEditor) {
        return WaveIMessageConfig.isCapable(resolveBridgeRoute(activity, conv, recipientsEditor));
    }

    private static int resolveBridgeRoute(ComposeMessageActivity activity, Conversation conv,
                                          RecipientsEditor recipientsEditor) {
        WaveIMessageHost host = WaveIMessageHost.sending();
        if (host == null) return WaveIMessageConfig.CAP_UNKNOWN;
        WaveIMessageConfig cfg = host.config();
        List<String> targets = collectNormalizedTargets(activity, conv, recipientsEditor, cfg);
        if (targets.isEmpty()) return WaveIMessageConfig.CAP_UNKNOWN;
        List<String> unknown = new ArrayList<>();
        boolean allIMsg = true;
        boolean allBridge = true;
        boolean anyRcs = false;
        for (String target : targets) {
            int cap = cfg.getCapability(target);
            if (cap == WaveIMessageConfig.CAP_REGISTERED) continue;
            allIMsg = false;
            if (cap == WaveIMessageConfig.CAP_RCS) {
                anyRcs = true;
                continue;
            }
            if (cap == WaveIMessageConfig.CAP_UNREGISTERED) {
                allBridge = false;
            } else {
                unknown.add(target);
                if (targets.size() != 1 || !target.startsWith("mailto:")) allBridge = false;
            }
        }
        if (!unknown.isEmpty()) host.requestTargetCheckAsync(unknown);
        if (allIMsg) return WaveIMessageConfig.CAP_REGISTERED;
        if (allBridge && anyRcs) return WaveIMessageConfig.CAP_RCS;
        if (allBridge) return WaveIMessageConfig.CAP_REGISTERED;
        return WaveIMessageConfig.CAP_UNKNOWN;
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
                && (!eligible || !WaveIMessageSend.hasMedia(slideshow.toPduBody()))) return -1;
        if (!eligible) {
            Toast.makeText(activity, "iMessage is unavailable for this attachment. Not sent as MMS.",
                    Toast.LENGTH_LONG).show();
            return 1;
        }
        if (slideshow.getTotalMessageSize() > MediaClient.OUTGOING_MESSAGE_LIMIT) {
            Toast.makeText(activity, WaveIMessageAttachments.LIMIT_MESSAGE, Toast.LENGTH_LONG).show();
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
        if (result != WaveIMessageAttachments.LIMIT_ERROR) return false;
        MAIN.post(() -> Toast.makeText(context, WaveIMessageAttachments.LIMIT_MESSAGE, Toast.LENGTH_LONG).show());
        return true;
    }

    private static List<String> collectNormalizedTargets(
            ComposeMessageActivity activity,
            Conversation conv,
            RecipientsEditor recipientsEditor,
            WaveIMessageConfig cfg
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
            String target = WaveIMessageConfig.toIMessageTarget(activity, num);
            if (target == null) return java.util.Collections.emptyList();
            if (WaveIMessageConfig.isOwnHandle(target, myHandles)) continue;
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
