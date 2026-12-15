.class public Lcom/android/phone/settings/AccessibilitySettingsFragment;
.super Landroid/preference/PreferenceFragment;
.source "AccessibilitySettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/AccessibilitySettingsFragment$1;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mButtonHac:Landroid/preference/SwitchPreference;

.field private mButtonRtt:Landroid/preference/Preference;

.field private mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

.field private mContext:Landroid/content/Context;

.field private final mPhoneStateListener:Landroid/telephony/PhoneStateListener;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getVolteTtySupported()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->isVideoCallOrConferenceInProgress()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 41
    const-class v0, Lcom/android/phone/settings/AccessibilitySettingsFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->LOG_TAG:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 40
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    .line 48
    new-instance v0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;-><init>(Lcom/android/phone/settings/AccessibilitySettingsFragment;)V

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 40
    return-void
.end method

.method private getVolteTtySupported()Z
    .locals 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 168
    invoke-virtual {v0}, Landroid/telephony/CarrierConfigManager;->getConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 169
    const-string/jumbo v1, "carrier_volte_tty_supported_bool"

    .line 168
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isVideoCallOrConferenceInProgress()Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 173
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 174
    if-nez v2, :cond_0

    .line 176
    return v1

    .line 179
    :cond_0
    array-length v3, v2

    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_2

    aget-object v4, v2, v0

    .line 180
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->isImsVideoCallOrConferencePresent()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 181
    const/4 v0, 0x1

    return v0

    .line 179
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 184
    :cond_2
    return v1
.end method

.method private updateSummary()V
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 157
    iget-object v1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "rtt_calling_mode"

    .line 156
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 158
    :cond_0
    if-eqz v0, :cond_1

    .line 159
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    const v1, 0x7f0b04ad

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(I)V

    .line 163
    :goto_0
    return-void

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    const v1, 0x7f0b04ac

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(I)V

    goto :goto_0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 77
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 79
    invoke-virtual {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    .line 80
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mAudioManager:Landroid/media/AudioManager;

    .line 82
    const/high16 v0, 0x7f060000

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->addPreferencesFromResource(I)V

    .line 85
    invoke-virtual {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0b04ed

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/settings/TtyModeListPreference;

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

    .line 86
    const-string/jumbo v0, "button_hac_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    .line 87
    const-string/jumbo v0, "button_rtt_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    .line 89
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager;->isTtyModeSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager;->isRttSupported()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 89
    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/TtyModeListPreference;->init()V

    .line 97
    :goto_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager;->isHearingAidCompatibilitySupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 98
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 99
    const-string/jumbo v3, "hearing_aid"

    .line 98
    invoke-static {v0, v3, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 100
    iget-object v3, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    if-ne v0, v1, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 106
    :goto_2
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager;->isRttSupported()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 107
    invoke-direct {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->updateSummary()V

    .line 112
    :goto_3
    return-void

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v3, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

    invoke-virtual {v0, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 94
    iput-object v4, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

    goto :goto_0

    :cond_1
    move v0, v2

    .line 100
    goto :goto_1

    .line 102
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 103
    iput-object v4, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    goto :goto_2

    .line 109
    :cond_3
    invoke-virtual {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 110
    iput-object v4, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    goto :goto_3
.end method

.method public onPause()V
    .locals 3

    .prologue
    .line 125
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onPause()V

    .line 127
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 128
    iget-object v1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 129
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 133
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonTty:Lcom/android/phone/settings/TtyModeListPreference;

    if-ne p2, v2, :cond_0

    .line 134
    return v1

    .line 135
    :cond_0
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    if-ne p2, v2, :cond_3

    .line 136
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonHac:Landroid/preference/SwitchPreference;

    invoke-virtual {v2}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    .line 139
    :cond_1
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "hearing_aid"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 142
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mAudioManager:Landroid/media/AudioManager;

    const-string/jumbo v3, "HACSetting"

    .line 143
    if-ne v0, v1, :cond_2

    .line 144
    const-string/jumbo v0, "ON"

    .line 142
    :goto_0
    invoke-virtual {v2, v3, v0}, Landroid/media/AudioManager;->setParameter(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    return v1

    .line 144
    :cond_2
    const-string/jumbo v0, "OFF"

    goto :goto_0

    .line 146
    :cond_3
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    if-ne p2, v2, :cond_4

    .line 147
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v2, "android.telecom.action.SHOW_RTT_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->startActivity(Landroid/content/Intent;)V

    .line 149
    return v1

    .line 152
    :cond_4
    return v0
.end method

.method public onResume()V
    .locals 3

    .prologue
    .line 116
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onResume()V

    .line 118
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 119
    iget-object v1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 120
    iget-object v0, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment;->mButtonRtt:Landroid/preference/Preference;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->updateSummary()V

    .line 121
    :cond_0
    return-void
.end method
