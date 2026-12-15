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
import android.content.res.ColorStateList;
import android.os.SystemClock;
import android.text.InputFilter;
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
import android.view.WindowManager;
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

import com.android.mms.wave.WaveMmConfig;
import com.android.mms.wave.WaveMmHost;
import com.android.mms.wave.WaveLocalCore;
import com.android.mms.wave.WaveRcsAcsClient;
import com.android.mms.wave.WaveRcsCredSync;
import com.android.mms.wave.WaveRcsProvisioner;
import com.android.mms.wave.mm.Body;
import com.android.mms.wave.mm.TlsHelper;

/**
 * FEAT(imessage, rcs): Unified "Modern messaging" settings hub + iMessage & RCS Setup Wizards.
 *
 * Hosted inside stock MessagingReportsPreferenceActivity (manifest cannot change) using msg_type
 * extras:
 *   - "wave_modern_messaging" (and legacy alias "wave_imessage"): unified Modern messaging hub
 *     for setting up and managing both iMessage and RCS.
 *   - "wave_bridge_pair": bridge server pairing.
 *   - "wave_imessage_wizard": iMessage phone-number setup.
 *   - "wave_rcs_wizard": privacy-first background RCS setup wizard (temporary sandboxed GMS ->
 *     background provisioning -> uninstall GMS -> pure-HTTPS auto-renewal).
 */
public final class WaveMmSettings {
    private static final String TAG = "WaveMm";
    public static final String MSG_TYPE_SETTINGS = "wave_modern_messaging";
    public static final String MSG_TYPE_LEGACY = "wave_imessage";
    public static final String MSG_TYPE_WIZARD = "wave_imessage_wizard";
    public static final String MSG_TYPE_RCS_WIZARD = "wave_rcs_wizard";

    private static final String HOST_ACTIVITY = "com.android.mms.ui.MessagingReportsPreferenceActivity";
    private static final String TITLE = "Modern messaging";
    private static final String MSG_TYPE_PAIR = "wave_bridge_pair";
    private static final String RCS_WIZARD_TITLE = "RCS setup";

    private WaveMmSettings() {}

