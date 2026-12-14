package com.android.mms.ui;

import android.app.ActionBar;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceCategory;
import android.preference.PreferenceScreen;
import android.preference.SwitchPreference;
import android.text.InputType;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.LinearInterpolator;
import android.view.animation.RotateAnimation;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.mms.wave.WaveIMessageConfig;
import com.android.mms.wave.WaveIMessageHost;
import com.android.mms.wave.WaveLocalCore;
import com.android.mms.wave.WaveRcsAcsClient;
import com.android.mms.wave.WaveRcsCredSync;
import com.android.mms.wave.WaveRcsProvisioner;
import com.android.mms.wave.imsg.Body;
import com.android.mms.wave.imsg.PushClient;
import com.android.mms.wave.imsg.TlsHelper;

import java.util.WeakHashMap;

/**
 * FEAT(imessage, rcs): Unified "Modern messaging" settings hub + iMessage & RCS Setup Wizards.
 *
 * Hosted inside stock MessagingReportsPreferenceActivity (manifest cannot change) using msg_type
 * extras:
 *   - "wave_modern_messaging" (and legacy alias "wave_imessage"): unified Modern messaging hub
 *     for setting up and managing both iMessage and RCS.
 *   - "wave_imessage_wizard": 2-step server pairing & iMessage phone-number setup wizard.
 *   - "wave_rcs_wizard": privacy-first background RCS setup wizard (temporary sandboxed GMS ->
 *     background provisioning -> uninstall GMS -> pure-HTTPS auto-renewal).
 */
public final class WaveIMessageSettings {
    private static final String TAG = "WaveIMsg";
    public static final String MSG_TYPE_SETTINGS = "wave_modern_messaging";
    public static final String MSG_TYPE_LEGACY = "wave_imessage";
    public static final String MSG_TYPE_WIZARD = "wave_imessage_wizard";
    public static final String MSG_TYPE_RCS_WIZARD = "wave_rcs_wizard";

    private static final String HOST_ACTIVITY = "com.android.mms.ui.MessagingReportsPreferenceActivity";
    private static final String TITLE = "Modern messaging";
    private static final String WIZARD_TITLE = "Server & iMessage setup";
    private static final String RCS_WIZARD_TITLE = "RCS setup";

    private static final WeakHashMap<Activity, BackHandler> sBackHandlers =
            new WeakHashMap<Activity, BackHandler>();

    private interface BackHandler {
        boolean handleBack();
    }

    private WaveIMessageSettings() {}

    /** Hooked in MessagingPreferenceActivity.loadPrefs — placed right at the top of Settings. */
    public static void addEntry(final PreferenceActivity a, PreferenceCategory advanced) {
        try {
            PreferenceScreen root = a.getPreferenceScreen();
            if (root == null && advanced == null) return;
            Preference p = new Preference(a);
            p.setKey("wave_imessage_settings");
            p.setTitle(TITLE);
            p.setSummary(WaveIMessageHost.get(a).formatModernMessagingSummary());
            p.setPersistent(false);
            p.setOrder(-100);
            p.setIntent(new Intent().setClassName(a.getPackageName(), HOST_ACTIVITY)
                    .putExtra("msg_type", MSG_TYPE_SETTINGS));
            if (root != null) {
                root.addPreference(p);
            } else {
                advanced.addPreference(p);
            }
        } catch (Throwable t) {
            Log.w(TAG, "addEntry", t);
        }
    }

    /** Refreshes the summary line on MessagingPreferenceActivity.onResume if present. */
    public static void refreshEntry(PreferenceActivity a) {
        try {
            Preference p = a.findPreference("wave_imessage_settings");
            if (p != null) {
                p.setSummary(WaveIMessageHost.get(a).formatModernMessagingSummary());
            }
        } catch (Throwable ignored) {
        }
    }

