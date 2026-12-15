.class public Lcom/android/phone/NetworkOperators;
.super Landroid/preference/PreferenceCategory;
.source "NetworkOperators.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/NetworkOperators$1;,
        Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;
    }
.end annotation


# instance fields
.field private mAutoSelect:Landroid/preference/TwoStatePreference;

.field private final mHandler:Landroid/os/Handler;

.field private mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

.field private mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

.field mPhoneId:I

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field private mSubId:I


# direct methods
.method static synthetic -get0(Lcom/android/phone/NetworkOperators;)Landroid/preference/TwoStatePreference;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkSelectListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/NetworkOperators;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/NetworkOperators;->dismissProgressBar()V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/NetworkOperators;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/NetworkOperators;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/phone/NetworkOperators;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/NetworkOperators;->updateAutoSelectButtonForVZW()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 77
    invoke-direct {p0, p1}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    .line 140
    new-instance v0, Lcom/android/phone/NetworkOperators$1;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkOperators$1;-><init>(Lcom/android/phone/NetworkOperators;)V

    iput-object v0, p0, Lcom/android/phone/NetworkOperators;->mHandler:Landroid/os/Handler;

    .line 78
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 73
    invoke-direct {p0, p1, p2}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    .line 140
    new-instance v0, Lcom/android/phone/NetworkOperators$1;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkOperators$1;-><init>(Lcom/android/phone/NetworkOperators;)V

    iput-object v0, p0, Lcom/android/phone/NetworkOperators;->mHandler:Landroid/os/Handler;

    .line 74
    return-void
.end method

.method private dismissProgressBar()V
    .locals 1

    .prologue
    .line 270
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 273
    :cond_0
    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 289
    const-string/jumbo v0, "NetworkOperators"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "[NetworksList] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 293
    const-string/jumbo v0, "NetworkOperators"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "[NetworksList] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return-void
.end method

.method private selectNetworkAutomatic(Z)V
    .locals 2

    .prologue
    .line 243
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->setEnabled(Z)V

    .line 246
    :cond_0
    if-eqz p1, :cond_2

    .line 247
    const-string/jumbo v0, "select network automatically..."

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkOperators;->logd(Ljava/lang/String;)V

    .line 248
    invoke-direct {p0}, Lcom/android/phone/NetworkOperators;->showAutoSelectProgressBar()V

    .line 249
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setEnabled(Z)V

    .line 250
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 251
    iget v1, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 252
    if-eqz v1, :cond_1

    .line 253
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/Phone;->setNetworkSelectionModeAutomatic(Landroid/os/Message;)V

    .line 258
    :cond_1
    :goto_0
    return-void

    .line 255
    :cond_2
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    if-eqz v0, :cond_1

    .line 256
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    invoke-virtual {v0}, Lcom/android/phone/NetworkSelectListPreference;->onClick()V

    goto :goto_0
.end method

.method private showAutoSelectProgressBar()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 276
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 277
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b036d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 276
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 278
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 279
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 280
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 281
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 282
    return-void
.end method

.method private updateAutoSelectButtonForVZW()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 298
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 299
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "preferred_network_mode"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/phone/NetworkOperators;->mSubId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 300
    const/4 v2, -0x1

    .line 297
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 301
    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 302
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    invoke-virtual {v0, v3}, Landroid/preference/TwoStatePreference;->setEnabled(Z)V

    .line 310
    :cond_0
    :goto_0
    return-void

    .line 304
    :cond_1
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setEnabled(Z)V

    .line 305
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    invoke-virtual {v0}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v0

    if-nez v0, :cond_0

    .line 306
    invoke-direct {p0, v3}, Lcom/android/phone/NetworkOperators;->selectNetworkAutomatic(Z)V

    .line 307
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    invoke-virtual {v0, v3}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    goto :goto_0
.end method


