.class public Lcom/android/phone/CdmaCallOptions;
.super Lcom/android/phone/TimeConsumingPreferenceActivity;
.source "CdmaCallOptions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field private final DBG:Z

.field private mButtonVoicePrivacy:Landroid/preference/SwitchPreference;

.field private mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/android/phone/TimeConsumingPreferenceActivity;-><init>()V

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/phone/CdmaCallOptions;->DBG:Z

    .line 55
    return-void
.end method

.method private static isActivityPresent(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 71
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 73
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 75
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 76
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 78
    const/4 v0, 0x1

    return v0

    .line 81
    :cond_1
    return v2
.end method

.method public static isCdmaCallWaitingActivityPresent(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 89
    const-string/jumbo v0, "org.codeaurora.settings.CDMA_CALL_WAITING"

    invoke-static {p0, v0}, Lcom/android/phone/CdmaCallOptions;->isActivityPresent(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isPromptTurnOffEnhance4GLTE(Lcom/android/internal/telephony/Phone;)Z
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 94
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_1

    .line 95
    :cond_0
    return v1

    .line 97
    :cond_1
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-static {p0, v0}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v2

    .line 99
    :try_start_0
    invoke-virtual {v2}, Lcom/android/ims/ImsManager;->getImsServiceStatus()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    .line 100
    const-string/jumbo v0, "CdmaCallOptions"

    const-string/jumbo v3, "ImsServiceStatus is not ready!"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    return v1

    .line 103
    :catch_0
    move-exception v0

    .line 104
    const-string/jumbo v3, "CdmaCallOptions"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Exception when trying to get ImsServiceStatus: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :cond_2
    invoke-virtual {v2}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUserForSlot()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 107
    invoke-virtual {v2}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabledForSlot()Z

    move-result v0

    .line 106
    if-eqz v0, :cond_3

    .line 108
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isImsRegistered()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 106
    if-eqz v0, :cond_3

    .line 109
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 106
    :goto_0
    return v0

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method private showAlertDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 113
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 116
    const v1, 0x1010355

    .line 113
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 117
    const v1, 0x104000a

    .line 113
    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 118
    const/high16 v1, 0x1040000

    .line 113
    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 122
    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .prologue
    .line 137
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->finish()V

    .line 138
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 126
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 127
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 128
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 129
    invoke-virtual {p0, v0}, Lcom/android/phone/CdmaCallOptions;->startActivity(Landroid/content/Intent;)V

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->finish()V

    .line 132
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x0

    .line 143
    invoke-super {p0, p1}, Lcom/android/phone/TimeConsumingPreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 145
    const v0, 0x7f060004

    invoke-virtual {p0, v0}, Lcom/android/phone/CdmaCallOptions;->addPreferencesFromResource(I)V

    .line 147
    new-instance v3, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {v3, p0, v0}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    .line 149
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b02f3

    .line 148
    invoke-virtual {v3, v0, v1, v2}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 151
    const-string/jumbo v0, "button_voice_privacy_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/CdmaCallOptions;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/phone/CdmaCallOptions;->mButtonVoicePrivacy:Landroid/preference/SwitchPreference;

    .line 153
    invoke-virtual {v3}, Lcom/android/phone/SubscriptionInfoHelper;->hasSubId()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 154
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    .line 155
    invoke-virtual {v3}, Lcom/android/phone/SubscriptionInfoHelper;->getSubId()I

    move-result v1

    .line 154
    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    move-object v2, v0

    .line 160
    :goto_0
    invoke-virtual {v3}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    .line 161
    const-string/jumbo v0, "CdmaCallOptions"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sub id = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/android/phone/SubscriptionInfoHelper;->getSubId()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v5, " phone id = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 162
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    .line 161
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    .line 165
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v8, :cond_0

    .line 166
    const-string/jumbo v0, "voice_privacy_disable_ui_bool"

    invoke-virtual {v2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 165
    if-eqz v0, :cond_1

    .line 168
    :cond_0
    const-string/jumbo v0, "button_voice_privacy_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 167
    check-cast v0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    .line 169
    if-eqz v0, :cond_1

    .line 170
    sget-boolean v1, Landroid/os/Build;->IS_SPRINT:Z

    if-eqz v1, :cond_8

    .line 171
    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 177
    :cond_1
    :goto_1
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v8, :cond_2

    .line 178
    invoke-direct {p0, v4}, Lcom/android/phone/CdmaCallOptions;->isPromptTurnOffEnhance4GLTE(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    .line 177
    if-eqz v0, :cond_2

    .line 179
    const-string/jumbo v0, "cdma_cw_cf_enabled_bool"

    invoke-virtual {v2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 177
    if-eqz v0, :cond_2

    .line 180
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 181
    const v1, 0x7f0b0505

    .line 180
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 182
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 183
    const v6, 0x7f0b0506

    .line 182
    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 184
    invoke-direct {p0, v0, v1}, Lcom/android/phone/CdmaCallOptions;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :cond_2
    const-string/jumbo v0, "button_cw_ut_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/CallWaitingSwitchPreference;

    iput-object v0, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    .line 188
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v8, :cond_3

    .line 189
    const-string/jumbo v0, "cdma_cw_cf_enabled_bool"

    invoke-virtual {v2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 188
    if-nez v0, :cond_3

    .line 190
    invoke-static {p0}, Lcom/android/phone/CdmaCallOptions;->isCdmaCallWaitingActivityPresent(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 188
    if-eqz v0, :cond_9

    .line 191
    :cond_3
    const-string/jumbo v0, "CdmaCallOptions"

    const-string/jumbo v1, "Disabled CW CF"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    const-string/jumbo v0, "button_cw_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 192
    check-cast v0, Landroid/preference/PreferenceScreen;

    .line 194
    iget-object v1, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    if-eqz v1, :cond_4

    .line 195
    iget-object v1, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    invoke-virtual {v5, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 197
    :cond_4
    if-eqz v0, :cond_5

    .line 198
    invoke-virtual {v0, v7}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 201
    :cond_5
    const-string/jumbo v0, "button_cf_expand_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 200
    check-cast v0, Landroid/preference/PreferenceScreen;

    .line 202
    if-eqz v0, :cond_6

    .line 203
    invoke-virtual {v0, v7}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 251
    :cond_6
    :goto_2
    return-void

    .line 157
    :cond_7
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/phone/PhoneGlobals;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    move-object v2, v0

    goto/16 :goto_0

    .line 173
    :cond_8
    invoke-virtual {v0, v7}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;->setEnabled(Z)V

    goto/16 :goto_1

    .line 206
    :cond_9
    const-string/jumbo v0, "CdmaCallOptions"

    const-string/jumbo v1, "Enabled CW CF"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    const-string/jumbo v0, "button_cw_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 207
    check-cast v0, Landroid/preference/PreferenceScreen;

    .line 210
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 211
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUserForSlot()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 212
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 213
    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 214
    iget-object v0, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    invoke-virtual {v0, p0, v7, v4}, Lcom/android/phone/CallWaitingSwitchPreference;->init(Lcom/android/phone/TimeConsumingPreferenceListener;ZLcom/android/internal/telephony/Phone;)V

    .line 234
    :cond_a
    :goto_3
    const-string/jumbo v0, "button_cf_expand_key"

    invoke-virtual {v5, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 233
    check-cast v0, Landroid/preference/PreferenceScreen;

    .line 235
    if-eqz v0, :cond_6

    .line 237
    new-instance v1, Lcom/android/phone/CdmaCallOptions$2;

    invoke-direct {v1, p0, v3}, Lcom/android/phone/CdmaCallOptions$2;-><init>(Lcom/android/phone/CdmaCallOptions;Lcom/android/phone/SubscriptionInfoHelper;)V

    .line 236
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_2

    .line 216
    :cond_b
    iget-object v1, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    if-eqz v1, :cond_c

    .line 217
    iget-object v1, p0, Lcom/android/phone/CdmaCallOptions;->mCWButton:Lcom/android/phone/CallWaitingSwitchPreference;

    invoke-virtual {v5, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 219
    :cond_c
    if-eqz v0, :cond_a

    .line 221
    new-instance v1, Lcom/android/phone/CdmaCallOptions$1;

    invoke-direct {v1, p0, v4}, Lcom/android/phone/CdmaCallOptions$1;-><init>(Lcom/android/phone/CdmaCallOptions;Lcom/android/internal/telephony/Phone;)V

    .line 220
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_3
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 255
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 256
    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/android/phone/CdmaCallOptions;->onBackPressed()V

    .line 258
    const/4 v0, 0x1

    return v0

    .line 260
    :cond_0
    invoke-super {p0, p1}, Lcom/android/phone/TimeConsumingPreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 2

    .prologue
    .line 265
    invoke-virtual {p2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "button_voice_privacy_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    const/4 v0, 0x1

    return v0

    .line 268
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
