.class public Lcom/android/phone/CallFeaturesSetting;
.super Landroid/preference/PreferenceActivity;
.source "CallFeaturesSetting.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field private mButtonAutoRetry:Landroid/preference/SwitchPreference;

.field private mCallState:[I

.field private mEnableVideoCalling:Landroid/preference/SwitchPreference;

.field private mImsMgr:Lcom/android/ims/ImsManager;

.field private mImsSettingsScreen:Landroid/preference/PreferenceScreen;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

.field private mTelecomManager:Landroid/telecom/TelecomManager;

.field private mVoicemailSettingsScreen:Landroid/preference/PreferenceScreen;


# direct methods
.method static synthetic -get0(Lcom/android/phone/CallFeaturesSetting;)[I
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mCallState:[I

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/CallFeaturesSetting;)Landroid/preference/SwitchPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/CallFeaturesSetting;)Lcom/android/internal/telephony/Phone;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/phone/CallFeaturesSetting;)Lcom/android/phone/SubscriptionInfoHelper;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/CallFeaturesSetting;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/CallFeaturesSetting;->isCallStateIdle()Z

    move-result v0

    return v0
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 93
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 127
    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mCallState:[I

    .line 128
    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 93
    return-void
.end method

.method public static goUpToTopLevelSetting(Landroid/app/Activity;Lcom/android/phone/SubscriptionInfoHelper;)V
    .locals 2

    .prologue
    .line 619
    const-class v0, Lcom/android/phone/CallFeaturesSetting;

    invoke-virtual {p1, v0}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    .line 620
    const-string/jumbo v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 621
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 622
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 623
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 624
    return-void
.end method

.method private isCallStateIdle()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    move v0, v1

    .line 647
    :goto_0
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mCallState:[I

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 648
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mCallState:[I

    aget v2, v2, v0

    if-eqz v2, :cond_0

    .line 649
    return v1

    .line 647
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 652
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public static isImsSettingsApkAvailable(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 632
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "org.codeaurora.IMS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 633
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 634
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 635
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 638
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 640
    const/4 v0, 0x1

    return v0

    .line 643
    :cond_1
    return v2
.end method

.method private static log(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 600
    const-string/jumbo v0, "CallFeaturesSetting"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    return-void
.end method

.method private maybeHideVoicemailSettings()V
    .locals 3

    .prologue
    .line 559
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v0

    .line 560
    if-nez v0, :cond_0

    .line 561
    return-void

    .line 564
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 565
    const/16 v2, 0x80

    .line 564
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 566
    if-nez v0, :cond_1

    .line 567
    return-void

    .line 570
    :cond_1
    const-string/jumbo v1, "android.telephony.HIDE_VOICEMAIL_SETTINGS_MENU"

    const/4 v2, 0x0

    .line 569
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 574
    return-void

    .line 576
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mVoicemailSettingsScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 586
    :goto_0
    return-void

    .line 580
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private registerPhoneStateListeners()V
    .locals 7

    .prologue
    .line 508
    const-string/jumbo v0, "phone"

    invoke-virtual {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 509
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    .line 510
    if-eqz v0, :cond_0

    if-nez v2, :cond_1

    .line 511
    :cond_0
    const-string/jumbo v0, "CallFeaturesSetting"

    const-string/jumbo v1, "TelephonyManager or SubscriptionManager is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    return-void

    .line 515
    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    .line 517
    invoke-virtual {v2, v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v3

    .line 518
    if-nez v3, :cond_2

    .line 519
    const-string/jumbo v4, "CallFeaturesSetting"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "registerPhoneStateListener subInfo : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 520
    const-string/jumbo v5, " for phone Id: "

    .line 519
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 525
    :cond_2
    iget-object v4, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    new-instance v5, Lcom/android/phone/CallFeaturesSetting$6;

    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v5, p0, v3, v1}, Lcom/android/phone/CallFeaturesSetting$6;-><init>(Lcom/android/phone/CallFeaturesSetting;Ljava/lang/Integer;I)V

    aput-object v5, v4, v1

    .line 536
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Register for call state change for phone Id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 537
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v1

    const/16 v4, 0x20

    invoke-virtual {v0, v3, v4}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_1

    .line 539
    :cond_3
    return-void
.end method

.method private unRegisterPhoneStateListeners()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 543
    const-string/jumbo v0, "phone"

    invoke-virtual {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    move v1, v2

    .line 544
    :goto_0
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    array-length v3, v3

    if-ge v1, v3, :cond_1

    .line 545
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v1

    if-eqz v3, :cond_0

    .line 546
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "unRegister for call state change for phone Id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 547
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 548
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aput-object v5, v3, v1

    .line 544
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 551
    :cond_1
    return-void
.end method

.method private updateImsManager(Lcom/android/internal/telephony/Phone;)V
    .locals 2

    .prologue
    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateImsManager :: phone.getContext()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 215
    const-string/jumbo v1, " phone.getPhoneId()="

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 215
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 216
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    .line 217
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    if-nez v0, :cond_0

    .line 218
    const-string/jumbo v0, "updateImsManager :: Could not get ImsManager instance!"

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 222
    :goto_0
    return-void

    .line 220
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateImsManager :: mImsMgr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    .line 192
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 196
    invoke-static {p0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserManager;->isAdminUser()Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    const v0, 0x7f0b033e

    .line 198
    const/4 v1, 0x0

    .line 197
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 199
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->finish()V

    .line 200
    return-void

    .line 203
    :cond_0
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 204
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 205
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b033f

    .line 204
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 206
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 207
    invoke-static {p0}, Landroid/telecom/TelecomManager;->from(Landroid/content/Context;)Landroid/telecom/TelecomManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mTelecomManager:Landroid/telecom/TelecomManager;

    .line 208
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->updateImsManager(Lcom/android/internal/telephony/Phone;)V

    .line 209
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    new-array v0, v0, [Landroid/telephony/PhoneStateListener;

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 210
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mCallState:[I

    .line 211
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .prologue
    .line 590
    invoke-virtual {p0, p1}, Lcom/android/phone/CallFeaturesSetting;->setIntent(Landroid/content/Intent;)V

    .line 592
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 593
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 594
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b033f

    .line 593
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 595
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 596
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->updateImsManager(Lcom/android/internal/telephony/Phone;)V

    .line 597
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 605
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 606
    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 607
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->onBackPressed()V

    .line 608
    const/4 v0, 0x1

    return v0

    .line 610
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 226
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPause()V

    .line 227
    invoke-direct {p0}, Lcom/android/phone/CallFeaturesSetting;->unRegisterPhoneStateListeners()V

    .line 228
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .prologue
    .line 157
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    if-ne p1, v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUserForSlot()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 159
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ims/ImsManager;->setVtSettingForSlot(Z)V

    .line 187
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 161
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 163
    new-instance v1, Lcom/android/phone/CallFeaturesSetting$1;

    invoke-direct {v1, p0}, Lcom/android/phone/CallFeaturesSetting$1;-><init>(Lcom/android/phone/CallFeaturesSetting;)V

    .line 175
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 176
    const v3, 0x7f0b04e1

    .line 175
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 177
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 178
    const v3, 0x7f0b04e2

    .line 177
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 180
    const v1, 0x104000a

    const/4 v2, 0x0

    .line 175
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 182
    const/4 v0, 0x0

    return v0
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 136
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    if-ne p2, v2, :cond_1

    .line 137
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 138
    const-string/jumbo v3, "call_auto_retry"

    .line 139
    iget-object v4, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    invoke-virtual {v4}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_0

    move v0, v1

    .line 137
    :cond_0
    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 140
    return v1

    .line 142
    :cond_1
    return v0
.end method

.method protected onResume()V
    .locals 12

    .prologue
    const/4 v2, 0x1

    const/4 v11, 0x2

    const/4 v3, 0x0

    const/4 v10, 0x0

    .line 232
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 234
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 235
    if-eqz v0, :cond_0

    .line 236
    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->removeAll()V

    .line 239
    :cond_0
    const v0, 0x7f060001

    invoke-virtual {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->addPreferencesFromResource(I)V

    .line 242
    const-string/jumbo v0, "phone"

    invoke-virtual {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 243
    invoke-direct {p0}, Lcom/android/phone/CallFeaturesSetting;->registerPhoneStateListeners()V

    .line 245
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v4

    .line 247
    const-string/jumbo v1, "button_voicemail_category_key"

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 246
    iput-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mVoicemailSettingsScreen:Landroid/preference/PreferenceScreen;

    .line 248
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mVoicemailSettingsScreen:Landroid/preference/PreferenceScreen;

    iget-object v5, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 249
    const-class v6, Lcom/android/phone/settings/VoicemailSettingsActivity;

    .line 248
    invoke-virtual {v5, v6}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/preference/PreferenceScreen;->setIntent(Landroid/content/Intent;)V

    .line 251
    invoke-direct {p0}, Lcom/android/phone/CallFeaturesSetting;->maybeHideVoicemailSettings()V

    .line 253
    const-string/jumbo v1, "button_auto_retry_key"

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/SwitchPreference;

    iput-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    .line 255
    const-string/jumbo v1, "button_enable_video_calling"

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/SwitchPreference;

    iput-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    .line 258
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    iget-object v5, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5

    .line 260
    const-string/jumbo v1, "auto_retry_enabled_bool"

    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 261
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, p0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 263
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v6, "call_auto_retry"

    .line 262
    invoke-static {v1, v6, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 264
    iget-object v6, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    if-eqz v1, :cond_9

    move v1, v2

    :goto_0
    invoke-virtual {v6, v1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 270
    :goto_1
    const-string/jumbo v1, "button_cdma_more_expand_key"

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 271
    const-string/jumbo v6, "button_gsm_more_expand_key"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    .line 272
    const-string/jumbo v7, "button_fdn_key"

    invoke-virtual {v4, v7}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v7

    .line 273
    iget-object v8, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v9, Lcom/android/phone/settings/fdn/FdnSetting;

    invoke-virtual {v8, v9}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    .line 274
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0e002e

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v8

    if-eqz v8, :cond_b

    const-string/jumbo v8, "world_phone_bool"

    invoke-virtual {v5, v8}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 275
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v7, Lcom/android/phone/CdmaCallOptions;

    invoke-virtual {v2, v7}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    .line 276
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v2, Lcom/android/phone/GsmUmtsCallOptions;

    invoke-virtual {v1, v2}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    .line 369
    :cond_1
    :goto_2
    const-string/jumbo v1, "ims_settings_key"

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    iput-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsSettingsScreen:Landroid/preference/PreferenceScreen;

    .line 370
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/CallFeaturesSetting;->isImsSettingsApkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 371
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 372
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 371
    invoke-static {v1, v2}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 374
    :try_start_0
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatformForSlot()Z

    move-result v2

    if-nez v2, :cond_2

    .line 375
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatformForSlot()Z

    move-result v2

    .line 374
    if-nez v2, :cond_2

    .line 376
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatformForSlot()Z

    move-result v2

    .line 374
    if-eqz v2, :cond_14

    .line 377
    :cond_2
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->getImsServiceStatus()I

    move-result v1

    if-ne v1, v11, :cond_14

    .line 378
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsSettingsScreen:Landroid/preference/PreferenceScreen;

    .line 379
    new-instance v2, Lcom/android/phone/CallFeaturesSetting$4;

    invoke-direct {v2, p0}, Lcom/android/phone/CallFeaturesSetting$4;-><init>(Lcom/android/phone/CallFeaturesSetting;)V

    .line 378
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V
    :try_end_0
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 399
    :goto_3
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatformForSlot()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 400
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDeviceForSlot()Z

    move-result v1

    .line 399
    if-eqz v1, :cond_17

    .line 402
    const-string/jumbo v1, "ignore_data_enabled_changed_for_video_calls"

    .line 401
    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 403
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mDcTracker:Lcom/android/internal/telephony/dataconnection/DcTracker;

    invoke-virtual {v1}, Lcom/android/internal/telephony/dataconnection/DcTracker;->isDataEnabled()Z

    move-result v1

    .line 399
    if-eqz v1, :cond_17

    .line 405
    :cond_3
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatformForSlot()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 406
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUserForSlot()Z

    move-result v1

    .line 405
    if-eqz v1, :cond_16

    .line 407
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByUserForSlot()Z

    move-result v1

    .line 408
    :goto_4
    iget-object v2, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    invoke-virtual {v2, v1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 409
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, p0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 414
    :goto_5
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatformForSlot()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 416
    const-string/jumbo v1, "carrier_volte_tty_supported_bool"

    .line 415
    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 414
    if-eqz v1, :cond_4

    .line 417
    const-string/jumbo v1, "phone"

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 422
    :cond_4
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b04ee

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 421
    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    .line 425
    new-instance v1, Lcom/android/phone/CallFeaturesSetting$5;

    invoke-direct {v1, p0}, Lcom/android/phone/CallFeaturesSetting$5;-><init>(Lcom/android/phone/CallFeaturesSetting;)V

    .line 424
    invoke-virtual {v2, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 435
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mTelecomManager:Landroid/telecom/TelecomManager;

    invoke-virtual {v1}, Landroid/telecom/TelecomManager;->getSimCallManager()Landroid/telecom/PhoneAccountHandle;

    move-result-object v1

    .line 436
    if-eqz v1, :cond_1a

    .line 437
    invoke-static {p0, v1}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->buildPhoneAccountConfigureIntent(Landroid/content/Context;Landroid/telecom/PhoneAccountHandle;)Landroid/content/Intent;

    move-result-object v1

    .line 439
    if-eqz v1, :cond_19

    .line 440
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 441
    invoke-virtual {v5, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 442
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_18

    .line 443
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0, v5}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 444
    invoke-virtual {v2, v10}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 445
    invoke-virtual {v2, v1}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    .line 478
    :goto_6
    :try_start_1
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->getImsServiceStatus()I

    move-result v0

    if-eq v0, v11, :cond_5

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Feature state not ready so remove vt and wfc settings for  phone ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 480
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 479
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 481
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 482
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    invoke-virtual {v4, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_1
    .catch Lcom/android/ims/ImsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 491
    :cond_5
    :goto_7
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    const-string/jumbo v1, "button_cdma_more_expand_key"

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 492
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    const-string/jumbo v1, "button_gsm_more_expand_key"

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 493
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    .line 494
    const-string/jumbo v3, "button_cdma_more_expand_key"

    .line 493
    invoke-virtual {v1, v3}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 495
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    .line 496
    const-string/jumbo v3, "button_gsm_more_expand_key"

    .line 495
    invoke-virtual {v1, v3}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 499
    :cond_6
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-nez v0, :cond_7

    sget-boolean v0, Landroid/os/Build;->IS_BELL:Z

    if-eqz v0, :cond_8

    .line 501
    :cond_7
    :try_start_2
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 504
    :cond_8
    :goto_8
    return-void

    :cond_9
    move v1, v3

    .line 264
    goto/16 :goto_0

    .line 266
    :cond_a
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 267
    iput-object v10, p0, Lcom/android/phone/CallFeaturesSetting;->mButtonAutoRetry:Landroid/preference/SwitchPreference;

    goto/16 :goto_1

    .line 278
    :cond_b
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 279
    invoke-virtual {v4, v6}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 281
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    .line 282
    const-string/jumbo v6, "hide_carrier_network_settings_bool"

    invoke-virtual {v5, v6}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 283
    invoke-virtual {v4, v7}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_2

    .line 285
    :cond_c
    if-ne v1, v11, :cond_11

    .line 286
    invoke-virtual {v4, v7}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 287
    const v1, 0x7f060004

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->addPreferencesFromResource(I)V

    .line 290
    const-string/jumbo v1, "voice_privacy_disable_ui_bool"

    .line 289
    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 293
    const-string/jumbo v1, "button_voice_privacy_key"

    .line 292
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    .line 294
    if-eqz v1, :cond_d

    .line 295
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 300
    :cond_d
    const-string/jumbo v1, "cdma_cw_cf_enabled_bool"

    .line 299
    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 302
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 301
    invoke-static {v1}, Lcom/android/phone/CdmaCallOptions;->isCdmaCallWaitingActivityPresent(Landroid/content/Context;)Z

    move-result v1

    .line 299
    if-eqz v1, :cond_f

    .line 303
    const-string/jumbo v1, "CallFeaturesSetting"

    const-string/jumbo v2, "Enabled CW CF"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    const-string/jumbo v1, "button_cw_key"

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 304
    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 306
    if-eqz v1, :cond_e

    .line 308
    new-instance v2, Lcom/android/phone/CallFeaturesSetting$2;

    invoke-direct {v2, p0}, Lcom/android/phone/CallFeaturesSetting$2;-><init>(Lcom/android/phone/CallFeaturesSetting;)V

    .line 307
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 321
    :cond_e
    const-string/jumbo v1, "button_cf_expand_key"

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 320
    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 322
    if-eqz v1, :cond_1

    .line 324
    new-instance v2, Lcom/android/phone/CallFeaturesSetting$3;

    invoke-direct {v2, p0}, Lcom/android/phone/CallFeaturesSetting$3;-><init>(Lcom/android/phone/CallFeaturesSetting;)V

    .line 323
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto/16 :goto_2

    .line 339
    :cond_f
    const-string/jumbo v1, "CallFeaturesSetting"

    const-string/jumbo v2, "Disabled CW CF"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    const-string/jumbo v1, "button_cw_key"

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 340
    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 342
    if-eqz v1, :cond_10

    .line 343
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 346
    :cond_10
    const-string/jumbo v1, "button_cf_expand_key"

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 345
    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 347
    if-eqz v1, :cond_1

    .line 348
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_2

    .line 351
    :cond_11
    if-ne v1, v2, :cond_13

    .line 354
    const-string/jumbo v1, "additional_call_setting_bool"

    .line 353
    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 355
    const v1, 0x7f060009

    invoke-virtual {p0, v1}, Lcom/android/phone/CallFeaturesSetting;->addPreferencesFromResource(I)V

    .line 356
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v4, v1}, Lcom/android/phone/GsmUmtsCallOptions;->init(Landroid/preference/PreferenceScreen;Lcom/android/phone/SubscriptionInfoHelper;)V

    .line 358
    sget-boolean v1, Landroid/os/Build;->IS_ATT:Z

    if-nez v1, :cond_12

    sget-boolean v1, Landroid/os/Build;->IS_VZW:Z

    if-nez v1, :cond_12

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e0030

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 359
    :cond_12
    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/phone/CallFeaturesSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    .line 360
    const-string/jumbo v6, "button_callbarring_expand_key"

    .line 359
    invoke-virtual {v2, v6}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_2

    .line 364
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Unexpected phone type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 389
    :cond_14
    :try_start_3
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsSettingsScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_3
    .catch Lcom/android/ims/ImsException; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_3

    .line 391
    :catch_0
    move-exception v1

    .line 392
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "Exception when trying to get ImsServiceStatus: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 393
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsSettingsScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_3

    .line 396
    :cond_15
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsSettingsScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_3

    :cond_16
    move v1, v3

    .line 405
    goto/16 :goto_4

    .line 411
    :cond_17
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_5

    .line 447
    :cond_18
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_6

    .line 450
    :cond_19
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_6

    .line 452
    :cond_1a
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatformForSlot()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 453
    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDeviceForSlot()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 452
    if-eqz v1, :cond_1c

    .line 454
    :cond_1b
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_6

    .line 456
    :cond_1c
    const v1, 0x1040684

    .line 457
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v3}, Lcom/android/ims/ImsManager;->isWfcEnabledByUserForSlot()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 458
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/TelephonyManager;->isNetworkRoaming(I)Z

    move-result v0

    .line 459
    iget-object v3, p0, Lcom/android/phone/CallFeaturesSetting;->mImsMgr:Lcom/android/ims/ImsManager;

    invoke-virtual {v3, v0}, Lcom/android/ims/ImsManager;->getWfcModeForSlot(Z)I

    move-result v0

    .line 460
    packed-switch v0, :pswitch_data_0

    move v0, v1

    .line 474
    :goto_9
    invoke-virtual {v2, v0}, Landroid/preference/Preference;->setSummary(I)V

    goto/16 :goto_6

    .line 462
    :pswitch_0
    const v0, 0x1040662

    .line 463
    goto :goto_9

    .line 465
    :pswitch_1
    const v0, 0x1040661

    .line 466
    goto :goto_9

    .line 468
    :pswitch_2
    const v0, 0x1040663

    .line 469
    goto :goto_9

    .line 484
    :catch_1
    move-exception v0

    .line 485
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Exception when trying to get ImsServiceStatus: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->log(Ljava/lang/String;)V

    .line 486
    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 487
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting;->mEnableVideoCalling:Landroid/preference/SwitchPreference;

    invoke-virtual {v4, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_7

    .line 502
    :catch_2
    move-exception v0

    goto/16 :goto_8

    :cond_1d
    move v0, v1

    goto :goto_9

    .line 460
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
