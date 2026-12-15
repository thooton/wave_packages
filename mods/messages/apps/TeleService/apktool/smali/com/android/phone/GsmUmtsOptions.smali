.class public Lcom/android/phone/GsmUmtsOptions;
.super Ljava/lang/Object;
.source "GsmUmtsOptions.java"


# instance fields
.field private mButtonAPNExpand:Landroid/preference/Preference;

.field mCarrierSettingPref:Landroid/preference/Preference;

.field private mCategoryAPNExpand:Landroid/preference/Preference;

.field private mNetworkOperator:Lcom/android/phone/NetworkOperators;

.field private mPrefFragment:Landroid/preference/PreferenceFragment;

.field private mPrefScreen:Landroid/preference/PreferenceScreen;


# direct methods
.method static synthetic -get0(Lcom/android/phone/GsmUmtsOptions;)Landroid/preference/PreferenceFragment;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefFragment:Landroid/preference/PreferenceFragment;

    return-object v0
.end method

.method public constructor <init>(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V
    .locals 2

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefFragment:Landroid/preference/PreferenceFragment;

    .line 53
    iput-object p2, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    .line 54
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefFragment:Landroid/preference/PreferenceFragment;

    const v1, 0x7f06000a

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 55
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string/jumbo v1, "button_gsm_apn_key"

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mButtonAPNExpand:Landroid/preference/Preference;

    .line 56
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string/jumbo v1, "category_gsm_apn_key"

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mCategoryAPNExpand:Landroid/preference/Preference;

    .line 57
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    .line 58
    const-string/jumbo v1, "network_operators_category_key"

    .line 57
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/NetworkOperators;

    iput-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    .line 59
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string/jumbo v1, "carrier_settings_key"

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mCarrierSettingPref:Landroid/preference/Preference;

    .line 61
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->initialize()V

    .line 63
    invoke-virtual {p0, p3, p4}, Lcom/android/phone/GsmUmtsOptions;->update(ILcom/android/phone/INetworkQueryService;)V

    .line 64
    return-void
.end method


# virtual methods
.method protected log(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 154
    const-string/jumbo v0, "GsmUmtsOptions"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    return-void
.end method

.method protected preferenceTreeClick(Landroid/preference/Preference;)Z
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0, p1}, Lcom/android/phone/NetworkOperators;->preferenceTreeClick(Landroid/preference/Preference;)Z

    move-result v0

    return v0
.end method

.method protected update(ILcom/android/phone/INetworkQueryService;)V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 72
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-eq v0, v2, :cond_0

    .line 73
    const-string/jumbo v0, "Not a GSM phone"

    invoke-virtual {p0, v0}, Lcom/android/phone/GsmUmtsOptions;->log(Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mCategoryAPNExpand:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 75
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0, v1}, Lcom/android/phone/NetworkOperators;->setEnabled(Z)V

    move v3, v2

    move v0, v2

    .line 113
    :goto_0
    if-eqz v0, :cond_4

    .line 114
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mButtonAPNExpand:Landroid/preference/Preference;

    .line 115
    new-instance v1, Lcom/android/phone/GsmUmtsOptions$1;

    invoke-direct {v1, p0, p1}, Lcom/android/phone/GsmUmtsOptions$1;-><init>(Lcom/android/phone/GsmUmtsOptions;I)V

    .line 114
    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 129
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mCategoryAPNExpand:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 134
    :goto_1
    if-eqz v3, :cond_5

    .line 135
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 136
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0, p1, p2}, Lcom/android/phone/NetworkOperators;->update(ILcom/android/phone/INetworkQueryService;)V

    .line 141
    :goto_2
    if-eqz v2, :cond_6

    .line 142
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mCarrierSettingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 147
    :goto_3
    return-void

    .line 77
    :cond_0
    const-string/jumbo v0, "Not a CDMA phone"

    invoke-virtual {p0, v0}, Lcom/android/phone/GsmUmtsOptions;->log(Ljava/lang/String;)V

    .line 79
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v4

    .line 86
    const-string/jumbo v0, "apn_expand_bool"

    invoke-virtual {v4, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 87
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mCategoryAPNExpand:Landroid/preference/Preference;

    if-eqz v0, :cond_2

    move v0, v1

    .line 91
    :goto_4
    const-string/jumbo v3, "operator_selection_expand_bool"

    .line 90
    invoke-virtual {v4, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    move v3, v1

    .line 95
    :goto_5
    const-string/jumbo v5, "csp_enabled_bool"

    invoke-virtual {v4, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 96
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->isCspPlmnEnabled()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 97
    const-string/jumbo v1, "[CSP] Enabling Operator Selection menu."

    invoke-virtual {p0, v1}, Lcom/android/phone/GsmUmtsOptions;->log(Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v1, v2}, Lcom/android/phone/NetworkOperators;->setEnabled(Z)V

    .line 107
    :cond_1
    :goto_6
    const-string/jumbo v1, "carrier_settings_enable_bool"

    .line 106
    invoke-virtual {v4, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    goto :goto_0

    :cond_2
    move v0, v2

    .line 87
    goto :goto_4

    .line 100
    :cond_3
    const-string/jumbo v2, "[CSP] Disabling Operator Selection menu."

    invoke-virtual {p0, v2}, Lcom/android/phone/GsmUmtsOptions;->log(Ljava/lang/String;)V

    move v3, v1

    .line 101
    goto :goto_6

    .line 131
    :cond_4
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mCategoryAPNExpand:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_1

    .line 138
    :cond_5
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mNetworkOperator:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_2

    .line 144
    :cond_6
    iget-object v0, p0, Lcom/android/phone/GsmUmtsOptions;->mPrefScreen:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/phone/GsmUmtsOptions;->mCarrierSettingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_3

    :cond_7
    move v3, v2

    goto :goto_5
.end method