# virtual methods
.method protected displayNetworkSelectionFailed(Ljava/lang/Throwable;)V
    .locals 4

    .prologue
    .line 205
    if-eqz p1, :cond_2

    instance-of v0, p1, Lcom/android/internal/telephony/CommandException;

    if-eqz v0, :cond_2

    .line 206
    check-cast p1, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 207
    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->ILLEGAL_SIM_OR_ME:Lcom/android/internal/telephony/CommandException$Error;

    .line 206
    if-ne v0, v1, :cond_2

    .line 208
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 213
    :goto_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    .line 214
    iget-object v2, v1, Lcom/android/phone/PhoneGlobals;->notificationMgr:Lcom/android/phone/NotificationMgr;

    .line 215
    const/4 v3, 0x2

    .line 214
    invoke-virtual {v2, v3, v0}, Lcom/android/phone/NotificationMgr;->postTransientNotification(ILjava/lang/CharSequence;)V

    .line 217
    const-string/jumbo v0, "phone"

    invoke-virtual {v1, v0}, Lcom/android/phone/PhoneGlobals;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 218
    iget v2, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 219
    if-eqz v2, :cond_0

    .line 220
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v0

    .line 221
    if-eqz v0, :cond_0

    .line 222
    iget-object v1, v1, Lcom/android/phone/PhoneGlobals;->notificationMgr:Lcom/android/phone/NotificationMgr;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/android/phone/NotificationMgr;->updateNetworkSelection(II)V

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    if-eqz v0, :cond_1

    .line 226
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;->setManualNetworkSelectionDone(Z)V

    .line 228
    :cond_1
    return-void

    .line 210
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0369

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method protected displayNetworkSelectionSucceeded()V
    .locals 3

    .prologue
    .line 232
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b036a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    .line 235
    iget-object v1, v1, Lcom/android/phone/PhoneGlobals;->notificationMgr:Lcom/android/phone/NotificationMgr;

    .line 236
    const/4 v2, 0x2

    .line 235
    invoke-virtual {v1, v2, v0}, Lcom/android/phone/NotificationMgr;->postTransientNotification(ILjava/lang/CharSequence;)V

    .line 237
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkOperatorsCallback:Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;->setManualNetworkSelectionDone(Z)V

    .line 240
    :cond_0
    return-void
.end method

.method protected getNetworkSelectionMode()V
    .locals 2

    .prologue
    .line 261
    const-string/jumbo v0, "getting network selection mode..."

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkOperators;->logd(Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 263
    iget v1, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 264
    if-eqz v1, :cond_0

    .line 265
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/Phone;->getNetworkSelectionMode(Landroid/os/Message;)V

    .line 267
    :cond_0
    return-void
.end method

.method public initialize()V
    .locals 2

    .prologue
    .line 85
    const-string/jumbo v0, "button_network_select_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkOperators;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/NetworkSelectListPreference;

    .line 84
    iput-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    .line 87
    const-string/jumbo v0, "button_auto_select_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkOperators;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/TwoStatePreference;

    .line 86
    iput-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    .line 88
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 89
    return-void
.end method

.method protected isLaunchedFromMobileNetworkSettings()Z
    .locals 1

    .prologue
    .line 96
    const/4 v0, 0x1

    return v0
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    if-ne p1, v0, :cond_0

    .line 133
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 134
    invoke-direct {p0, v0}, Lcom/android/phone/NetworkOperators;->selectNetworkAutomatic(Z)V

    .line 135
    const/4 v0, 0x1

    return v0

    .line 137
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected preferenceTreeClick(Landroid/preference/Preference;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 285
    iget-object v1, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    if-eq p1, v1, :cond_0

    iget-object v1, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    if-ne p1, v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected update(ILcom/android/phone/INetworkQueryService;)V
    .locals 3

    .prologue
    .line 106
    iput p1, p0, Lcom/android/phone/NetworkOperators;->mSubId:I

    .line 107
    iget v0, p0, Lcom/android/phone/NetworkOperators;->mSubId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    iput v0, p0, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    .line 109
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mAutoSelect:Landroid/preference/TwoStatePreference;

    invoke-virtual {v0, p0}, Landroid/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 111
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->isLaunchedFromMobileNetworkSettings()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    invoke-direct {p0}, Lcom/android/phone/NetworkOperators;->updateAutoSelectButtonForVZW()V

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    if-eqz v0, :cond_1

    .line 117
    iget-object v0, p0, Lcom/android/phone/NetworkOperators;->mNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    iget v1, p0, Lcom/android/phone/NetworkOperators;->mSubId:I

    iget-object v2, p0, Lcom/android/phone/NetworkOperators;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1, p2, p0, v2}, Lcom/android/phone/NetworkSelectListPreference;->initialize(ILcom/android/phone/INetworkQueryService;Lcom/android/phone/NetworkOperators;Landroid/app/ProgressDialog;)V

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/android/phone/NetworkOperators;->getNetworkSelectionMode()V

    .line 121
    return-void
.end method