    /** Hooked in MessagingPreferenceActivity.loadPrefs — placed right at the top of Settings. */
    public static void addEntry(final PreferenceActivity a, PreferenceCategory advanced) {
        try {
            PreferenceScreen root = a.getPreferenceScreen();
            if (root == null && advanced == null) return;
            Preference p = new Preference(a);
            p.setKey("wave_imessage_settings");
            p.setTitle(TITLE);
            p.setSummary(WaveMmHost.get(a).formatModernMessagingSummary());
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
                p.setSummary(WaveMmHost.get(a).formatModernMessagingSummary());
            }
        } catch (Throwable ignored) {
        }
    }

    /** Hooked in MessagingReportsPreferenceActivity.onCreate after createResource(). */
    public static void onCreate(PreferenceActivity a, String msgType) {
        if (!MSG_TYPE_SETTINGS.equals(msgType)
                && !MSG_TYPE_LEGACY.equals(msgType)
                && !MSG_TYPE_PAIR.equals(msgType)
                && !MSG_TYPE_WIZARD.equals(msgType)
                && !MSG_TYPE_RCS_WIZARD.equals(msgType)) {
            return;
        }
        try {
            WaveMmHost host = WaveMmHost.get(a);
            BaseSetupUi setup;
            if (MSG_TYPE_PAIR.equals(msgType)) {
                setup = new PairController(a, host);
            } else if (MSG_TYPE_WIZARD.equals(msgType)) {
                setup = new IMessageSetupController(a, host);
            } else if (MSG_TYPE_RCS_WIZARD.equals(msgType)) {
                setup = new RcsWizardController(a, host);
            } else {
                buildModernMessagingScreen(a, host);
                return;
            }
            // Keep the controller alive with this Activity, without retaining destroyed Activities.
            a.getWindow().getDecorView().setTag(setup);
            setup.start();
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
        Object setup = a.getWindow().getDecorView().getTag();
        return setup instanceof BaseSetupUi && ((BaseSetupUi) setup).handleBack();
    }

    // =========================================================================================
    // Unified "Modern messaging" Settings Screen (iMessage + RCS)
    // =========================================================================================

    public static void onResume(PreferenceActivity a, String msgType) {
        if (!MSG_TYPE_SETTINGS.equals(msgType) && !MSG_TYPE_LEGACY.equals(msgType)) return;
        WaveMmHost host = WaveMmHost.get(a);
        PreferenceScreen screen = a.getPreferenceScreen();
        if (screen != null && !hubState(a, host).equals(screen.getKey())) {
            buildModernMessagingScreen(a, host);
        }
    }

    private static String hubState(Activity a, WaveMmHost host) {
        return "modern_messaging/" + host.config().isServerPaired() + "/" + host.isIMessageConfigured()
                + "/" + hasRcsSetup(a);
    }

    private static boolean hasRcsSetup(Activity a) {
        return WaveRcsAcsClient.isConfigured(a) && WaveRcsAcsClient.isEnabled(a);
    }

    private static void buildModernMessagingScreen(final PreferenceActivity a, final WaveMmHost host) {
        a.setTitle(TITLE);
        final WaveMmConfig cfg = host.config();
        PreferenceScreen screen = a.getPreferenceManager().createPreferenceScreen(a);
        screen.setKey(hubState(a, host));
        ListView list = a.getListView();
        int firstVisible = a.getPreferenceScreen() == null ? -1 : list.getFirstVisiblePosition();
        int selected = list.getSelectedItemPosition();
        Object item = list.getSelectedItem();
        String selectedKey = item instanceof Preference ? ((Preference) item).getKey() : null;
        a.setPreferenceScreen(screen);

        final boolean serverPaired = cfg.isServerPaired();
        final boolean rcsConfigured = hasRcsSetup(a);
        final int imMode = cfg.getIMessageMode();
        final int rcsMode = cfg.getRcsMode();

        // --- iMessage section ---
        PreferenceCategory imCat = new PreferenceCategory(a);
        imCat.setTitle("iMessage");
        screen.addPreference(imCat);

        final Preference imModePref = new Preference(a);
        imModePref.setKey("im_mode");
        imModePref.setPersistent(false);
        imModePref.setTitle("iMessage mode");
        imModePref.setSummary(WaveMmConfig.modeLabel(imMode));
        imCat.addPreference(imModePref);

        final Preference directRelayPref;
        if (imMode == WaveMmConfig.MODE_DIRECT) {
            directRelayPref = new Preference(a);
            directRelayPref.setPersistent(false);
            directRelayPref.setKey("im_relay");
            directRelayPref.setTitle("Validation relay");
            String rh = cfg.getDirectRelayHost();
            directRelayPref.setSummary(TextUtils.isEmpty(rh)
                    ? "Not set"
                    : rh);
            imCat.addPreference(directRelayPref);
        } else {
            directRelayPref = null;
        }

        final Preference imSetupPref = cfg.isIMessageActive() && !host.isIMessageConfigured()
                ? new Preference(a) : null;
        if (imSetupPref != null) {
            imSetupPref.setKey("im_setup");
            imSetupPref.setPersistent(false);
            imSetupPref.setTitle("Set up iMessage");
            imSetupPref.setEnabled(imMode != WaveMmConfig.MODE_OFF
                    && (imMode != WaveMmConfig.MODE_DIRECT || !TextUtils.isEmpty(cfg.getDirectRelayHost())));
            if (imMode == WaveMmConfig.MODE_SERVER && !serverPaired) {
                imSetupPref.setSummary("Pair with bridge server first");
            } else if (imMode == WaveMmConfig.MODE_DIRECT && TextUtils.isEmpty(cfg.getDirectRelayHost())) {
                imSetupPref.setSummary("Set the validation relay first");
            }
            imSetupPref.setOnPreferenceClickListener(p -> {
                launchSubScreen(a, MSG_TYPE_WIZARD);
                return true;
            });
            imCat.addPreference(imSetupPref);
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
        }

        // --- RCS section ---
        PreferenceCategory rcsCat = new PreferenceCategory(a);
        rcsCat.setTitle("RCS");
        screen.addPreference(rcsCat);

        final Preference rcsModePref = new Preference(a);
        rcsModePref.setKey("rcs_mode_picker");
        rcsModePref.setPersistent(false);
        rcsModePref.setTitle("RCS mode");
        rcsModePref.setSummary(WaveMmConfig.modeLabel(rcsMode));
        rcsCat.addPreference(rcsModePref);

        final Preference rcsStatusPref = new Preference(a);
        rcsStatusPref.setPersistent(false);
        rcsStatusPref.setTitle("RCS status");
        rcsCat.addPreference(rcsStatusPref);

        final Preference rcsSetupPref = new Preference(a);
        rcsSetupPref.setKey("rcs_setup");
        rcsSetupPref.setPersistent(false);
        rcsSetupPref.setTitle("Set up RCS");
        rcsSetupPref.setEnabled(cfg.isRcsActive());
        rcsSetupPref.setSummary(rcsMode == WaveMmConfig.MODE_SERVER && !serverPaired
                ? "Pair with bridge server first"
                : "Initiate Google Jibe RCS registration for your current phone number");
        rcsSetupPref.setOnPreferenceClickListener(p -> {
            launchSubScreen(a, MSG_TYPE_RCS_WIZARD);
            return true;
        });
        rcsCat.addPreference(rcsSetupPref);

        final Preference rcsRefreshPref;
        if (rcsConfigured) {
            rcsRefreshPref = new Preference(a);
            rcsRefreshPref.setPersistent(false);
            rcsRefreshPref.setTitle("Refresh RCS now");
            rcsRefreshPref.setSummary("Renew token over HTTPS (no Play Services)");
            rcsRefreshPref.setEnabled(cfg.isRcsActive());
            rcsCat.addPreference(rcsRefreshPref);
        } else {
            rcsRefreshPref = null;
        }

        final Preference rcsPollPref;
        if (rcsMode == WaveMmConfig.MODE_DIRECT) {
            rcsPollPref = new Preference(a);
            rcsPollPref.setPersistent(false);
            rcsPollPref.setTitle("Sleep poll interval");
            int pollS = cfg.getRcsSleepPollSecs();
            rcsPollPref.setSummary("Instant when awake \u00b7 every " + WaveMmHost.formatInterval(pollS) + " asleep");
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
        bridgeCat.setTitle("Bridge server");
        screen.addPreference(bridgeCat);

        final Preference serverStatusPref;
        final Preference unpairPref;
        if (serverPaired) {
            serverStatusPref = new Preference(a);
            serverStatusPref.setPersistent(false);
            serverStatusPref.setTitle("Server connection");
            bridgeCat.addPreference(serverStatusPref);
        } else {
            serverStatusPref = null;
        }

        Preference pairPref = new Preference(a);
        pairPref.setPersistent(false);
        pairPref.setKey("bridge_pair");
        pairPref.setTitle(serverPaired ? "Pair again" : "Pair with bridge server");
        pairPref.setOnPreferenceClickListener(p -> {
            launchSubScreen(a, MSG_TYPE_PAIR);
            return true;
        });
        bridgeCat.addPreference(pairPref);

        if (serverPaired) {
            unpairPref = new Preference(a);
            unpairPref.setPersistent(false);
            unpairPref.setTitle("Unpair bridge server");
            bridgeCat.addPreference(unpairPref);
        } else {
            unpairPref = null;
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
                ? "Optional HTTPS mirror; defaults to the public GitHub release"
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
                rcsStatusPref.setSelectable(rcsConfigured || host.hasRcsStatus());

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
                        if (mode == WaveMmConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) {
                            Toast.makeText(a, "On-device core unavailable: " + WaveLocalCore.getLoadError(),
                                    Toast.LENGTH_LONG).show();
                            return;
                        }
                        if (mode == cfg.getIMessageMode()) return;
                        cfg.setIMessageMode(mode);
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
                        if (mode == WaveMmConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) {
                            Toast.makeText(a, "On-device core unavailable: " + WaveLocalCore.getLoadError(),
                                    Toast.LENGTH_LONG).show();
                            return;
                        }
                        if (mode == cfg.getRcsMode()) return;
                        cfg.setRcsMode(mode);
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
                            .setMessage("Removes bridge server credentials. Services in Direct mode will keep running.")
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

        rcsStatusPref.setOnPreferenceClickListener(p -> {
            showRcsDetailsDialog(a, host);
            return true;
        });

        if (rcsRefreshPref != null) rcsRefreshPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference p) {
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
                WaveMmUi.refreshActiveComposeHint();
                main.post(update);
                return true;
            }
        });

        sendRcsPref.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference p, Object val) {
                cfg.setRcsSendEnabled(Boolean.TRUE.equals(val));
                WaveMmUi.refreshActiveComposeHint();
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
        if (firstVisible >= 0) {
            list.post(() -> {
                if (a.getPreferenceScreen() != screen) return;
                if (!list.isInTouchMode() && selectedKey != null) {
                    for (int i = 0; i < list.getCount(); i++) {
                        Object row = list.getItemAtPosition(i);
                        if (row instanceof Preference && selectedKey.equals(((Preference) row).getKey())) {
                            list.setSelection(i);
                            return;
                        }
                    }
                }
                list.setSelection(selected >= 0 ? selected : firstVisible);
            });
        }
        main.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (a.isFinishing() || a.isDestroyed() || a.getPreferenceScreen() != screen) return;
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
                WaveMmConfig.modeLabel(WaveMmConfig.MODE_OFF),
                WaveMmConfig.modeLabel(WaveMmConfig.MODE_DIRECT),
                WaveMmConfig.modeLabel(WaveMmConfig.MODE_SERVER)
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

    private static void showRcsPollDialog(final Activity a, final WaveMmHost host, final Runnable onDone) {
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

    private static void showDirectRelayDialog(final Activity a, final WaveMmHost host, final Runnable onDone) {
        final WaveMmConfig cfg = host.config();
        float den = a.getResources().getDisplayMetrics().density;
        int pad = Math.round(14 * den);
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, pad / 2);

        TextView serverLabel = new TextView(a);
        serverLabel.setText("Server");
        box.addView(serverLabel);

        final EditText hostEt = new EditText(a);
        hostEt.setHint("relay.example.com:443");
        hostEt.setSingleLine(true);
        hostEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        hostEt.setText(cfg.getDirectRelayHost());
        box.addView(hostEt);
        hostEt.setId(View.generateViewId());
        serverLabel.setLabelFor(hostEt.getId());

        TextView codeLabel = new TextView(a);
        codeLabel.setText("Relay code (optional)");
        box.addView(codeLabel);
        final EditText codeEt = new EditText(a);
        codeEt.setSingleLine(true);
        codeEt.setText(cfg.getDirectRelayCode());
        box.addView(codeEt);
        codeEt.setId(View.generateViewId());
        codeLabel.setLabelFor(codeEt.getId());

        new AlertDialog.Builder(a)
                .setTitle("Validation relay")
                .setView(box)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        cfg.setDirectRelayHost(hostEt.getText().toString().trim());
                        cfg.setDirectRelayCode(codeEt.getText().toString().trim());
                        if (cfg.isIMessageDirect() && cfg.isIMessageSetupRequested()) host.startOrRestart();
                        if (onDone != null) onDone.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void showBootstrapUrlDialog(final Activity a, final WaveMmConfig cfg, final Runnable onDone) {
        float den = a.getResources().getDisplayMetrics().density;
        int pad = Math.round(14 * den);
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, pad / 2);

        TextView hint = new TextView(a);
        hint.setText("Optional HTTPS base URL hosting gsf.apk, gms.apk & bugle_bootstrap.apk (SHA-256 verified). Empty uses the public GitHub release.");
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

    private static void launchSubScreen(Activity a, String msgType) {
        Intent i = new Intent().setClassName(a.getPackageName(), HOST_ACTIVITY)
                .putExtra("msg_type", msgType);
        a.startActivity(i);
    }

    private static void showRcsDetailsDialog(PreferenceActivity a, WaveMmHost host) {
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
                .show();
    }

    private static void showConnectionDetailsDialog(final Activity a, final WaveMmHost host) {
        WaveMmConfig cfg = host.config();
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

    private abstract static class BaseSetupUi {
        static final int ACCENT = 0xFF0288D1;
        static final int TEXT_PRIMARY = 0xFF212121;
        static final int TEXT_BODY = 0xFF424242;
        static final int TEXT_DISABLED = 0xFF9E9E9E;
        static final int DIVIDER = 0xFFE0E0E0;

        static final int ROW_PENDING = 0;
        static final int ROW_ACTIVE = 1;
        static final int ROW_DONE = 2;
        static final int ROW_STOPPED = 3;

        final PreferenceActivity activity;
        final Handler main = new Handler(Looper.getMainLooper());
        private Runnable logsReturn;

        BaseSetupUi(PreferenceActivity activity) {
            this.activity = activity;
            // Dictation holds SCREEN_BRIGHT_WAKE_LOCK while a session runs. A visible
            // setup window with FLAG_KEEP_SCREEN_ON gets the same bright-screen wake
            // lock from WindowManager, so an idle setup keeps progressing in view.
            activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        }

        abstract void start();

        boolean handleBack() {
            if (logsReturn != null) {
                returnFromLogs();
                return true;
            }
            activity.finish();
            return true;
        }

        private void returnFromLogs() {
            Runnable back = logsReturn;
            logsReturn = null;
            if (back != null) back.run();
            else activity.finish();
        }

        View.OnClickListener finishListener() {
            return v -> activity.finish();
        }

        void hideActionBar(String title) {
            activity.setTitle(title);
            ActionBar bar = activity.getActionBar();
            if (bar != null) bar.hide();
        }

        void showReady(String title, String number) {
            LinearLayout col = column(16, 24, 16, 12);
            addHeading(col, title, 10);
            if (!TextUtils.isEmpty(number)) addParagraph(col, number, TEXT_PRIMARY, 0);
            LinearLayout bar = buttonBar();
            addBarSpacer(bar);
            View done = addBarButton(bar, "Done", finishListener());
            setScreen(col, bar);
            requestFocusLater(done);
        }

        /** Full setup trail on a scrollable, selectable page; Back returns to the failure screen. */
        void showLogs(String title, String logText, Runnable backToFailure) {
            logsReturn = backToFailure;
            LinearLayout col = column(12, 12, 12, 12);
            addHeading(col, title, 8);
            TextView tv = new TextView(activity);
            tv.setText(TextUtils.isEmpty(logText) ? "No setup logs were recorded." : logText);
            tv.setTextColor(TEXT_BODY);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            tv.setTypeface(Typeface.MONOSPACE);
            tv.setTextIsSelectable(true);
            tv.setLineSpacing(0f, 1.05f);
            tv.setPadding(dp(8), dp(8), dp(8), dp(8));
            tv.setBackgroundColor(0xFFF7F7F9);
            col.addView(tv, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            LinearLayout bar = buttonBar();
            addBarSpacer(bar);
            addBarButton(bar, "Back", v -> returnFromLogs());
            ScrollView sv = setScreen(col, bar);
            sv.setFocusable(true);
            sv.post(new Runnable() {
                @Override
                public void run() {
                    sv.requestFocus();
                    sv.scrollTo(0, 0);
                }
            });
        }

        void addLogsButton(LinearLayout col, final String title, final java.util.concurrent.Callable<String> log,
                           final Runnable backToFailure) {
            LinearLayout row = buttonBar();
            row.setGravity(Gravity.CENTER);
            addBarButton(row, "View full logs", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    String text;
                    try {
                        text = log.call();
                    } catch (Throwable t) {
                        text = "Could not read the setup log: " + t;
                    }
                    showLogs(title, text, backToFailure);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(36));
            col.addView(row, lp);
        }

        void showChecklist(String icon, String heading, String notice, String[] labels, int[] states) {
            LinearLayout col = column(12, 14, 12, 0);
            addIcon(col, icon, 36, 4);
            addHeading(col, heading, notice == null ? 12 : 0);
            if (notice != null) addParagraph(col, notice, 0xFF757575, 12);
            for (int i = 0; i < labels.length; i++) {
                col.addView(stepRow(labels[i], states[i]), new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, dp(28)));
            }
            setScreen(col, null);
        }

        int dp(int v) {
            return Math.round(v * activity.getResources().getDisplayMetrics().density);
        }

        boolean isGone() {
            return activity.isFinishing() || activity.isDestroyed();
        }

        TextView addFieldLabel(LinearLayout parent, String text) {
            TextView tv = new TextView(activity);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tv.setTextColor(0xFF636366);
            tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = dp(3);
            parent.addView(tv, lp);
            return tv;
        }

        EditText addEditField(LinearLayout parent, String hint, String initial, int inputType) {
            EditText et = new EditText(activity);
            et.setId(View.generateViewId());
            et.setHint(hint);
            et.setHintTextColor(0xFF8E8E93);
            et.setTextColor(0xFF1C1C1E);
            if (!TextUtils.isEmpty(initial)) {
                et.setText(initial);
                et.setSelection(initial.length());
            }
            et.setInputType(inputType);
            et.setSingleLine(true);
            if (inputType == InputType.TYPE_CLASS_NUMBER) et.setFilters(new InputFilter[]{new InputFilter.LengthFilter(6)});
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

        View stepRow(String label, int state) {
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

        LinearLayout column(int left, int top, int right, int bottom) {
            LinearLayout col = new LinearLayout(activity);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setGravity(Gravity.CENTER_HORIZONTAL);
            col.setPadding(dp(left), dp(top), dp(right), dp(bottom));
            return col;
        }

        void addIcon(LinearLayout parent, String path, int sizeDp, int bottomDp) {
            ImageView iv = new ImageView(activity);
            iv.setImageDrawable(new WaveSvgIcon(path, ACCENT, dp(sizeDp)));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(sizeDp), dp(sizeDp));
            lp.gravity = Gravity.CENTER_HORIZONTAL;
            lp.bottomMargin = dp(bottomDp);
            parent.addView(iv, lp);
        }

        void addHeading(LinearLayout parent, String text, int bottomDp) {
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

        void addParagraph(LinearLayout parent, String text, int color, int bottomDp) {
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
        void setLineHeight(TextView tv, int lineDp) {
            int natural = tv.getPaint().getFontMetricsInt(null);
            tv.setLineSpacing(Math.max(0, dp(lineDp) - natural), 1f);
        }

        LinearLayout buttonBar() {
            LinearLayout bar = new LinearLayout(activity);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setPadding(dp(4), 0, dp(4), 0);
            return bar;
        }

        void addBarSpacer(LinearLayout bar) {
            bar.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1f));
        }

        /** Borderless Material button: accent caps text, grey highlight when focused or pressed. */
        Button addBarButton(LinearLayout bar, String label, View.OnClickListener onClick) {
            Button b = new Button(activity);
            b.setText(label);
            b.setAllCaps(true);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
            b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            b.setLetterSpacing(0.036f);
            b.setTextColor(new ColorStateList(
                    new int[][]{new int[]{-android.R.attr.state_enabled}, new int[]{}},
                    new int[]{TEXT_DISABLED, ACCENT}));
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
        ScrollView setScreen(LinearLayout content, LinearLayout bar) {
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

        void requestFocusLater(final View v) {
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
    // RCS Setup (Privacy Notice -> Background Provisioning -> Removal & Done)
    // =========================================================================================

    private static final class RcsWizardController extends BaseSetupUi {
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
        private final WaveMmHost host;
        private int step = 1; // 1=privacy notice, 2=provisioning, 3=done/error
        private WaveRcsProvisioner activeProvisioner;
        private boolean busy = false;
        private boolean cancelRequested = false;
        private boolean cleaningUp = false;
        private final int[] rows = new int[STEP_LABELS.length];

        RcsWizardController(PreferenceActivity activity, WaveMmHost host) {
            super(activity);
            this.host = host;
        }

        @Override
        void start() {
            hideActionBar(RCS_WIZARD_TITLE);
            showPrivacyNotice();
        }

        @Override
        public boolean handleBack() {
            if (busy) {
                confirmStop();
                return true;
            }
            return super.handleBack();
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
            addBarButton(bar, "Cancel", finishListener());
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
            showChecklist(WaveSvgIcon.CHAT, "Setting up RCS", "Please don't turn off your device!", STEP_LABELS, rows);
        }

        private void showResult(WaveRcsProvisioner.Result r) {
            step = 3;
            if (r != null && r.ok) {
                showReady("RCS is ready", r.msisdn);
                return;
            }
            LinearLayout col = column(16, 16, 16, 12);
            LinearLayout bar = buttonBar();
            boolean stopped = cancelRequested;
            addIcon(col, WaveSvgIcon.WARNING, 36, 4);
            addHeading(col, stopped ? "Setup stopped" : "Setup failed", 8);
            if (!stopped) {
                String msg = (r != null && !TextUtils.isEmpty(r.error)) ? r.error : "Could not complete RCS setup.";
                addParagraph(col, msg, TEXT_BODY, 12);
            }
            addParagraph(col, r != null && r.googleRemoved
                    ? "Google Play Services was uninstalled and Messages was restored."
                    : "Google Play Services could not be fully removed.", TEXT_BODY, 0);
            addLogsButton(col, "RCS setup logs", new java.util.concurrent.Callable<String>() {
                @Override
                public String call() {
                    return host.getRcsSetupLog();
                }
            }, new Runnable() {
                @Override
                public void run() {
                    showResult(r);
                }
            });
            addBarButton(bar, "Close", finishListener());
            addBarSpacer(bar);
            View focus = addBarButton(bar, "Try again", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showPrivacyNotice();
                }
            });
            setScreen(col, bar);
            requestFocusLater(focus);
        }
    }

    private static final class PairController extends BaseSetupUi {
        private final WaveMmHost host;
        private boolean busy;
        private EditText server;
        private EditText code;
        private TextView error;
        private Button pair;

        PairController(PreferenceActivity activity, WaveMmHost host) {
            super(activity);
            this.host = host;
        }

        @Override
        void start() {
            String title = "Pair with bridge server";
            hideActionBar(title);
            activity.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN
                    | WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
            LinearLayout col = column(16, 16, 16, 8);
            addHeading(col, title, 14);
            TextView serverLabel = addFieldLabel(col, "Server");
            server = addEditField(col, "mm.example.com", host.config().getServerUrl(),
                    InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
            serverLabel.setLabelFor(server.getId());
            TextView codeLabel = addFieldLabel(col, "Pairing code");
            code = addEditField(col, "6-digit code (mm-server pair)", "", InputType.TYPE_CLASS_NUMBER);
            codeLabel.setLabelFor(code.getId());
            error = new TextView(activity);
            error.setTextColor(0xFFB3261E);
            error.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            error.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            error.setVisibility(View.GONE);
            col.addView(error, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout bar = buttonBar();
            addBarSpacer(bar);
            pair = addBarButton(bar, "Pair", v -> submit());
            addBarButton(bar, "Cancel", finishListener());
            setScreen(col, bar);
            requestFocusLater(TextUtils.isEmpty(server.getText()) ? server : code);
        }

        private void showError(String message) {
            error.setText(message);
            error.setVisibility(View.VISIBLE);
        }

        private void submit() {
            if (busy) return;
            WaveMmConfig.ServerAddress addr = WaveMmConfig.parseServerInput(server.getText().toString().trim());
            if (addr == null) {
                showError("Enter a server address.");
                server.requestFocus();
                return;
            }
            String digits = TlsHelper.digitsOnly(code.getText().toString());
            if (digits.length() != 6) {
                showError("Enter the 6-digit pairing code.");
                code.requestFocus();
                return;
            }
            error.setVisibility(View.GONE);
            setBusy(true);
            new Thread(() -> {
                try {
                    TlsHelper.PairResult result = TlsHelper.pair(addr.host, addr.port, digits, 15_000);
                    main.post(() -> {
                        if (isGone()) return;
                        host.config().savePairing(addr.host, addr.port, result.clientId, result.tokenHex);
                        host.startOrRestart();
                        activity.finish();
                    });
                } catch (Exception e) {
                    main.post(() -> {
                        if (isGone()) return;
                        setBusy(false);
                        String detail = e.getMessage();
                        showError(TextUtils.isEmpty(detail) ? "Pairing failed." : "Pairing failed: " + detail);
                        code.requestFocus();
                    });
                }
            }, "wave-mm-pair").start();
        }

        private void setBusy(boolean working) {
            busy = working;
            server.setEnabled(!working);
            code.setEnabled(!working);
            pair.setEnabled(!working);
            pair.setText(working ? "Pairing…" : "Pair");
        }
    }

    private static final class IMessageSetupController extends BaseSetupUi {
        private static final String[] STEPS = {"Connect", "Register with Apple", "Verify registration"};
        private final WaveMmHost host;
        private int shownStep = -1;
        private long startedAt;
        private final Runnable poll = new Runnable() {
            @Override
            public void run() {
                if (!isGone() && renderProgress()) main.postDelayed(this, 500L);
            }
        };

        IMessageSetupController(PreferenceActivity activity, WaveMmHost host) {
            super(activity);
            this.host = host;
        }

        @Override
        void start() {
            hideActionBar("iMessage setup");
            begin(false);
        }

        private void begin(boolean retry) {
            shownStep = -1;
            startedAt = SystemClock.elapsedRealtime();
            showProgress(0);
            host.startIMessageSetup(retry);
            // Give the host a chance to clear any previous failed attempt before polling.
            main.postDelayed(poll, 500L);
        }

        private boolean renderProgress() {
            int state = host.getSetupState();
            if (host.isIMessageSetupTransportReady() && state == Body.SETUP_READY) {
                showReady("iMessage is ready", null);
                return false;
            }
            if (state == Body.SETUP_FAILED || host.hasIMessageSetupConnectionError()) {
                showFailure(state == Body.SETUP_FAILED ? host.getSetupDetail() : "Could not connect.");
                return false;
            }
            if (SystemClock.elapsedRealtime() - startedAt >= 180_000L) {
                host.noteIMessageSetup("Setup timed out after 180 seconds waiting for iMessage registration.");
                showFailure("iMessage setup timed out.");
                return false;
            }
            int step = !host.isIMessageSetupTransportReady() ? 0
                    : (state == Body.SETUP_WAITING_SMS ? 2 : Math.max(1, shownStep));
            showProgress(step);
            return true;
        }

        private void showProgress(int active) {
            if (active == shownStep) return;
            shownStep = active;
            int[] states = new int[STEPS.length];
            for (int i = 0; i < states.length; i++) {
                states[i] = i < active ? ROW_DONE : (i == active ? ROW_ACTIVE : ROW_PENDING);
            }
            showChecklist(WaveSvgIcon.APPLE, "Setting up iMessage", null, STEPS, states);
        }

        private void showFailure(final String detail) {
            LinearLayout col = column(16, 16, 16, 12);
            addIcon(col, WaveSvgIcon.WARNING, 36, 4);
            addHeading(col, "Setup failed", 8);
            addParagraph(col, TextUtils.isEmpty(detail) ? "Could not set up iMessage." : detail, TEXT_BODY, 0);
            addLogsButton(col, "iMessage setup logs", new java.util.concurrent.Callable<String>() {
                @Override
                public String call() {
                    return host.getIMessageSetupLog();
                }
            }, new Runnable() {
                @Override
                public void run() {
                    showFailure(detail);
                }
            });
            LinearLayout bar = buttonBar();
            addBarButton(bar, "Close", finishListener());
            addBarSpacer(bar);
            View retry = addBarButton(bar, "Try again", v -> begin(true));
            setScreen(col, bar);
            requestFocusLater(retry);
        }
    }
}
