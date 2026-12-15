.class public Lcom/android/phone/CallForwardType;
.super Landroid/preference/PreferenceActivity;
.source "CallForwardType.java"


# instance fields
.field private final DBG:Z

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

.field private mVideoPreference:Landroid/preference/Preference;

.field private mVoicePreference:Landroid/preference/Preference;


# direct methods
.method static synthetic -get0(Lcom/android/phone/CallForwardType;)Lcom/android/phone/SubscriptionInfoHelper;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 46
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/phone/CallForwardType;->DBG:Z

    .line 46
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 60
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    const-string/jumbo v0, "CallForwardType"

    const-string/jumbo v1, "onCreate.."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    const v0, 0x7f060002

    invoke-virtual {p0, v0}, Lcom/android/phone/CallForwardType;->addPreferencesFromResource(I)V

    .line 64
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/CallForwardType;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/CallForwardType;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 65
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 68
    const-string/jumbo v0, "button_cf_key_voice"

    invoke-virtual {p0, v0}, Lcom/android/phone/CallForwardType;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallForwardType;->mVoicePreference:Landroid/preference/Preference;

    .line 69
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mVoicePreference:Landroid/preference/Preference;

    new-instance v1, Lcom/android/phone/CallForwardType$1;

    invoke-direct {v1, p0}, Lcom/android/phone/CallForwardType$1;-><init>(Lcom/android/phone/CallForwardType;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 83
    const-string/jumbo v0, "button_cf_key_video"

    invoke-virtual {p0, v0}, Lcom/android/phone/CallForwardType;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallForwardType;->mVideoPreference:Landroid/preference/Preference;

    .line 84
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mVideoPreference:Landroid/preference/Preference;

    new-instance v1, Lcom/android/phone/CallForwardType$2;

    invoke-direct {v1, p0}, Lcom/android/phone/CallForwardType$2;-><init>(Lcom/android/phone/CallForwardType;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 98
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 99
    iget-object v1, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "config_hide_vt_callforward_option"

    .line 98
    invoke-static {v0, v1, v2}, Lorg/codeaurora/ims/utils/QtiImsExtUtils;->isCarrierConfigEnabled(ILandroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 100
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isVideoEnabled()Z

    move-result v0

    :goto_0
    xor-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 102
    const v1, 0x112008b

    .line 101
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 100
    if-nez v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 104
    const v1, 0x1120090

    .line 103
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 100
    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 106
    const v1, 0x112008e

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 100
    if-nez v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/android/phone/CallForwardType;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 108
    const v1, 0x112008f

    .line 107
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 100
    if-eqz v0, :cond_1

    .line 109
    :cond_0
    const-string/jumbo v0, "CallForwardType"

    const-string/jumbo v1, "VT or/and Ut Service is not enabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-virtual {p0}, Lcom/android/phone/CallForwardType;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CallForwardType;->mVideoPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 112
    :cond_1
    return-void

    .line 100
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 116
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 117
    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/android/phone/CallForwardType;->onBackPressed()V

    .line 119
    const/4 v0, 0x1

    return v0

    .line 121
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method