    /** Hooked in MessagingReportsPreferenceActivity.onCreate after createResource(). */
    public static void onCreate(PreferenceActivity a, String msgType) {
        if (!MSG_TYPE_SETTINGS.equals(msgType)
                && !MSG_TYPE_LEGACY.equals(msgType)
                && !MSG_TYPE_WIZARD.equals(msgType)
                && !MSG_TYPE_RCS_WIZARD.equals(msgType)) {
            return;
        }
        try {
            WaveIMessageHost host = WaveIMessageHost.get(a);
            if (MSG_TYPE_WIZARD.equals(msgType)) {
                WizardController wizard = new WizardController(a, host);
                sBackHandlers.put(a, wizard);
                wizard.start();
            } else if (MSG_TYPE_RCS_WIZARD.equals(msgType)) {
                RcsWizardController rcsWizard = new RcsWizardController(a, host);
                sBackHandlers.put(a, rcsWizard);
                rcsWizard.start();
            } else {
                buildModernMessagingScreen(a, host);
            }
        } catch (Throwable t) {
            Log.e(TAG, "onCreate", t);
            Toast.makeText(a, "Modern messaging error: " + t.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    /**
     * Hooked in MessagingReportsPreferenceActivity.onBackPressed().
     * Returns true if a wizard handled Back.
     */
    public static boolean onBackPressed(Activity a) {
        BackHandler h = sBackHandlers.get(a);
        return h != null && h.handleBack();
    }

    // =========================================================================================
    // Unified "Modern messaging" Settings Screen (iMessage + RCS)
    // =========================================================================================

    private static void buildModernMessagingScreen(final PreferenceActivity a, final WaveIMessageHost host) {
        a.setTitle(TITLE);
        final WaveIMessageConfig cfg = host.config();
        PreferenceScreen screen = a.getPreferenceManager().createPreferenceScreen(a);
        a.setPreferenceScreen(screen);

        final boolean serverPaired = cfg.isServerPaired();
        final boolean rcsConfigured = WaveRcsAcsClient.isConfigured(a) && WaveRcsAcsClient.isEnabled(a);
        final int imMode = cfg.getIMessageMode();
        final int rcsMode = cfg.getRcsMode();

        // --- iMessage section ---
        PreferenceCategory imCat = new PreferenceCategory(a);
        imCat.setTitle("iMessage");
        screen.addPreference(imCat);

        final Preference imModePref = new Preference(a);
        imModePref.setPersistent(false);
        imModePref.setTitle("iMessage mode");
        imModePref.setSummary(WaveIMessageConfig.modeLabel(imMode));
        imCat.addPreference(imModePref);

        final Preference directRelayPref;
        if (imMode == WaveIMessageConfig.MODE_DIRECT) {
            directRelayPref = new Preference(a);
            directRelayPref.setPersistent(false);
            directRelayPref.setTitle("Validation relay");
            String rh = cfg.getDirectRelayHost();
            directRelayPref.setSummary(TextUtils.isEmpty(rh)
                    ? "Not set (tap to add Apple relay)"
                    : rh);
            imCat.addPreference(directRelayPref);
        } else {
            directRelayPref = null;
        }

        final Preference handlesPref;
        final Preference renewalPref;
        if (cfg.isIMessageActive()) {
            handlesPref = new Preference(a);
            handlesPref.setPersistent(false);
            handlesPref.setSelectable(false);
            handlesPref.setTitle("Apple handles");
            imCat.addPreference(handlesPref);

            renewalPref = new Preference(a);
            renewalPref.setPersistent(false);
            renewalPref.setSelectable(false);
            renewalPref.setTitle("iMessage renewal");
            imCat.addPreference(renewalPref);
        } else {
            handlesPref = null;
            renewalPref = null;
            if (imMode == WaveIMessageConfig.MODE_SERVER && !serverPaired) {
                Preference pairIm = new Preference(a);
                pairIm.setPersistent(false);
                pairIm.setTitle("Pair bridge server");
                pairIm.setSummary("Required for Via bridge server mode");
                pairIm.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                    @Override
                    public boolean onPreferenceClick(Preference p) {
                        launchSubScreen(a, MSG_TYPE_WIZARD, true);
                        return true;
                    }
                });
                imCat.addPreference(pairIm);
            }
        }

        // --- RCS section ---
        PreferenceCategory rcsCat = new PreferenceCategory(a);
        rcsCat.setTitle("RCS");
        screen.addPreference(rcsCat);

        final Preference rcsModePref = new Preference(a);
        rcsModePref.setPersistent(false);
        rcsModePref.setTitle("RCS mode");
        rcsModePref.setSummary(WaveIMessageConfig.modeLabel(rcsMode));
        rcsCat.addPreference(rcsModePref);

        final Preference rcsStatusPref = new Preference(a);
        rcsStatusPref.setPersistent(false);
        rcsStatusPref.setTitle("RCS status");
        rcsCat.addPreference(rcsStatusPref);

        final Preference rcsActionPref = new Preference(a);
        rcsActionPref.setPersistent(false);
        if (rcsConfigured) {
            rcsActionPref.setTitle("Refresh RCS now");
            rcsActionPref.setSummary("Renew token over HTTPS (no Play Services)");
        } else {
            rcsActionPref.setTitle("Set up RCS");
            rcsActionPref.setSummary("Initiate Google Jibe RCS registration for your current phone number");
        }
        rcsCat.addPreference(rcsActionPref);

        final Preference rcsPollPref;
        if (rcsMode == WaveIMessageConfig.MODE_DIRECT) {
            rcsPollPref = new Preference(a);
            rcsPollPref.setPersistent(false);
            rcsPollPref.setTitle("Sleep poll interval");
            int pollS = cfg.getRcsSleepPollSecs();
            rcsPollPref.setSummary("Instant when awake \u00b7 every " + WaveIMessageHost.formatInterval(pollS) + " asleep");
            rcsCat.addPreference(rcsPollPref);
        } else {
            rcsPollPref = null;
        }

        final Preference rcsResetPref;
        if (rcsConfigured) {
            rcsResetPref = new Preference(a);
            rcsResetPref.setPersistent(false);
            rcsResetPref.setTitle("Disconnect RCS");
            rcsResetPref.setSummary("Turn off RCS and remove saved token");
            rcsCat.addPreference(rcsResetPref);
        } else {
            rcsResetPref = null;
        }

        // --- Optional Bridge Server section ---
        PreferenceCategory bridgeCat = new PreferenceCategory(a);
        bridgeCat.setTitle("Bridge server (optional)");
        screen.addPreference(bridgeCat);

        final Preference serverStatusPref;
        final Preference pairAgainPref;
        final Preference unpairPref;
        if (serverPaired) {
            serverStatusPref = new Preference(a);
            serverStatusPref.setPersistent(false);
            serverStatusPref.setTitle("Server connection");
            bridgeCat.addPreference(serverStatusPref);

            pairAgainPref = new Preference(a);
            pairAgainPref.setPersistent(false);
            pairAgainPref.setTitle("Pair again");
            pairAgainPref.setSummary("Connect with a new pairing code");
            bridgeCat.addPreference(pairAgainPref);

            unpairPref = new Preference(a);
            unpairPref.setPersistent(false);
            unpairPref.setTitle("Unpair bridge server");
            unpairPref.setSummary("Keep Direct on-device settings");
            bridgeCat.addPreference(unpairPref);
        } else {
            serverStatusPref = null;
            pairAgainPref = null;
            unpairPref = null;
            Preference pairPrompt = new Preference(a);
            pairPrompt.setPersistent(false);
            pairPrompt.setTitle("Pair bridge server");
            pairPrompt.setSummary("Optional \u00b7 offload push & iMessage relay to a server");
            pairPrompt.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    launchSubScreen(a, MSG_TYPE_WIZARD, true);
                    return true;
                }
            });
            bridgeCat.addPreference(pairPrompt);
        }

        // --- Messaging options ---
        PreferenceCategory msgCat = new PreferenceCategory(a);
        msgCat.setTitle("Messaging");
        screen.addPreference(msgCat);

        // A contact on both gets iMessage; RCS when iMessage can't take it; SMS/MMS last.
        final SwitchPreference sendImPref = new SwitchPreference(a);
        sendImPref.setPersistent(false);
        sendImPref.setTitle("Send with iMessage");
        sendImPref.setChecked(cfg.isIMessageSendEnabled());
        msgCat.addPreference(sendImPref);

        final SwitchPreference sendRcsPref = new SwitchPreference(a);
        sendRcsPref.setPersistent(false);
        sendRcsPref.setTitle("Send with RCS");
        sendRcsPref.setChecked(cfg.isRcsSendEnabled());
        msgCat.addPreference(sendRcsPref);

        final SwitchPreference smsFallback = new SwitchPreference(a);
        smsFallback.setPersistent(false);
        smsFallback.setTitle("Send as SMS");
        smsFallback.setSummary("Use SMS when iMessage/RCS is unavailable");
        smsFallback.setChecked(cfg.isSmsFallbackEnabled());
        msgCat.addPreference(smsFallback);

        // --- Connection & Maintenance ---
        PreferenceCategory connCat = new PreferenceCategory(a);
        connCat.setTitle("Connection");
        screen.addPreference(connCat);

        final SwitchPreference notifPref = new SwitchPreference(a);
        notifPref.setPersistent(false);
        notifPref.setTitle("Connection notification");
        notifPref.setSummary("Keep an ongoing status bar notification");
        notifPref.setChecked(cfg.isConnectionNotificationShown());
        connCat.addPreference(notifPref);

        final Preference reconnectPref = new Preference(a);
        reconnectPref.setPersistent(false);
        reconnectPref.setTitle("Reconnect");
        reconnectPref.setSummary("Refresh active iMessage & RCS connections");
        connCat.addPreference(reconnectPref);

        final Preference bootstrapUrlPref = new Preference(a);
        bootstrapUrlPref.setPersistent(false);
        bootstrapUrlPref.setTitle("RCS bootstrap URL");
        String bUrl = cfg.getBootstrapBaseUrl();
        bootstrapUrlPref.setSummary(TextUtils.isEmpty(bUrl)
                ? "Optional HTTPS mirror (used without a bridge server)"
                : bUrl);
        connCat.addPreference(bootstrapUrlPref);

        final Preference clearPref = new Preference(a);
        clearPref.setPersistent(false);
        clearPref.setTitle("Clear all setup");
        clearPref.setSummary("Disconnect and forget server, iMessage & RCS");
        connCat.addPreference(clearPref);

        final Handler main = new Handler(Looper.getMainLooper());
        final Runnable update = new Runnable() {
            @Override
            public void run() {
                boolean on = cfg.isEnabled();
                if (serverStatusPref != null) {
                    serverStatusPref.setSummary(host.formatStatusSummary()
                            + (TextUtils.isEmpty(cfg.getServerUrl()) ? "" : (" \u00b7 " + cfg.getServerUrl())));
                }
                if (handlesPref != null) handlesPref.setSummary(cfg.formatHandlesSummary());
                if (renewalPref != null) renewalPref.setSummary(host.formatRenewalSummary());
                rcsStatusPref.setSummary(host.formatRcsStatusSummary());

                boolean sendIm = cfg.isIMessageSendEnabled();
                boolean sendRcs = cfg.isRcsSendEnabled();
                reconnectPref.setEnabled(on);
                sendImPref.setEnabled(on);
                sendImPref.setSummary(sendIm
                        ? "Use iMessage when the contact has it"
                        : "Off: no iMessage sends (incoming still arrive)");
                sendRcsPref.setEnabled(on);
                sendRcsPref.setSummary(sendRcs
                        ? (sendIm ? "Use RCS when iMessage isn't available" : "Use RCS when the contact has it")
                        : "Off: no RCS sends (incoming still arrive)");
                smsFallback.setEnabled(on && (sendIm || sendRcs));
            }
        };

        imModePref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
                showModePickerDialog(a, "iMessage mode", cfg.getIMessageMode(), new ModePickCallback() {
                    @Override
                    public void onPicked(int mode) {
                        if (mode == WaveIMessageConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) {
                            Toast.makeText(a, "On-device core unavailable: " + WaveLocalCore.getLoadError(),
                                    Toast.LENGTH_LONG).show();
                            return;
                        }
                        cfg.setIMessageMode(mode);
                        if (mode == WaveIMessageConfig.MODE_SERVER && !cfg.isServerPaired()) {
                            launchSubScreen(a, MSG_TYPE_WIZARD, true);
                            return;
                        }
                        if (cfg.isEnabled()) host.startOrRestart();
                        else host.stopAll();
                        buildModernMessagingScreen(a, host);
                    }
                });
                return true;
            }
        });

        rcsModePref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
                showModePickerDialog(a, "RCS mode", cfg.getRcsMode(), new ModePickCallback() {
                    @Override
                    public void onPicked(int mode) {
                        if (mode == WaveIMessageConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) {
                            Toast.makeText(a, "On-device core unavailable: " + WaveLocalCore.getLoadError(),
                                    Toast.LENGTH_LONG).show();
                            return;
                        }
                        cfg.setRcsMode(mode);
                        if (mode == WaveIMessageConfig.MODE_SERVER && !cfg.isServerPaired()) {
                            launchSubScreen(a, MSG_TYPE_WIZARD, true);
                            return;
                        }
                        if (cfg.isEnabled()) host.startOrRestart();
                        else host.stopAll();
                        buildModernMessagingScreen(a, host);
                    }
                });
                return true;
            }
        });

        if (directRelayPref != null) {
            directRelayPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    showDirectRelayDialog(a, host, new Runnable() {
                        @Override
                        public void run() {
                            buildModernMessagingScreen(a, host);
                        }
                    });
                    return true;
                }
            });
        }

        if (rcsPollPref != null) {
            rcsPollPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    showRcsPollDialog(a, host, new Runnable() {
                        @Override
                        public void run() {
                            buildModernMessagingScreen(a, host);
                        }
                    });
                    return true;
                }
            });
        }

        if (serverStatusPref != null) {
            serverStatusPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    showConnectionDetailsDialog(a, host);
                    return true;
                }
            });
        }

        if (unpairPref != null) {
            unpairPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    new AlertDialog.Builder(a)
                            .setTitle("Unpair bridge server?")
                            .setMessage("Removes bridge server credentials. Any service set to Direct (on phone) will keep running.")
                            .setPositiveButton("Unpair", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int w) {
                                    cfg.clearServerPairing();
                                    if (cfg.isEnabled()) host.startOrRestart();
                                    else host.stopAll();
                                    Toast.makeText(a, "Bridge server unpaired", Toast.LENGTH_SHORT).show();
                                    buildModernMessagingScreen(a, host);
                                }
                            })
                            .setNegativeButton("Cancel", null)
                            .show();
                    return true;
                }
            });
        }

        bootstrapUrlPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
                showBootstrapUrlDialog(a, cfg, new Runnable() {
                    @Override
                    public void run() {
                        buildModernMessagingScreen(a, host);
                    }
                });
                return true;
            }
        });

        rcsStatusPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
                if (WaveRcsAcsClient.isConfigured(a) && WaveRcsAcsClient.isEnabled(a)) {
                    showRcsDetailsDialog(a, host, update);
                } else {
                    launchSubScreen(a, MSG_TYPE_RCS_WIZARD, true);
                }
                return true;
            }
        });

        rcsActionPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
                if (!WaveRcsAcsClient.isConfigured(a) || !WaveRcsAcsClient.isEnabled(a)) {
                    launchSubScreen(a, MSG_TYPE_RCS_WIZARD, true);
                    return true;
                }
                Toast.makeText(a, "Refreshing RCS via HTTPS...", Toast.LENGTH_SHORT).show();
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        String err = null;
                        try {
                            WaveRcsCredSync.refreshNowViaHttps(a, host);
                        } catch (Throwable t) {
                            err = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                        }
                        final String error = err;
                        main.post(new Runnable() {
                            @Override
                            public void run() {
                                if (a.isFinishing() || a.isDestroyed()) return;
                                Toast.makeText(a, error == null
                                        ? "RCS renewed over HTTPS"
                                        : ("RCS refresh failed: " + error), Toast.LENGTH_LONG).show();
                                update.run();
                            }
                        });
                    }
                }, "wave-rcs-https-refresh").start();
                return true;
            }
        });

        if (rcsResetPref != null) {
            rcsResetPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    new AlertDialog.Builder(a)
                            .setTitle("Disconnect RCS?")
                            .setMessage("Removes your RCS token from this phone and your server. You can set up RCS again anytime.")
                            .setPositiveButton("Disconnect", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int w) {
                                    WaveRcsCredSync.disconnectAndClear(a, host);
                                    Toast.makeText(a, "RCS disconnected", Toast.LENGTH_SHORT).show();
                                    // Rebuild screen so "Set up RCS" appears immediately
                                    buildModernMessagingScreen(a, host);
                                }
                            })
                            .setNegativeButton("Cancel", null)
                            .show();
                    return true;
                }
            });
        }

        sendImPref.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference p, Object val) {
                cfg.setIMessageSendEnabled(Boolean.TRUE.equals(val));
                WaveIMessageUi.refreshActiveComposeHint();
                main.post(update);
                return true;
            }
        });

        sendRcsPref.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference p, Object val) {
                cfg.setRcsSendEnabled(Boolean.TRUE.equals(val));
                WaveIMessageUi.refreshActiveComposeHint();
                main.post(update);
                return true;
            }
        });

        smsFallback.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference p, Object val) {
                cfg.setSmsFallbackEnabled(Boolean.TRUE.equals(val));
                return true;
            }
        });

        notifPref.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference p, Object val) {
                cfg.setConnectionNotificationShown(Boolean.TRUE.equals(val));
                host.applyNotificationSetting();
                return true;
            }
        });

        if (reconnectPref != null) {
            reconnectPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    host.reconnectNow();
                    host.refreshHandles();
                    host.refreshRegInfo();
                    host.refreshRcsStatus();
                    host.syncRcsInBackground(false);
                    Toast.makeText(a, "Reconnecting...", Toast.LENGTH_SHORT).show();
                    main.postDelayed(update, 300);
                    return true;
                }
            });
        }

        if (pairAgainPref != null) {
            pairAgainPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    launchSubScreen(a, MSG_TYPE_WIZARD, true);
                    return true;
                }
            });
        }

        if (clearPref != null) {
            clearPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference p) {
                    new AlertDialog.Builder(a)
                            .setTitle("Clear Modern messaging setup?")
                            .setMessage("This disconnects from your server and removes saved iMessage and RCS settings on this phone.")
                            .setPositiveButton("Clear", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int w) {
                                    WaveRcsCredSync.disconnectAndClear(a, host);
                                    host.stopAll();
                                    cfg.clearAll();
                                    Toast.makeText(a, "Setup cleared", Toast.LENGTH_SHORT).show();
                                    buildModernMessagingScreen(a, host);
                                }
                            })
                            .setNegativeButton("Cancel", null)
                            .show();
                    return true;
                }
            });
        }

        update.run();
        main.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (a.isFinishing() || a.isDestroyed()) return;
                update.run();
                main.postDelayed(this, 1000L);
            }
        }, 1000L);
    }

    private interface ModePickCallback {
        void onPicked(int mode);
    }

    private static void showModePickerDialog(Activity a, String title, int currentMode, final ModePickCallback cb) {
        final CharSequence[] items = new CharSequence[]{
                "Off",
                "Direct (on phone \u2014 no server)",
                "Via bridge server"
        };
        new AlertDialog.Builder(a)
                .setTitle(title)
                .setSingleChoiceItems(items, currentMode, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        if (cb != null) cb.onPicked(which);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void showRcsPollDialog(final Activity a, final WaveIMessageHost host, final Runnable onDone) {
        final int[] values = new int[]{60, 120, 300, 600};
        final CharSequence[] labels = new CharSequence[]{
                "1 minute (fastest wakeups)",
                "2 minutes (balanced)",
                "5 minutes (battery saver)",
                "10 minutes (max battery)"
        };
        int cur = host.config().getRcsSleepPollSecs();
        int checked = 1;
        for (int i = 0; i < values.length; i++) {
            if (values[i] == cur) {
                checked = i;
                break;
            }
        }
        new AlertDialog.Builder(a)
                .setTitle("RCS sleep poll interval")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        d.dismiss();
                        host.config().setRcsSleepPollSecs(values[which]);
                        host.startOrRestart();
                        if (onDone != null) onDone.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void showDirectRelayDialog(final Activity a, final WaveIMessageHost host, final Runnable onDone) {
        final WaveIMessageConfig cfg = host.config();
        float den = a.getResources().getDisplayMetrics().density;
        int pad = Math.round(14 * den);
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, pad / 2);

        TextView hint = new TextView(a);
        hint.setText("Apple iMessage requires a Mac/iPhone validation relay host (e.g. relay.example.com:443).");
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        box.addView(hint);

        final EditText hostEt = new EditText(a);
        hostEt.setHint("relay.example.com:443");
        hostEt.setSingleLine(true);
        hostEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        hostEt.setText(cfg.getDirectRelayHost());
        box.addView(hostEt);

        final EditText codeEt = new EditText(a);
        codeEt.setHint("Relay code (optional)");
        codeEt.setSingleLine(true);
        codeEt.setText(cfg.getDirectRelayCode());
        box.addView(codeEt);

        new AlertDialog.Builder(a)
                .setTitle("Direct iMessage relay")
                .setView(box)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        cfg.setDirectRelayHost(hostEt.getText().toString().trim());
                        cfg.setDirectRelayCode(codeEt.getText().toString().trim());
                        if (cfg.isIMessageDirect()) host.startOrRestart();
                        if (onDone != null) onDone.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void showBootstrapUrlDialog(final Activity a, final WaveIMessageConfig cfg, final Runnable onDone) {
        float den = a.getResources().getDisplayMetrics().density;
        int pad = Math.round(14 * den);
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, pad / 2);

        TextView hint = new TextView(a);
        hint.setText("Optional HTTPS base URL hosting gsf.apk, gms.apk & bugle_bootstrap.apk (SHA-256 verified) when no bridge server is paired.");
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        box.addView(hint);

        final EditText urlEt = new EditText(a);
        urlEt.setHint("https://example.com/rcs-bootstrap");
        urlEt.setSingleLine(true);
        urlEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        urlEt.setText(cfg.getBootstrapBaseUrl());
        box.addView(urlEt);

        new AlertDialog.Builder(a)
                .setTitle("RCS bootstrap URL")
                .setView(box)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        cfg.setBootstrapBaseUrl(urlEt.getText().toString().trim());
                        if (onDone != null) onDone.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void launchSubScreen(Activity a, String msgType, boolean finishCurrent) {
        Intent i = new Intent().setClassName(a.getPackageName(), HOST_ACTIVITY)
                .putExtra("msg_type", msgType);
        a.startActivity(i);
        if (finishCurrent) a.finish();
    }

    private static void showRcsDetailsDialog(final PreferenceActivity a, final WaveIMessageHost host,
                                             final Runnable onUpdated) {
        float den = a.getResources().getDisplayMetrics().density;
        int padH = Math.round(16 * den);

        ScrollView sv = new ScrollView(a);
        LinearLayout body = new LinearLayout(a);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(padH, Math.round(4 * den), padH, Math.round(4 * den));

        addDetailRow(a, body, "Status", host.formatRcsStatusSummary());
        String num = host.getRcsMsisdn();
        addDetailRow(a, body, "Number", TextUtils.isEmpty(num) ? "-" : num);
        String method = WaveRcsAcsClient.getLastMethod(a);
        addDetailRow(a, body, "Renewal mode",
                "https".equals(method) ? "Automatic HTTPS (verified)" : "Automatic HTTPS (no Play Services)");
        String lastErr = WaveRcsAcsClient.getLastError(a);
        if (!TextUtils.isEmpty(lastErr)) {
            addDetailRow(a, body, "Last error", lastErr);
        }
        sv.addView(body);

        new AlertDialog.Builder(a)
                .setTitle("RCS details")
                .setView(sv)
                .setPositiveButton("Close", null)
                .setNeutralButton("Re-run setup", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        launchSubScreen(a, MSG_TYPE_RCS_WIZARD, true);
                    }
                })
                .show();
    }

    private static void showConnectionDetailsDialog(final Activity a, final WaveIMessageHost host) {
        WaveIMessageConfig cfg = host.config();
        float den = a.getResources().getDisplayMetrics().density;
        int padH = Math.round(16 * den);

        ScrollView sv = new ScrollView(a);
        LinearLayout body = new LinearLayout(a);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(padH, Math.round(4 * den), padH, Math.round(4 * den));

        addDetailRow(a, body, "Server", cfg.getHost() + ":" + cfg.getPort());
        addDetailRow(a, body, "Connection", host.formatStatusSummary());
        addDetailRow(a, body, "iMessage renewal", host.formatRenewalSummary());
        addDetailRow(a, body, "RCS", host.formatRcsStatusSummary());
        String net = TextUtils.isEmpty(host.getActiveNetworkKey()) ? "-" : host.getActiveNetworkKey();
        addDetailRow(a, body, "Network", net);
        addDetailRow(a, body, "Queued outbox", String.valueOf(host.getOutboxSize()));
        sv.addView(body);

        AlertDialog.Builder b = new AlertDialog.Builder(a)
                .setTitle("Connection details")
                .setView(sv)
                .setPositiveButton("Close", null);
        if (cfg.isEnabled()) {
            b.setNeutralButton("Optimize", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface d, int w) {
                    host.triggerProbeNow();
                    Toast.makeText(a, "Keepalive optimization started", Toast.LENGTH_SHORT).show();
                }
            });
        }
        b.show();
    }

    private static void addDetailRow(Activity a, LinearLayout parent, String label, String value) {
        float den = a.getResources().getDisplayMetrics().density;
        TextView lbl = new TextView(a);
        lbl.setText(label);
        lbl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        lbl.setTextColor(0xFF8E8E93);
        lbl.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        parent.addView(lbl);

        TextView val = new TextView(a);
        val.setText(value);
        val.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        val.setTextColor(0xFF1C1C1E);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = Math.round(4 * den);
        parent.addView(val, lp);
    }

    // =========================================================================================
    // Shared compact 240x320 D-pad friendly wizard UI helpers
    // =========================================================================================

    private static class BaseWizardUi {
        final PreferenceActivity activity;
        final Handler main = new Handler(Looper.getMainLooper());

        BaseWizardUi(PreferenceActivity activity) {
            this.activity = activity;
        }

        LinearLayout createPageLayout(String stepLabel, String heading) {
            LinearLayout col = new LinearLayout(activity);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setPadding(dp(10), dp(8), dp(10), dp(12));

            TextView stepView = new TextView(activity);
            stepView.setText(stepLabel.toUpperCase());
            stepView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            stepView.setTextColor(Color.parseColor("#0066CC"));
            stepView.setTypeface(Typeface.DEFAULT_BOLD);
            col.addView(stepView);

            TextView titleView = new TextView(activity);
            titleView.setText(heading);
            titleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
            titleView.setTextColor(Color.parseColor("#111111"));
            titleView.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tlp.topMargin = dp(2);
            tlp.bottomMargin = dp(6);
            col.addView(titleView, tlp);

            return col;
        }

        TextView addBody(LinearLayout parent, String text) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.2f);
            tv.setTextColor(Color.parseColor("#333333"));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(6);
            parent.addView(tv, lp);
            return tv;
        }

        void addInfoCard(LinearLayout parent, String heading, String body, int bgColor, int headingColor) {
            LinearLayout card = new LinearLayout(activity);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(8), dp(6), dp(8), dp(6));

            GradientDrawable bg = new GradientDrawable();
            bg.setColor(bgColor);
            bg.setCornerRadius(dp(8));
            card.setBackground(bg);

            TextView h = new TextView(activity);
            h.setText(heading);
            h.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.2f);
            h.setTextColor(headingColor);
            h.setTypeface(Typeface.DEFAULT_BOLD);
            card.addView(h);

            TextView b = new TextView(activity);
            b.setText(body);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            b.setTextColor(Color.parseColor("#222222"));
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.topMargin = dp(2);
            card.addView(b, blp);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(6);
            parent.addView(card, lp);
        }

        void addSuccess(LinearLayout parent, String text) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            tv.setTextColor(Color.parseColor("#1E7B34"));
            tv.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(6);
            parent.addView(tv, lp);
        }

        void addError(LinearLayout parent, String text) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            tv.setTextColor(Color.parseColor("#B3261E"));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(6);
            parent.addView(tv, lp);
        }

        void addFieldLabel(LinearLayout parent, String text) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tv.setTextColor(0xFF636366);
            tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(3);
            parent.addView(tv, lp);
        }

        EditText addEditField(LinearLayout parent, String hint, String initial, int inputType) {
            EditText et = new EditText(activity);
            et.setHint(hint);
            et.setHintTextColor(0xFF8E8E93);
            et.setTextColor(0xFF1C1C1E);
            if (!TextUtils.isEmpty(initial)) {
                et.setText(initial);
                et.setSelection(initial.length());
            }
            et.setInputType(inputType);
            et.setSingleLine(true);
            et.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            et.setPadding(dp(10), dp(7), dp(10), dp(7));
            et.setFocusable(true);
            et.setFocusableInTouchMode(true);

            GradientDrawable foc = new GradientDrawable();
            foc.setColor(Color.WHITE);
            foc.setCornerRadius(dp(10));
            foc.setStroke(dp(2), 0xFF007AFF);
            GradientDrawable idle = new GradientDrawable();
            idle.setColor(0xFFF7F7F9);
            idle.setCornerRadius(dp(10));
            idle.setStroke(1, 0xFFD1D1D6);
            StateListDrawable bg = new StateListDrawable();
            bg.addState(new int[]{android.R.attr.state_focused}, foc);
            bg.addState(new int[]{}, idle);
            et.setBackground(bg);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(9);
            parent.addView(et, lp);
            return et;
        }

        void addSpinner(LinearLayout parent) {
            ProgressBar pb = new ProgressBar(activity);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.gravity = Gravity.CENTER_HORIZONTAL;
            lp.topMargin = dp(6);
            lp.bottomMargin = dp(6);
            parent.addView(pb, lp);
        }

        Button addPrimaryButton(LinearLayout parent, String label, View.OnClickListener onClick) {
            Button b = new Button(activity);
            b.setText(label);
            b.setAllCaps(false);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            b.setTextColor(Color.WHITE);
            b.setMinHeight(dp(36));
            b.setMinimumHeight(dp(36));
            b.setPadding(dp(12), dp(6), dp(12), dp(6));
            b.setFocusable(true);
            b.setOnClickListener(onClick);

            GradientDrawable foc = new GradientDrawable();
            foc.setColor(0xFF0062CC);
            foc.setCornerRadius(dp(12));
            foc.setStroke(dp(2), 0xFF1C1C1E);
            GradientDrawable norm = new GradientDrawable();
            norm.setColor(0xFF007AFF);
            norm.setCornerRadius(dp(12));
            StateListDrawable bg = new StateListDrawable();
            bg.addState(new int[]{android.R.attr.state_focused}, foc);
            bg.addState(new int[]{android.R.attr.state_pressed}, foc);
            bg.addState(new int[]{}, norm);
            b.setBackground(bg);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(4);
            parent.addView(b, lp);
            return b;
        }

        Button addSecondaryButton(LinearLayout parent, String label, View.OnClickListener onClick) {
            Button b = new Button(activity);
            b.setText(label);
            b.setAllCaps(false);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            b.setTextColor(0xFF3A3A3C);
            b.setMinHeight(dp(34));
            b.setMinimumHeight(dp(34));
            b.setPadding(dp(12), dp(6), dp(12), dp(6));
            b.setFocusable(true);
            b.setOnClickListener(onClick);

            GradientDrawable foc = new GradientDrawable();
            foc.setColor(0xFFE5E5EA);
            foc.setCornerRadius(dp(12));
            foc.setStroke(dp(2), 0xFF007AFF);
            GradientDrawable norm = new GradientDrawable();
            norm.setColor(0xFFF2F2F7);
            norm.setCornerRadius(dp(12));
            StateListDrawable bg = new StateListDrawable();
            bg.addState(new int[]{android.R.attr.state_focused}, foc);
            bg.addState(new int[]{android.R.attr.state_pressed}, foc);
            bg.addState(new int[]{}, norm);
            b.setBackground(bg);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(6);
            parent.addView(b, lp);
            return b;
        }

        void setPage(LinearLayout content, final View initialFocus) {
            FrameLayout container = new FrameLayout(activity);
            container.setBackgroundColor(Color.WHITE);

            // PreferenceActivity extends ListActivity, which requires a view with id android.R.id.list.
            ListView hiddenList = new ListView(activity);
            hiddenList.setId(android.R.id.list);
            hiddenList.setVisibility(View.GONE);
            hiddenList.setFocusable(false);
            container.addView(hiddenList, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            ScrollView sv = new ScrollView(activity);
            sv.setFillViewport(true);
            sv.setBackgroundColor(Color.WHITE);
            sv.addView(content, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            container.addView(sv, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            activity.setContentView(container);
            if (initialFocus != null) {
                initialFocus.post(new Runnable() {
                    @Override
                    public void run() {
                        initialFocus.requestFocus();
                    }
                });
            }
        }

        void openModernMessagingAndFinish() {
            launchSubScreen(activity, MSG_TYPE_SETTINGS, true);
        }

        int dp(int v) {
            return Math.round(v * activity.getResources().getDisplayMetrics().density);
        }

        boolean isGone() {
            return activity.isFinishing() || activity.isDestroyed();
        }
    }

    // =========================================================================================
    // RCS Setup Wizard (Privacy Notice -> Background Provisioning -> Removal & Done)
    // =========================================================================================

    private static final class RcsWizardController extends BaseWizardUi implements BackHandler {
        // Android 8.1 Material on the 240x320 screen, as in sonim-rcs/mockups/rcs_privacy_notice.html
        // and rcs_setup_progress.html: no app bar, centered page, borderless buttons in a bottom bar.
        private static final int ACCENT = 0xFF0288D1;
        private static final int TEXT_PRIMARY = 0xFF212121;
        private static final int TEXT_BODY = 0xFF424242;
        private static final int TEXT_SECONDARY = 0xFF757575;
        private static final int TEXT_DISABLED = 0xFF9E9E9E;
        private static final int DIVIDER = 0xFFE0E0E0;

        private static final String[] PRIVACY_NOTICE = {
                "To complete RCS registration, sandboxed Google Play Services will be temporarily installed"
                        + " and removed upon setup completion.",
                "During setup, the service will be granted access to the device's phone number, carrier,"
                        + " SIM/device identifiers, phone model, and Android version (used for RCS attestation"
                        + " token generation). It will also be granted temporary access to send and receive"
                        + " verification codes from Google.",
                "Access is strictly limited to the identifiers listed above, the service will have no access"
                        + " to user content including messages, contacts, media, or hardware sensors.",
                "After setup, Google Play Services will be uninstalled and future RCS re-registration will be"
                        + " handled directly over HTTPS.",
        };

        /** One row per WaveRcsProvisioner step (1..TOTAL_STEPS). */
        private static final String[] STEP_LABELS = {
                "Check device and SIM",
                "Install Google Play Services",
                "Register with Google Jibe",
                "Verify HTTPS renewal",
                "Uninstall Google Play Services",
                "Connect to RCS",
        };
        private static final int CLEANUP_ROW = 4; // "Uninstall Google Play Services"
        private static final int ROW_PENDING = 0;
        private static final int ROW_ACTIVE = 1;
        private static final int ROW_DONE = 2;
        private static final int ROW_STOPPED = 3;

        private final WaveIMessageHost host;
        private int step = 1; // 1=privacy notice, 2=provisioning, 3=done/error
        private WaveRcsProvisioner activeProvisioner;
        private boolean busy = false;
        private boolean cancelRequested = false;
        private boolean cleaningUp = false;
        private final int[] rows = new int[STEP_LABELS.length];

        RcsWizardController(PreferenceActivity activity, WaveIMessageHost host) {
            super(activity);
            this.host = host;
        }

        void start() {
            activity.setTitle(RCS_WIZARD_TITLE);
            ActionBar ab = activity.getActionBar();
            if (ab != null) ab.hide();
            showPrivacyNotice();
        }

        @Override
        public boolean handleBack() {
            if (busy) {
                confirmStop();
                return true;
            }
            openModernMessagingAndFinish();
            return true;
        }

        // ---- Privacy notice ------------------------------------------------------------------

        private void showPrivacyNotice() {
            step = 1;
            cancelRequested = false;
            cleaningUp = false;
            LinearLayout col = column(16, 16, 16, 12);
            addIcon(col, WaveSvgIcon.WARNING, 40, 6);
            addHeading(col, "Privacy notice", 10);
            for (int i = 0; i < PRIVACY_NOTICE.length; i++) {
                addParagraph(col, PRIVACY_NOTICE[i], TEXT_BODY, i < PRIVACY_NOTICE.length - 1 ? 12 : 0);
            }
            LinearLayout bar = buttonBar();
            addBarButton(bar, "Cancel", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openModernMessagingAndFinish();
                }
            });
            addBarSpacer(bar);
            addBarButton(bar, "Continue", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startProvisioning();
                }
            });
            // The notice takes focus first, so the D-pad scrolls it before reaching the buttons.
            ScrollView sv = setScreen(col, bar);
            sv.setFocusable(true);
            requestFocusLater(sv);
        }

        // ---- Progress ------------------------------------------------------------------------

        private void startProvisioning() {
            step = 2;
            busy = true;
            cancelRequested = false;
            cleaningUp = false;
            setActiveRow(1);
            renderProgress();

            final WaveRcsProvisioner prov = new WaveRcsProvisioner(activity, host);
            activeProvisioner = prov;
            prov.start(new WaveRcsProvisioner.ProgressListener() {
                @Override
                public void onProgress(final int curStep, final int totalSteps,
                                       final String title, final String detail) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (isGone() || step != 2) return;
                            if (WaveRcsProvisioner.CLEANUP_TITLE.equals(title)) {
                                enterCleanup();
                            } else if (!cleaningUp) {
                                setActiveRow(curStep);
                            }
                            renderProgress();
                        }
                    });
                }

                @Override
                public void onComplete(final WaveRcsProvisioner.Result result) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            busy = false;
                            activeProvisioner = null;
                            if (isGone() || step != 2) return;
                            if (result == null || !result.ok) {
                                showResult(result);
                                return;
                            }
                            // Show every step ticked off for a moment before the result.
                            for (int i = 0; i < rows.length; i++) rows[i] = ROW_DONE;
                            renderProgress();
                            main.postDelayed(new Runnable() {
                                @Override
                                public void run() {
                                    if (!isGone() && step == 2) showResult(result);
                                }
                            }, 900L);
                        }
                    });
                }
            });
        }

        /** Back while setup runs: offer to stop it (the provisioner then removes what it installed). */
        private void confirmStop() {
            if (cancelRequested || cleaningUp || activeProvisioner == null) {
                Toast.makeText(activity, "Removing Google Play Services, please wait...", Toast.LENGTH_SHORT).show();
                return;
            }
            new AlertDialog.Builder(activity)
                    .setTitle("Stop RCS setup?")
                    .setMessage("Setup will stop and Google Play Services will be removed.")
                    .setNegativeButton("Keep going", null)
                    .setPositiveButton("Stop", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int w) {
                            WaveRcsProvisioner p = activeProvisioner;
                            if (p == null || isGone() || step != 2) return;
                            cancelRequested = true;
                            p.cancel();
                            enterCleanup();
                            renderProgress();
                        }
                    })
                    .show();
        }

        private void setActiveRow(int curStep) {
            for (int i = 0; i < rows.length; i++) {
                rows[i] = i < curStep - 1 ? ROW_DONE : (i == curStep - 1 ? ROW_ACTIVE : ROW_PENDING);
            }
        }

        /** Setup failed or was stopped: steps done stay ticked, the one running stops, removal runs. */
        private void enterCleanup() {
            if (cleaningUp) return;
            cleaningUp = true;
            for (int i = 0; i < rows.length; i++) {
                if (rows[i] == ROW_ACTIVE) rows[i] = ROW_STOPPED;
            }
            rows[CLEANUP_ROW] = ROW_ACTIVE;
        }

        private void renderProgress() {
            LinearLayout col = column(12, 14, 12, 0);
            addIcon(col, WaveSvgIcon.CHAT, 36, 4);
            addHeading(col, "Setting up RCS", 0);
            addParagraph(col, "Please don't turn off your device!", TEXT_SECONDARY, 12);

            LinearLayout list = new LinearLayout(activity);
            list.setOrientation(LinearLayout.VERTICAL);
            list.setPadding(dp(4), 0, dp(4), 0);
            for (int i = 0; i < STEP_LABELS.length; i++) {
                list.addView(stepRow(STEP_LABELS[i], rows[i]), new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, dp(28)));
            }
            col.addView(list, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            setScreen(col, null);
        }

        private View stepRow(String label, int state) {
            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);

            FrameLayout mark = new FrameLayout(activity);
            if (state == ROW_PENDING) {
                View dot = new View(activity);
                GradientDrawable d = new GradientDrawable();
                d.setShape(GradientDrawable.OVAL);
                d.setColor(TEXT_DISABLED);
                dot.setBackground(d);
                mark.addView(dot, new FrameLayout.LayoutParams(dp(5), dp(5), Gravity.CENTER));
            } else {
                String path = state == ROW_DONE ? WaveSvgIcon.CHECK
                        : (state == ROW_ACTIVE ? WaveSvgIcon.SYNC : WaveSvgIcon.CLOSE);
                ImageView icon = new ImageView(activity);
                icon.setImageDrawable(new WaveSvgIcon(path, state == ROW_STOPPED ? TEXT_DISABLED : ACCENT, dp(20)));
                mark.addView(icon, new FrameLayout.LayoutParams(dp(20), dp(20), Gravity.CENTER));
                if (state == ROW_ACTIVE) {
                    RotateAnimation spin = new RotateAnimation(0f, -360f,
                            Animation.RELATIVE_TO_SELF, 0.5f, Animation.RELATIVE_TO_SELF, 0.5f);
                    spin.setDuration(1200L);
                    spin.setRepeatCount(Animation.INFINITE);
                    spin.setInterpolator(new LinearInterpolator());
                    icon.startAnimation(spin);
                }
            }
            row.addView(mark, new LinearLayout.LayoutParams(dp(20), dp(20)));

            TextView tv = new TextView(activity);
            tv.setText(label);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            tv.setSingleLine(true);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            tv.setTextColor(state == ROW_ACTIVE ? TEXT_PRIMARY
                    : (state == ROW_DONE ? TEXT_BODY : TEXT_DISABLED));
            if (state == ROW_ACTIVE) tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            lp.leftMargin = dp(10);
            row.addView(tv, lp);
            return row;
        }

        // ---- Result --------------------------------------------------------------------------

        private void showResult(WaveRcsProvisioner.Result r) {
            step = 3;
            LinearLayout col = column(16, 16, 16, 12);
            LinearLayout bar = buttonBar();
            View focus;
            if (r != null && r.ok) {
                addIcon(col, WaveSvgIcon.CHECK_CIRCLE, 40, 6);
                addHeading(col, "RCS is ready", 10);
                if (!TextUtils.isEmpty(r.msisdn)) addParagraph(col, r.msisdn, TEXT_PRIMARY, 12);

                WaveIMessageConfig cfg = host.config();
                boolean needsPairing = !cfg.isRcsDirect() && !cfg.isServerPaired();
                String connection;
                if (cfg.isRcsDirect()) {
                    connection = r.serverConnected
                            ? "RCS is connected directly on your phone. Messages to RCS contacts will go over RCS."
                            : "RCS will connect directly on your phone as soon as it is online.";
                } else if (needsPairing) {
                    connection = "Pair your bridge server next (or switch RCS mode to Direct) to start sending"
                            + " and receiving RCS.";
                } else {
                    connection = r.serverConnected
                            ? "RCS is connected on your server. Messages to RCS contacts will go over RCS."
                            : "Credentials were sent to your server. RCS will connect as soon as the server is"
                                    + " online.";
                }
                addParagraph(col, connection, TEXT_BODY, 12);
                addParagraph(col, (r.googleRemoved ? "Google Play Services was uninstalled. " : "")
                        + (r.httpsVerified ? "HTTPS renewal is verified." : "HTTPS renewal is on."), TEXT_BODY, 0);

                if (needsPairing) {
                    focus = addBarButton(bar, "Pair server", new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            launchSubScreen(activity, MSG_TYPE_WIZARD, true);
                        }
                    });
                    addBarSpacer(bar);
                    addBarButton(bar, "Done", finishListener());
                } else {
                    addBarSpacer(bar);
                    focus = addBarButton(bar, "Done", finishListener());
                }
            } else {
                boolean stopped = cancelRequested;
                addIcon(col, WaveSvgIcon.WARNING, 40, 6);
                addHeading(col, stopped ? "Setup stopped" : "Setup failed", 10);
                if (!stopped) {
                    String msg = (r != null && !TextUtils.isEmpty(r.error)) ? r.error : "Could not complete RCS setup.";
                    addParagraph(col, msg, TEXT_BODY, 12);
                }
                addParagraph(col, r != null && r.googleRemoved
                        ? "Google Play Services was uninstalled and Messages was restored."
                        : "Google Play Services could not be fully removed.", TEXT_BODY, 0);
                addBarButton(bar, "Close", finishListener());
                addBarSpacer(bar);
                focus = addBarButton(bar, "Try again", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        showPrivacyNotice();
                    }
                });
            }
            setScreen(col, bar);
            requestFocusLater(focus);
        }

        private View.OnClickListener finishListener() {
            return new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openModernMessagingAndFinish();
                }
            };
        }

        // ---- Mockup-style building blocks ----------------------------------------------------

        private LinearLayout column(int left, int top, int right, int bottom) {
            LinearLayout col = new LinearLayout(activity);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setGravity(Gravity.CENTER_HORIZONTAL);
            col.setPadding(dp(left), dp(top), dp(right), dp(bottom));
            return col;
        }

        private void addIcon(LinearLayout parent, String path, int sizeDp, int bottomDp) {
            ImageView iv = new ImageView(activity);
            iv.setImageDrawable(new WaveSvgIcon(path, ACCENT, dp(sizeDp)));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(sizeDp), dp(sizeDp));
            lp.gravity = Gravity.CENTER_HORIZONTAL;
            lp.bottomMargin = dp(bottomDp);
            parent.addView(iv, lp);
        }

        private void addHeading(LinearLayout parent, String text, int bottomDp) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f);
            tv.setTextColor(TEXT_PRIMARY);
            tv.setGravity(Gravity.CENTER_HORIZONTAL);
            setLineHeight(tv, 26);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(bottomDp);
            parent.addView(tv, lp);
        }

        private void addParagraph(LinearLayout parent, String text, int color, int bottomDp) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            tv.setTextColor(color);
            tv.setGravity(Gravity.CENTER_HORIZONTAL);
            setLineHeight(tv, 18);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(bottomDp);
            parent.addView(tv, lp);
        }

        /** TextView.setLineHeight is API 28: add the difference as line spacing instead. */
        private void setLineHeight(TextView tv, int lineDp) {
            int natural = tv.getPaint().getFontMetricsInt(null);
            tv.setLineSpacing(Math.max(0, dp(lineDp) - natural), 1f);
        }

        private LinearLayout buttonBar() {
            LinearLayout bar = new LinearLayout(activity);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setPadding(dp(4), 0, dp(4), 0);
            return bar;
        }

        private void addBarSpacer(LinearLayout bar) {
            bar.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1f));
        }

        /** Borderless Material button: accent caps text, grey highlight when focused or pressed. */
        private Button addBarButton(LinearLayout bar, String label, View.OnClickListener onClick) {
            Button b = new Button(activity);
            b.setText(label);
            b.setAllCaps(true);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
            b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            b.setLetterSpacing(0.036f);
            b.setTextColor(ACCENT);
            b.setGravity(Gravity.CENTER);
            b.setMinWidth(dp(64));
            b.setMinimumWidth(dp(64));
            b.setMinHeight(0);
            b.setMinimumHeight(0);
            b.setPadding(dp(8), 0, dp(8), 0);
            b.setStateListAnimator(null);
            b.setFocusable(true);
            b.setOnClickListener(onClick);

            GradientDrawable hl = new GradientDrawable();
            hl.setColor(0x1F000000);
            hl.setCornerRadius(dp(2));
            StateListDrawable bg = new StateListDrawable();
            bg.addState(new int[]{android.R.attr.state_focused}, hl);
            bg.addState(new int[]{android.R.attr.state_pressed}, hl);
            bg.addState(new int[]{}, new GradientDrawable());
            b.setBackground(bg);

            bar.addView(b, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(36)));
            return b;
        }

        /** A white page: {@code content} scrolls above an optional 48dp button bar. */
        private ScrollView setScreen(LinearLayout content, LinearLayout bar) {
            FrameLayout container = new FrameLayout(activity);
            container.setBackgroundColor(Color.WHITE);

            // PreferenceActivity extends ListActivity, which requires a view with id android.R.id.list.
            ListView hiddenList = new ListView(activity);
            hiddenList.setId(android.R.id.list);
            hiddenList.setVisibility(View.GONE);
            hiddenList.setFocusable(false);
            container.addView(hiddenList, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            LinearLayout page = new LinearLayout(activity);
            page.setOrientation(LinearLayout.VERTICAL);
            ScrollView sv = new ScrollView(activity);
            sv.setFillViewport(true);
            sv.addView(content, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            page.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            if (bar != null) {
                View divider = new View(activity);
                divider.setBackgroundColor(DIVIDER);
                page.addView(divider, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 1));
                page.addView(bar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(48)));
            }
            container.addView(page, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            activity.setContentView(container);
            return sv;
        }

        private void requestFocusLater(final View v) {
            if (v == null) return;
            v.post(new Runnable() {
                @Override
                public void run() {
                    v.requestFocus();
                }
            });
        }
    }

    // =========================================================================================
    // Server Pairing + iMessage Setup Wizard
    // =========================================================================================

    private static final class WizardController extends BaseWizardUi implements BackHandler {
        private final WaveIMessageHost host;
        private final WaveIMessageConfig cfg;

        private int step = 1; // 1=pair form, 2=setup progress
        private boolean busy = false;
        private String inputServer;
        private String inputCode;
        private String errorText;
        private String shownKey;

        WizardController(PreferenceActivity activity, WaveIMessageHost host) {
            super(activity);
            this.host = host;
            this.cfg = host.config();
            if (cfg.isConfigured()) this.inputServer = cfg.getServerUrl();
        }

        void start() {
            activity.setTitle(WIZARD_TITLE);
            showPairForm();
        }

        @Override
        public boolean handleBack() {
            if (busy) return true;
            openModernMessagingAndFinish();
            return true;
        }

        // --- Step 1: server address + pairing code ---
        private void showPairForm() {
            step = 1;
            LinearLayout root = createPageLayout("Step 1 of 2", "Pair with your server");
            addBody(root, "Run imsg-server pair on your server, then enter the code below.");

            addFieldLabel(root, "Server");
            final EditText serverField = addEditField(root, "imsg.example.com", inputServer,
                    InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
            addFieldLabel(root, "Pairing code");
            final EditText codeField = addEditField(root, "6-digit code", inputCode,
                    InputType.TYPE_CLASS_NUMBER);

            if (!TextUtils.isEmpty(errorText)) addError(root, errorText);

            addPrimaryButton(root, "Pair", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    inputServer = serverField.getText().toString().trim();
                    inputCode = codeField.getText().toString().trim();
                    WaveIMessageConfig.ServerAddress addr = WaveIMessageConfig.parseServerInput(inputServer);
                    if (addr == null) {
                        errorText = "Enter the server name, e.g. imsg.example.com";
                        showPairForm();
                        return;
                    }
                    if (TlsHelper.digitsOnly(inputCode).length() < 6) {
                        errorText = "Enter the code shown by imsg-server pair";
                        showPairForm();
                        return;
                    }
                    errorText = null;
                    pair(addr.host, addr.port, inputCode);
                }
            });
            addSecondaryButton(root, "Cancel", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openModernMessagingAndFinish();
                }
            });
            setPage(root, TextUtils.isEmpty(inputServer) ? serverField : codeField);
        }

        private void pair(final String h, final int p, final String code) {
            busy = true;
            LinearLayout loading = createPageLayout("Step 1 of 2", "Pairing");
            addBody(loading, "Connecting to " + (p == 443 ? h : h + ":" + p) + "...");
            addSpinner(loading);
            setPage(loading, null);

            new Thread(new Runnable() {
                @Override
                public void run() {
                    String err = null;
                    try {
                        TlsHelper.PairResult r = TlsHelper.pair(h, p, code, 15_000);
                        cfg.savePairing(h, p, r.clientId, r.tokenHex);
                        host.startOrRestart();
                    } catch (Exception e) {
                        String m = e.getMessage();
                        err = TextUtils.isEmpty(m) ? e.getClass().getSimpleName() : m;
                    }
                    final String error = err;
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (isGone()) return;
                            busy = false;
                            if (error != null) {
                                errorText = "Pairing failed: " + error;
                                inputCode = "";
                                showPairForm();
                            } else {
                                showSetup();
                            }
                        }
                    });
                }
            }, "wave-imsg-pair").start();
        }

        // --- Step 2: phone-number setup, driven by the server ---
        private void showSetup() {
            step = 2;
            shownKey = null;
            renderSetup();
            main.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (isGone() || step != 2) return;
                    renderSetup();
                    main.postDelayed(this, 1000L);
                }
            }, 1000L);
        }

        private void renderSetup() {
            boolean connected = host.getStatus() == PushClient.Status.CONNECTED;
            int state = host.getSetupState();
            String detail = host.getSetupDetail();
            String key = connected + "/" + state + "/" + detail;
            if (key.equals(shownKey)) return;
            shownKey = key;

            LinearLayout root;
            View focus = null;
            if (state == Body.SETUP_READY) {
                root = createPageLayout("All set", "Server is ready");
                addSuccess(root, TextUtils.isEmpty(detail) ? cfg.formatHandlesSummary() : detail);
                addBody(root, "You can now use iMessage and set up RCS in Modern messaging.");
                focus = addPrimaryButton(root, "Done", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openModernMessagingAndFinish();
                    }
                });
            } else if (state == Body.SETUP_FAILED) {
                root = createPageLayout("Step 2 of 2", "Setup failed");
                addError(root, TextUtils.isEmpty(detail) ? "Registration failed." : detail);
                focus = addPrimaryButton(root, "Try again", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        host.sendSimInfo();
                        shownKey = null;
                        renderSetup();
                    }
                });
                addSecondaryButton(root, "Close", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openModernMessagingAndFinish();
                    }
                });
            } else {
                root = createPageLayout("Step 2 of 2", "Setting up your number");
                String msg = !connected ? "Connecting to your server..."
                        : (TextUtils.isEmpty(detail) ? "Waiting for the server..." : detail);
                addBody(root, msg);
                addSpinner(root);
                addBody(root, "This can take a minute. You can leave this screen.");
                addSecondaryButton(root, "Back to Modern messaging", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openModernMessagingAndFinish();
                    }
                });
            }
            setPage(root, focus);
        }
    }
}
