.class public Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;
.super Landroid/preference/PreferenceFragment;
.source "MobileNetworkSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Lcom/android/phone/RoamingDialogFragment$RoamingDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MobileNetworkFragment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$2;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$5;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;,
        Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;
    }
.end annotation


# static fields
.field private static final synthetic -com-android-phone-MobileNetworkSettings$TabStateSwitchesValues:[I

.field static final preferredNetworkMode:I


# instance fields
.field private mActiveSubInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mAdvancedOptions:Lcom/android/phone/AdvancedOptionsPreference;

.field private mButton4glte:Landroid/preference/SwitchPreference;

.field private mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

.field private mButtonEnabledNetworks:Landroid/preference/ListPreference;

.field private mButtonNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

.field private mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

.field private mCallingCategory:Landroid/preference/PreferenceCategory;

.field mCdmaOptions:Lcom/android/phone/CdmaOptions;

.field private mClickedPreference:Landroid/preference/Preference;

.field private mDataUsagePref:Lcom/android/phone/DataUsagePreference;

.field private mEmptyTabContent:Landroid/widget/TabHost$TabContentFactory;

.field private mEuiccSettingsPref:Landroid/preference/Preference;

.field private mExpandAdvancedFields:Z

.field mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

.field private mHandler:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

.field private mIsGlobalCdma:Z

.field private mLteDataServicePref:Landroid/preference/Preference;

.field private mMobileDataPref:Lcom/android/phone/MobileDataPreference;

.field private mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

.field private final mNetworkQueryServiceConnection:Landroid/content/ServiceConnection;

.field private mOkClicked:Z

.field private final mOnSubscriptionsChangeListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private final mPhoneChangeReceiver:Landroid/content/BroadcastReceiver;

.field private final mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private mShow4GForLTE:Z

.field private mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private mTabHost:Landroid/widget/TabHost;

.field private mTabListener:Landroid/widget/TabHost$OnTabChangeListener;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mUm:Landroid/os/UserManager;

.field private mUnavailable:Z

.field private mVideoCallingPref:Landroid/preference/SwitchPreference;

.field private mWiFiCallingPref:Landroid/preference/Preference;


# direct methods
.method static synthetic -get0(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Landroid/widget/TabHost;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    return-object v0
.end method

.method private static synthetic -getcom-android-phone-MobileNetworkSettings$TabStateSwitchesValues()[I
    .locals 3

    sget-object v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-com-android-phone-MobileNetworkSettings$TabStateSwitchesValues:[I

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-com-android-phone-MobileNetworkSettings$TabStateSwitchesValues:[I

    return-object v0

    :cond_0
    invoke-static {}, Lcom/android/phone/MobileNetworkSettings$TabState;->values()[Lcom/android/phone/MobileNetworkSettings$TabState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->DO_NOTHING:Lcom/android/phone/MobileNetworkSettings$TabState;

    invoke-virtual {v1}, Lcom/android/phone/MobileNetworkSettings$TabState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    :try_start_1
    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

    invoke-virtual {v1}, Lcom/android/phone/MobileNetworkSettings$TabState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    :try_start_2
    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;

    invoke-virtual {v1}, Lcom/android/phone/MobileNetworkSettings$TabState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_2
    sput-object v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-com-android-phone-MobileNetworkSettings$TabStateSwitchesValues:[I

    return-object v0

    :catch_0
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_1

    :catch_2
    move-exception v1

    goto :goto_0
.end method

.method static synthetic -set0(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Lcom/android/phone/INetworkQueryService;)Lcom/android/phone/INetworkQueryService;
    .locals 0

    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    return-object p1
.end method

.method static synthetic -wrap0(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->hasActiveSubscriptions()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Landroid/content/Context;Landroid/os/PersistableBundle;)Z
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->is4gLtePrefEnabled(Landroid/content/Context;Landroid/os/PersistableBundle;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->initializeSubscriptions()V

    return-void
.end method

.method static synthetic -wrap3(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->setNetworkQueryService()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBody()V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updatePhone(I)V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updatePreferredNetworkUIFromDb()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 202
    sget v0, Lcom/android/internal/telephony/Phone;->PREFERRED_NT_MODE:I

    sput v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 163
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 163
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    .line 200
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;

    invoke-direct {v0, p0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 251
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 286
    iput-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    .line 297
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$2;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$2;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryServiceConnection:Landroid/content/ServiceConnection;

    .line 426
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    .line 425
    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mOnSubscriptionsChangeListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 549
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabListener:Landroid/widget/TabHost$OnTabChangeListener;

    .line 573
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$5;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$5;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEmptyTabContent:Landroid/widget/TabHost$TabContentFactory;

    .line 163
    return-void
.end method

.method private UpdateEnabledNetworksValueAndSummary(I)V
    .locals 6

    .prologue
    const v0, 0x7f0b03f5

    const/16 v5, 0xa

    const/4 v4, 0x1

    const/4 v3, 0x0

    const v2, 0x7f0b03f8

    .line 1418
    packed-switch p1, :pswitch_data_0

    .line 1537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Invalid Network Mode ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "). Ignore."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1538
    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->loge(Ljava/lang/String;)V

    .line 1539
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 1541
    :goto_0
    return-void

    .line 1422
    :pswitch_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1423
    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1422
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1424
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1429
    :pswitch_1
    iget-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    if-nez v0, :cond_0

    .line 1430
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1431
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1430
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1432
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1434
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1435
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1434
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1436
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03fb

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1440
    :pswitch_2
    iget-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    if-nez v0, :cond_1

    .line 1441
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1442
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1441
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1443
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03f9

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1445
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1446
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1445
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1447
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03fb

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1451
    :pswitch_3
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1452
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1453
    const v1, 0x7f0b0380

    .line 1452
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 1454
    invoke-direct {p0, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlCdmaOptions(Z)V

    .line 1455
    invoke-direct {p0, v4}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlGsmOptions(Z)V

    goto :goto_0

    .line 1460
    :cond_2
    :pswitch_4
    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    if-nez v1, :cond_5

    .line 1461
    sget-boolean v1, Landroid/os/Build;->IS_VZW:Z

    if-eqz v1, :cond_3

    .line 1462
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03f7

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1465
    :cond_3
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1466
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1465
    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1467
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    iget-boolean v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z

    if-eqz v2, :cond_4

    .line 1468
    const v0, 0x7f0b03f6

    .line 1467
    :cond_4
    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1470
    :cond_5
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1471
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1470
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1472
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03fb

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1476
    :pswitch_5
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1477
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1478
    const v1, 0x7f0b0381

    .line 1477
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 1479
    invoke-direct {p0, v4}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlCdmaOptions(Z)V

    .line 1480
    invoke-direct {p0, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlGsmOptions(Z)V

    goto/16 :goto_0

    .line 1482
    :cond_6
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1483
    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1482
    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1484
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1488
    :pswitch_6
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1489
    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1488
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1490
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1495
    :pswitch_7
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1496
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1495
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1497
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1500
    :pswitch_8
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1501
    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1500
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1502
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03fa

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1505
    :pswitch_9
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1506
    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1505
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1507
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1515
    :pswitch_a
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isSupportTdscdma()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1516
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1517
    const/16 v2, 0x16

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1516
    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1518
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1520
    :cond_7
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1521
    invoke-direct {p0, v4}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlCdmaOptions(Z)V

    .line 1522
    invoke-direct {p0, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->controlGsmOptions(Z)V

    .line 1524
    :cond_8
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 1525
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1524
    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1526
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_9

    .line 1527
    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    .line 1526
    if-nez v1, :cond_9

    .line 1528
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v1

    .line 1526
    if-eqz v1, :cond_a

    .line 1529
    :cond_9
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    const v1, 0x7f0b03fb

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1531
    :cond_a
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    iget-boolean v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z

    if-eqz v2, :cond_b

    .line 1532
    const v0, 0x7f0b03f6

    .line 1531
    :cond_b
    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1418
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_7
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_3
        :pswitch_a
        :pswitch_4
        :pswitch_4
        :pswitch_9
        :pswitch_0
        :pswitch_a
        :pswitch_0
        :pswitch_a
        :pswitch_0
        :pswitch_a
        :pswitch_a
        :pswitch_6
        :pswitch_a
    .end packed-switch
.end method

.method private UpdatePreferredNetworkModeSummary(I)V
    .locals 4

    .prologue
    const v3, 0x7f0b037e

    const v2, 0x7f0b037b

    .line 1329
    packed-switch p1, :pswitch_data_0

    .line 1412
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 1415
    :goto_0
    return-void

    .line 1333
    :pswitch_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1334
    const v1, 0x7f0b0372

    .line 1333
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1337
    :pswitch_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1338
    const v1, 0x7f0b0373

    .line 1337
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1342
    :pswitch_2
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1343
    const v1, 0x7f0b0374

    .line 1342
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1346
    :pswitch_3
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1347
    const v1, 0x7f0b0375

    .line 1346
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1350
    :pswitch_4
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getLteOnCdmaMode()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    .line 1357
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1358
    const v1, 0x7f0b0377

    .line 1357
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1352
    :pswitch_5
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1353
    const v1, 0x7f0b0376

    .line 1352
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1363
    :pswitch_6
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1364
    const v1, 0x7f0b0378

    .line 1363
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1367
    :pswitch_7
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1368
    const v1, 0x7f0b0379

    .line 1367
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1372
    :pswitch_8
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1378
    :pswitch_9
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1379
    const v1, 0x7f0b037c

    .line 1378
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1382
    :pswitch_a
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1383
    const v1, 0x7f0b037d

    .line 1382
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1386
    :pswitch_b
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1387
    const v1, 0x7f0b0382

    .line 1386
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto :goto_0

    .line 1391
    :pswitch_c
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 1392
    iget-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    .line 1391
    if-nez v0, :cond_0

    .line 1393
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v0

    .line 1391
    if-eqz v0, :cond_1

    .line 1394
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1397
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1403
    :pswitch_d
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1404
    const v1, 0x7f0b037a

    .line 1403
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1408
    :pswitch_e
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 1409
    const v1, 0x7f0b037f

    .line 1408
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 1329
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_6
        :pswitch_7
        :pswitch_d
        :pswitch_a
        :pswitch_9
        :pswitch_c
        :pswitch_8
        :pswitch_e
        :pswitch_b
        :pswitch_2
        :pswitch_8
        :pswitch_0
        :pswitch_9
        :pswitch_0
        :pswitch_e
        :pswitch_9
        :pswitch_d
        :pswitch_c
    .end packed-switch

    .line 1350
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_5
    .end packed-switch
.end method

.method private bindNetworkQueryService()V
    .locals 4

    .prologue
    .line 315
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/android/phone/NetworkQueryService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 316
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/android/phone/NetworkQueryService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 317
    const-string/jumbo v2, "com.android.phone.intent.action.LOCAL_BINDER"

    .line 316
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 318
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryServiceConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    .line 316
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 319
    return-void
.end method

.method private buildTabSpec(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;
    .locals 2

    .prologue
    .line 581
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    .line 582
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEmptyTabContent:Landroid/widget/TabHost$TabContentFactory;

    .line 581
    invoke-virtual {v0, v1}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    return-object v0
.end method

.method private controlCdmaOptions(Z)V
    .locals 2

    .prologue
    .line 1757
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 1758
    if-nez v0, :cond_0

    .line 1759
    return-void

    .line 1761
    :cond_0
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p0, v0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCdmaOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V

    .line 1764
    const-string/jumbo v1, "cdma_system_select_key"

    .line 1763
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/CdmaSystemSelectListPreference;

    .line 1765
    if-eqz v0, :cond_1

    .line 1766
    invoke-virtual {v0, p1}, Lcom/android/phone/CdmaSystemSelectListPreference;->setEnabled(Z)V

    .line 1768
    :cond_1
    return-void
.end method

.method private controlGsmOptions(Z)V
    .locals 6

    .prologue
    const/4 v3, 0x1

    .line 1728
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v4

    .line 1729
    if-nez v4, :cond_0

    .line 1730
    return-void

    .line 1733
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    invoke-direct {p0, p0, v4, v0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateGsmUmtsOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V

    .line 1736
    const-string/jumbo v0, "category_gsm_apn_key"

    invoke-virtual {v4, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceCategory;

    .line 1739
    const-string/jumbo v1, "network_operators_category_key"

    .line 1738
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceCategory;

    .line 1740
    const-string/jumbo v2, "carrier_settings_key"

    invoke-virtual {v4, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    .line 1741
    if-eqz v0, :cond_1

    .line 1742
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v2

    if-nez v2, :cond_4

    move v2, p1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/preference/PreferenceCategory;->setEnabled(Z)V

    .line 1744
    :cond_1
    if-eqz v1, :cond_2

    .line 1745
    if-eqz p1, :cond_5

    .line 1746
    invoke-virtual {v1, v3}, Landroid/preference/PreferenceCategory;->setEnabled(Z)V

    .line 1751
    :cond_2
    :goto_1
    if-eqz v5, :cond_3

    .line 1752
    invoke-virtual {v4, v5}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 1754
    :cond_3
    return-void

    :cond_4
    move v2, v3

    .line 1742
    goto :goto_0

    .line 1748
    :cond_5
    invoke-virtual {v4, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_1
.end method

.method private hasActiveSubscriptions()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 764
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private initializeSubscriptions()V
    .locals 8

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 435
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 436
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 438
    :cond_0
    return-void

    .line 441
    :cond_1
    const-string/jumbo v0, "initializeSubscriptions:+"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 445
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 446
    invoke-direct {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isUpdateTabsNeeded(Ljava/util/List;)Lcom/android/phone/MobileNetworkSettings$TabState;

    move-result-object v2

    .line 449
    iget-object v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 450
    if-eqz v0, :cond_8

    .line 451
    iget-object v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 453
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_8

    .line 454
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v0

    .line 458
    :goto_0
    invoke-static {}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-getcom-android-phone-MobileNetworkSettings$TabStateSwitchesValues()[I

    move-result-object v4

    invoke-virtual {v2}, Lcom/android/phone/MobileNetworkSettings$TabState;->ordinal()I

    move-result v2

    aget v2, v4, v2

    packed-switch v2, :pswitch_data_0

    .line 511
    :cond_2
    :goto_1
    invoke-direct {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updatePhone(I)V

    .line 512
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBody()V

    .line 513
    const-string/jumbo v0, "initializeSubscriptions:-"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 514
    return-void

    .line 460
    :pswitch_0
    const-string/jumbo v0, "initializeSubscriptions: UPDATE"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 461
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    move v2, v0

    .line 463
    :goto_2
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const v4, 0x1020012

    invoke-virtual {v0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    .line 464
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    .line 470
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v5

    .line 471
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 472
    :goto_3
    iget-object v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_7

    .line 475
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v4

    if-ne v4, v1, :cond_6

    .line 477
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 478
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 484
    :goto_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "initializeSubscriptions:tab="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string/jumbo v7, " name="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 487
    iget-object v6, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v4}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->buildTabSpec(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 473
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    move v2, v1

    .line 461
    goto :goto_2

    :cond_4
    move-object v0, v3

    .line 471
    goto :goto_3

    :cond_5
    move-object v0, v3

    .line 478
    goto :goto_4

    .line 481
    :cond_6
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f0b0074

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    .line 490
    :cond_7
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabListener:Landroid/widget/TabHost$OnTabChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 491
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, v2}, Landroid/widget/TabHost;->setCurrentTab(I)V

    move v0, v2

    .line 492
    goto/16 :goto_1

    .line 495
    :pswitch_1
    const-string/jumbo v1, "initializeSubscriptions: NO_TABS"

    invoke-static {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 497
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    if-eqz v1, :cond_2

    .line 498
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->clearAllTabs()V

    .line 499
    iput-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    goto/16 :goto_1

    .line 504
    :pswitch_2
    const-string/jumbo v1, "initializeSubscriptions: DO_NOTHING"

    invoke-static {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 505
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    if-eqz v1, :cond_2

    .line 506
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    goto/16 :goto_1

    :cond_8
    move v0, v1

    goto/16 :goto_0

    .line 458
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private is4gLtePrefEnabled(Landroid/content/Context;Landroid/os/PersistableBundle;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1252
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v1

    if-nez v1, :cond_0

    .line 1253
    invoke-static {p1}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 1252
    if-eqz v1, :cond_0

    .line 1255
    const-string/jumbo v0, "editable_enhanced_4g_lte_bool"

    .line 1254
    invoke-virtual {p2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1252
    :cond_0
    return v0
.end method

.method private isSupportTdscdma()Z
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 1771
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0e0017

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1772
    return v6

    .line 1775
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v2

    .line 1776
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1777
    const v3, 0x7f07004d

    .line 1776
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 1778
    array-length v0, v3

    if-eqz v0, :cond_1

    if-nez v2, :cond_2

    .line 1779
    :cond_1
    return v1

    .line 1781
    :cond_2
    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_4

    aget-object v5, v3, v0

    .line 1782
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1783
    return v6

    .line 1781
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1786
    :cond_4
    return v1
.end method

.method private isUpdateTabsNeeded(Ljava/util/List;)Lcom/android/phone/MobileNetworkSettings$TabState;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)",
            "Lcom/android/phone/MobileNetworkSettings$TabState;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x2

    .line 517
    sget-object v2, Lcom/android/phone/MobileNetworkSettings$TabState;->DO_NOTHING:Lcom/android/phone/MobileNetworkSettings$TabState;

    .line 518
    if-nez p1, :cond_0

    .line 519
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_5

    .line 520
    const-string/jumbo v0, "isUpdateTabsNeeded: NO_TABS, size unknown and was tabbed"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 521
    sget-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

    .line 542
    :goto_0
    const-string/jumbo v2, "NetworkSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "isUpdateTabsNeeded:- "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 543
    const-string/jumbo v3, " newSil.size()="

    .line 542
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 543
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 542
    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 544
    const-string/jumbo v3, " mActiveSubInfos.size()="

    .line 542
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 544
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 542
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    return-object v0

    .line 523
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_1

    .line 524
    const-string/jumbo v0, "isUpdateTabsNeeded: NO_TABS, size went to small"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 525
    sget-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

    goto :goto_0

    .line 526
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v1, :cond_2

    .line 527
    const-string/jumbo v0, "isUpdateTabsNeeded: UPDATE, size changed"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 528
    sget-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;

    goto :goto_0

    .line 529
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_5

    .line 530
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 531
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 532
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 533
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 534
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isUpdateTabsNeeded: UPDATE, new name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 535
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 534
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 536
    sget-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;

    goto/16 :goto_0

    .line 543
    :cond_4
    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_5
    move-object v0, v2

    goto/16 :goto_0
.end method

.method private isWorldMode()Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1706
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b04e8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1708
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1709
    const-string/jumbo v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1712
    if-eqz v2, :cond_2

    .line 1713
    array-length v3, v2

    if-ne v3, v1, :cond_0

    aget-object v3, v2, v0

    const-string/jumbo v4, "true"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1714
    :cond_0
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    aget-object v3, v2, v1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_2

    .line 1715
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v3, :cond_2

    .line 1716
    aget-object v2, v2, v1

    .line 1717
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object v3

    .line 1716
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 1712
    if-eqz v2, :cond_2

    :cond_1
    move v0, v1

    .line 1722
    :cond_2
    const-string/jumbo v1, "NetworkSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "isWorldMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1724
    return v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 1676
    const-string/jumbo v0, "NetworkSettings"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1677
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 1680
    const-string/jumbo v0, "NetworkSettings"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1681
    return-void
.end method

.method private sendMetricsEventPreferenceClicked(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)V
    .locals 3

    .prologue
    .line 1791
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    if-ne p2, v0, :cond_1

    .line 1792
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1794
    check-cast p2, Lcom/android/phone/MobileDataPreference;

    iget-boolean v1, p2, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    .line 1793
    const/16 v2, 0x439

    .line 1792
    invoke-static {v0, v2, v1}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;IZ)V

    .line 1800
    :cond_0
    :goto_0
    return-void

    .line 1795
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    if-ne p2, v0, :cond_0

    .line 1796
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1797
    const/16 v1, 0x43a

    .line 1796
    invoke-static {v0, v1}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;I)V

    goto :goto_0
.end method

.method private setNetworkQueryService()V
    .locals 2

    .prologue
    .line 289
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 290
    const-string/jumbo v1, "button_network_select_key"

    .line 289
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/NetworkSelectListPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    .line 291
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    if-eqz v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonNetworkSelect:Lcom/android/phone/NetworkSelectListPreference;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    invoke-virtual {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->setNetworkQueryService(Lcom/android/phone/INetworkQueryService;)V

    .line 295
    :cond_0
    return-void
.end method

.method private unbindNetworkQueryService()V
    .locals 2

    .prologue
    .line 323
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 324
    return-void
.end method

.method private updateBody()V
    .locals 5

    .prologue
    .line 804
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 805
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    .line 806
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    .line 807
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->hasActiveSubscriptions()Z

    move-result v3

    .line 809
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 810
    :cond_0
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "updateBody with no valid activity."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    return-void

    .line 814
    :cond_1
    if-nez v1, :cond_2

    .line 815
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "updateBody with no null prefSet."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    return-void

    .line 819
    :cond_2
    invoke-virtual {v1}, Landroid/preference/PreferenceScreen;->removeAll()V

    .line 821
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBodyBasicFields(Landroid/app/Activity;Landroid/preference/PreferenceScreen;IZ)V

    .line 824
    sget-boolean v4, Landroid/os/Build;->IS_XP5R:Z

    if-nez v4, :cond_3

    iget-boolean v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mExpandAdvancedFields:Z

    if-eqz v4, :cond_4

    .line 825
    :cond_3
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBodyAdvancedFields(Landroid/app/Activity;Landroid/preference/PreferenceScreen;IZ)V

    .line 829
    :goto_0
    return-void

    .line 827
    :cond_4
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mAdvancedOptions:Lcom/android/phone/AdvancedOptionsPreference;

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_0
.end method

.method private updateBodyAdvancedFields(Landroid/app/Activity;Landroid/preference/PreferenceScreen;IZ)V
    .locals 9

    .prologue
    const v8, 0x7f07005f

    const v7, 0x7f07005e

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x0

    .line 833
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getLteOnCdmaMode()I

    move-result v0

    if-ne v0, v1, :cond_d

    move v0, v1

    .line 836
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateBody: isLteOnCdma="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " phoneSubId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 839
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 840
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 841
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 843
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-static {v3}, Lcom/android/phone/MobileNetworkSettings;->showEuiccSettings(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 844
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 845
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSimOperatorName()Ljava/lang/String;

    move-result-object v3

    .line 846
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 847
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 854
    :cond_0
    :goto_1
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 855
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "preferred_network_mode"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 856
    sget v5, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 853
    invoke-static {v3, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    .line 859
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v3

    iget-object v5, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5

    .line 860
    if-eqz v0, :cond_f

    .line 861
    const-string/jumbo v3, "show_cdma_choices_bool"

    invoke-virtual {v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 860
    :goto_2
    iput-boolean v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    .line 863
    const-string/jumbo v3, "hide_carrier_network_settings_bool"

    .line 862
    invoke-virtual {v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 864
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 865
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 866
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mLteDataServicePref:Landroid/preference/Preference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    move v1, v4

    .line 997
    :goto_3
    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 998
    const-string/jumbo v4, "setup_prepaid_data_service_url"

    .line 997
    invoke-static {v3, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 996
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 999
    if-eqz v0, :cond_1

    if-eqz v3, :cond_22

    .line 1000
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mLteDataServicePref:Landroid/preference/Preference;

    invoke-virtual {p2, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 1005
    :goto_4
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/android/phone/MobileNetworkSettings;->hideEnhanced4gLteSettings(Landroid/content/Context;Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1006
    const-string/jumbo v0, "enhanced_4g_lte"

    invoke-virtual {p2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1007
    if-eqz v0, :cond_2

    .line 1008
    invoke-virtual {p2, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 1012
    :cond_2
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCallingCategory()V

    .line 1015
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1016
    const v3, 0x1120031

    .line 1015
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 1017
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUm:Landroid/os/UserManager;

    invoke-virtual {v3}, Landroid/os/UserManager;->isAdminUser()Z

    move-result v3

    if-eqz v3, :cond_3

    xor-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_3

    .line 1018
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUm:Landroid/os/UserManager;

    const-string/jumbo v3, "no_config_cell_broadcasts"

    invoke-virtual {v0, v3}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v0

    .line 1017
    if-eqz v0, :cond_4

    .line 1019
    :cond_3
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 1020
    const-string/jumbo v3, "cell_broadcast_settings"

    invoke-virtual {p0, v3}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    .line 1021
    if-eqz v3, :cond_4

    .line 1022
    invoke-virtual {v0, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 1027
    :cond_4
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1028
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1029
    invoke-direct {p0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->UpdatePreferredNetworkModeSummary(I)V

    .line 1030
    invoke-direct {p0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->UpdateEnabledNetworksValueAndSummary(I)V

    .line 1032
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mHandler:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

    invoke-virtual {v3, v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    .line 1044
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->is4gLtePrefEnabled(Landroid/content/Context;Landroid/os/PersistableBundle;)Z

    move-result v1

    .line 1047
    const-string/jumbo v0, "enhanced_4g_lte_title_variant_bool"

    .line 1046
    invoke-virtual {v5, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1048
    if-eqz v0, :cond_23

    .line 1049
    const v0, 0x7f0b0388

    .line 1052
    :goto_5
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v3, p4}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 1053
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v3, p4}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 1054
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {v3, v0}, Landroid/preference/SwitchPreference;->setTitle(I)V

    .line 1055
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    if-eqz p4, :cond_5

    move v2, v1

    :cond_5
    invoke-virtual {v0, v2}, Landroid/preference/SwitchPreference;->setEnabled(Z)V

    .line 1056
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mLteDataServicePref:Landroid/preference/Preference;

    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1058
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    .line 1059
    const-string/jumbo v0, "cell_broadcast_settings"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1060
    if-eqz v0, :cond_6

    .line 1061
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1063
    :cond_6
    const-string/jumbo v0, "category_gsm_apn_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1064
    if-eqz v0, :cond_7

    .line 1065
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1067
    :cond_7
    const-string/jumbo v0, "category_cdma_apn_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1068
    if-eqz v0, :cond_8

    .line 1069
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1071
    :cond_8
    const-string/jumbo v0, "network_operators_category_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1072
    if-eqz v0, :cond_9

    .line 1073
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1075
    :cond_9
    const-string/jumbo v0, "carrier_settings_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1076
    if-eqz v0, :cond_a

    .line 1077
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1079
    :cond_a
    const-string/jumbo v0, "cdma_system_select_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1080
    if-eqz v0, :cond_b

    .line 1081
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1083
    :cond_b
    const-string/jumbo v0, "calling"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 1084
    if-eqz v0, :cond_c

    .line 1085
    invoke-virtual {v0, p4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 1087
    :cond_c
    return-void

    :cond_d
    move v0, v2

    .line 833
    goto/16 :goto_0

    .line 849
    :cond_e
    iget-object v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    invoke-virtual {v4, v3}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_f
    move v3, v2

    .line 860
    goto/16 :goto_2

    .line 867
    :cond_10
    const-string/jumbo v3, "hide_preferred_network_type_bool"

    invoke-virtual {v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 869
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    .line 867
    if-eqz v3, :cond_13

    .line 870
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v3

    if-nez v3, :cond_13

    .line 872
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 873
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 875
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    .line 876
    const/4 v4, 0x2

    if-ne v3, v4, :cond_11

    .line 877
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p0, p2, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCdmaOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V

    .line 886
    :goto_6
    sget v1, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    goto/16 :goto_3

    .line 878
    :cond_11
    if-ne v3, v1, :cond_12

    .line 879
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    invoke-direct {p0, p0, p2, p3, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateGsmUmtsOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V

    goto :goto_6

    .line 881
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unexpected phone type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 888
    :cond_13
    const-string/jumbo v3, "world_phone_bool"

    .line 887
    invoke-virtual {v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 889
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 892
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {v1, p0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 894
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p0, p2, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCdmaOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V

    .line 895
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    invoke-direct {p0, p0, p2, p3, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateGsmUmtsOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V

    move v1, v4

    goto/16 :goto_3

    .line 897
    :cond_14
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-virtual {p2, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 898
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    .line 899
    const/4 v6, 0x2

    if-ne v3, v6, :cond_18

    .line 901
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 902
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "lte_service_forced"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 900
    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 905
    if-eqz v0, :cond_15

    .line 906
    if-nez v1, :cond_17

    .line 907
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v7}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 909
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v8}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 939
    :cond_15
    :goto_7
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p0, p2, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCdmaOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V

    .line 986
    :goto_8
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isWorldMode()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 987
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 988
    const v3, 0x7f070046

    .line 987
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 989
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 990
    const v3, 0x7f070047

    .line 989
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 992
    :cond_16
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, p0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 993
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "settingsNetworkMode: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    move v1, v4

    goto/16 :goto_3

    .line 912
    :cond_17
    packed-switch v4, :pswitch_data_0

    .line 931
    :pswitch_0
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v7}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 933
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v8}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_7

    .line 916
    :pswitch_1
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 917
    const v3, 0x7f070060

    .line 916
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 918
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 919
    const v3, 0x7f070061

    .line 918
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_7

    .line 925
    :pswitch_2
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 926
    const v3, 0x7f070062

    .line 925
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 927
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 928
    const v3, 0x7f070063

    .line 927
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_7

    .line 941
    :cond_18
    if-ne v3, v1, :cond_21

    .line 942
    sget-boolean v1, Landroid/os/Build;->IS_VZW:Z

    if-eqz v1, :cond_19

    .line 943
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 944
    const v3, 0x7f07005c

    .line 943
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 945
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 946
    const v3, 0x7f07005d

    .line 945
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 982
    :goto_9
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    invoke-direct {p0, p0, p2, p3, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateGsmUmtsOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V

    goto :goto_8

    .line 947
    :cond_19
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->isSupportTdscdma()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 948
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 949
    const v3, 0x7f070064

    .line 948
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 950
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 951
    const v3, 0x7f070065

    .line 950
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_9

    .line 952
    :cond_1a
    const-string/jumbo v1, "prefer_2g_bool"

    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    .line 953
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0e0016

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 952
    if-eqz v1, :cond_1b

    .line 954
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 955
    const v3, 0x7f070059

    .line 954
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 956
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 957
    const v3, 0x7f07005a

    .line 956
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_9

    .line 958
    :cond_1b
    const-string/jumbo v1, "prefer_2g_bool"

    invoke-virtual {v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 959
    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z

    if-eqz v1, :cond_1c

    .line 960
    const v1, 0x7f070055

    .line 962
    :goto_a
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v3, v1}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 963
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 964
    const v3, 0x7f070056

    .line 963
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto :goto_9

    .line 961
    :cond_1c
    const v1, 0x7f070054

    goto :goto_a

    .line 965
    :cond_1d
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0e0016

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-nez v1, :cond_1e

    .line 966
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 967
    const v3, 0x7f070057

    .line 966
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 968
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 969
    const v3, 0x7f070058

    .line 968
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto/16 :goto_9

    .line 970
    :cond_1e
    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mIsGlobalCdma:Z

    if-eqz v1, :cond_1f

    .line 971
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v7}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 973
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v1, v8}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto/16 :goto_9

    .line 976
    :cond_1f
    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z

    if-eqz v1, :cond_20

    const v1, 0x7f07005c

    .line 978
    :goto_b
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v3, v1}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 979
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 980
    const v3, 0x7f07005d

    .line 979
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    goto/16 :goto_9

    .line 977
    :cond_20
    const v1, 0x7f07005b

    goto :goto_b

    .line 984
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unexpected phone type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1002
    :cond_22
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v3, "keep ltePref"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    .line 1050
    :cond_23
    const v0, 0x7f0b0387

    goto/16 :goto_5

    .line 912
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private updateBodyBasicFields(Landroid/app/Activity;Landroid/preference/PreferenceScreen;IZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 769
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 771
    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    .line 772
    if-eqz v1, :cond_0

    .line 774
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 777
    :cond_0
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 778
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 779
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    invoke-virtual {p2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 782
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    invoke-virtual {v1, p3}, Lcom/android/phone/MobileDataPreference;->initialize(I)V

    .line 783
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    invoke-virtual {v1, p3}, Lcom/android/phone/DataUsagePreference;->initialize(I)V

    .line 785
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    invoke-virtual {v1, p4}, Lcom/android/phone/MobileDataPreference;->setEnabled(Z)V

    .line 786
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v1, p4}, Lcom/android/phone/RestrictedSwitchPreference;->setEnabled(Z)V

    .line 787
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    invoke-virtual {v1, p4}, Lcom/android/phone/DataUsagePreference;->setEnabled(Z)V

    .line 790
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getDataRoamingEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/phone/RestrictedSwitchPreference;->setChecked(Z)V

    .line 791
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v1, v3}, Lcom/android/phone/RestrictedSwitchPreference;->setDisabledByAdmin(Z)V

    .line 792
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v1}, Lcom/android/phone/RestrictedSwitchPreference;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 794
    const-string/jumbo v1, "no_data_roaming"

    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v2

    .line 793
    invoke-static {v0, v1, v2}, Lcom/android/settingslib/RestrictedLockUtils;->hasBaseUserRestriction(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 795
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v0, v3}, Lcom/android/phone/RestrictedSwitchPreference;->setEnabled(Z)V

    .line 801
    :cond_1
    :goto_0
    return-void

    .line 797
    :cond_2
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    .line 798
    const-string/jumbo v1, "no_data_roaming"

    .line 797
    invoke-virtual {v0, v1}, Lcom/android/phone/RestrictedSwitchPreference;->checkRestrictionAndSetDisabled(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private updateCallingCategory()V
    .locals 2

    .prologue
    .line 1658
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    if-nez v0, :cond_0

    .line 1659
    return-void

    .line 1662
    :cond_0
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateWiFiCallState()V

    .line 1663
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateVideoCallState()V

    .line 1668
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0}, Landroid/preference/PreferenceCategory;->getPreferenceCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 1669
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 1673
    :goto_0
    return-void

    .line 1671
    :cond_1
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_0
.end method

.method private updateCdmaOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V
    .locals 1

    .prologue
    .line 1819
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    if-nez v0, :cond_0

    .line 1820
    new-instance v0, Lcom/android/phone/CdmaOptions;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/phone/CdmaOptions;-><init>(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;Lcom/android/internal/telephony/Phone;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    .line 1824
    :goto_0
    return-void

    .line 1822
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    invoke-virtual {v0, p3}, Lcom/android/phone/CdmaOptions;->update(Lcom/android/internal/telephony/Phone;)V

    goto :goto_0
.end method

.method private updateGsmUmtsOptions(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V
    .locals 1

    .prologue
    .line 1807
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

    if-nez v0, :cond_0

    .line 1808
    new-instance v0, Lcom/android/phone/GsmUmtsOptions;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/android/phone/GsmUmtsOptions;-><init>(Landroid/preference/PreferenceFragment;Landroid/preference/PreferenceScreen;ILcom/android/phone/INetworkQueryService;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

    .line 1812
    :goto_0
    return-void

    .line 1810
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

    invoke-virtual {v0, p3, p4}, Lcom/android/phone/GsmUmtsOptions;->update(ILcom/android/phone/INetworkQueryService;)V

    goto :goto_0
.end method

.method private updatePhone(I)V
    .locals 4

    .prologue
    .line 560
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, p1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    .line 562
    if-eqz v0, :cond_0

    .line 564
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    .line 563
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 566
    :cond_0
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    if-nez v1, :cond_1

    .line 568
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 570
    :cond_1
    const-string/jumbo v1, "NetworkSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updatePhone:- slotId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, " sir="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    return-void
.end method

.method private updatePreferredNetworkUIFromDb()V
    .locals 4

    .prologue
    .line 1310
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 1313
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1314
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "preferred_network_mode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1315
    sget v2, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 1312
    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updatePreferredNetworkUIFromDb: settingsNetworkMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1322
    invoke-direct {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->UpdatePreferredNetworkModeSummary(I)V

    .line 1323
    invoke-direct {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->UpdateEnabledNetworksValueAndSummary(I)V

    .line 1325
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1326
    return-void
.end method

.method private updateVideoCallState()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 1623
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    if-nez v0, :cond_1

    .line 1624
    :cond_0
    return-void

    .line 1627
    :cond_1
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    .line 1628
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    .line 1627
    invoke-virtual {v0, v2}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1632
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1633
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDevice(Landroid/content/Context;)Z

    move-result v2

    .line 1632
    if-eqz v2, :cond_5

    .line 1635
    const-string/jumbo v2, "ignore_data_enabled_changed_for_video_calls"

    .line 1634
    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1636
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mDcTracker:Lcom/android/internal/telephony/dataconnection/DcTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/dataconnection/DcTracker;->isDataEnabled()Z

    move-result v0

    .line 1632
    if-eqz v0, :cond_5

    .line 1637
    :cond_2
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {v0}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v2

    .line 1638
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v2}, Landroid/preference/SwitchPreference;->setEnabled(Z)V

    .line 1639
    if-eqz v2, :cond_4

    .line 1640
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    .line 1641
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1640
    invoke-virtual {v0, v3}, Lcom/android/phone/PhoneInterfaceManager;->isVideoCallingEnabled(Ljava/lang/String;)Z

    move-result v0

    .line 1642
    :goto_0
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v3, v0}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 1643
    if-eqz v2, :cond_3

    .line 1644
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, p0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 1650
    :cond_3
    :goto_1
    if-eqz v1, :cond_6

    .line 1651
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 1655
    :goto_2
    return-void

    :cond_4
    move v0, v1

    .line 1641
    goto :goto_0

    .line 1647
    :cond_5
    const/4 v1, 0x1

    goto :goto_1

    .line 1653
    :cond_6
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_2
.end method

.method private updateWiFiCallState()V
    .locals 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v6, 0x0

    .line 1563
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    if-nez v2, :cond_1

    .line 1564
    :cond_0
    return-void

    .line 1569
    :cond_1
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/telecom/TelecomManager;->from(Landroid/content/Context;)Landroid/telecom/TelecomManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->getSimCallManager()Landroid/telecom/PhoneAccountHandle;

    move-result-object v2

    .line 1571
    sget-boolean v3, Landroid/os/Build;->IS_VZW:Z

    if-eqz v3, :cond_3

    .line 1615
    :cond_2
    :goto_0
    if-eqz v0, :cond_6

    .line 1616
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 1620
    :goto_1
    return-void

    .line 1573
    :cond_3
    if-eqz v2, :cond_4

    .line 1575
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 1574
    invoke-static {v3, v2}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->buildPhoneAccountConfigureIntent(Landroid/content/Context;Landroid/telecom/PhoneAccountHandle;)Landroid/content/Intent;

    move-result-object v2

    .line 1576
    if-eqz v2, :cond_2

    .line 1577
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 1578
    invoke-virtual {v3, v2, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    .line 1579
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1580
    iget-object v5, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0, v3}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 1581
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v6}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 1582
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    move v0, v1

    goto :goto_0

    .line 1589
    :cond_4
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1590
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice(Landroid/content/Context;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .line 1589
    if-nez v2, :cond_2

    .line 1593
    const v0, 0x1040684

    .line 1594
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1595
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v2}, Lcom/android/phone/RestrictedSwitchPreference;->isChecked()Z

    move-result v2

    .line 1596
    iget-object v3, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/android/ims/ImsManager;->getWfcMode(Landroid/content/Context;Z)I

    move-result v2

    .line 1597
    packed-switch v2, :pswitch_data_0

    .line 1609
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Unexpected WFC mode value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1612
    :cond_5
    :goto_2
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-virtual {v2, v0}, Landroid/preference/Preference;->setSummary(I)V

    move v0, v1

    goto/16 :goto_0

    .line 1599
    :pswitch_0
    const v0, 0x1040662

    .line 1600
    goto :goto_2

    .line 1602
    :pswitch_1
    const v0, 0x1040661

    .line 1604
    goto :goto_2

    .line 1606
    :pswitch_2
    const v0, 0x1040663

    .line 1607
    goto :goto_2

    .line 1618
    :cond_6
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    goto/16 :goto_1

    .line 1597
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .prologue
    .line 682
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 683
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->initializeSubscriptions()V

    .line 684
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .prologue
    .line 1545
    packed-switch p1, :pswitch_data_0

    .line 1560
    :cond_0
    :goto_0
    return-void

    .line 1548
    :pswitch_0
    const-string/jumbo v0, "exit_ecm_result"

    const/4 v1, 0x0

    .line 1547
    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1549
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1551
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mClickedPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Lcom/android/phone/CdmaOptions;->showDialog(Landroid/preference/Preference;)V

    goto :goto_0

    .line 1545
    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_0
    .end packed-switch
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .prologue
    .line 706
    const-string/jumbo v0, "onConfigurationChanged enter"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 707
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-eqz v0, :cond_0

    .line 708
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    if-eqz v0, :cond_0

    .line 709
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 710
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 712
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 713
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .prologue
    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 596
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onCreate:+"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 599
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    .line 600
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 601
    :cond_0
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onCreate:- with no valid activity."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    return-void

    .line 605
    :cond_1
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

    invoke-direct {v0, p0, v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;)V

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mHandler:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

    .line 606
    const-string/jumbo v0, "user"

    invoke-virtual {v1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUm:Landroid/os/UserManager;

    .line 607
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 609
    const-string/jumbo v0, "phone"

    .line 608
    invoke-virtual {v1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 611
    if-eqz p1, :cond_2

    .line 612
    const-string/jumbo v0, "expand_advanced_fields"

    invoke-virtual {p1, v0, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mExpandAdvancedFields:Z

    .line 615
    :cond_2
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->bindNetworkQueryService()V

    .line 617
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUm:Landroid/os/UserManager;

    const-string/jumbo v2, "no_config_mobile_networks"

    invoke-virtual {v0, v2}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 618
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUnavailable:Z

    .line 619
    const v0, 0x7f04005b

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setContentView(I)V

    .line 620
    return-void

    .line 623
    :cond_3
    const v0, 0x7f06000c

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->addPreferencesFromResource(I)V

    .line 625
    const-string/jumbo v0, "enhanced_4g_lte"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    .line 626
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, p0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 628
    const-string/jumbo v0, "calling"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceCategory;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCallingCategory:Landroid/preference/PreferenceCategory;

    .line 629
    const-string/jumbo v0, "wifi_calling_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    .line 630
    const-string/jumbo v0, "video_calling_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    .line 631
    const-string/jumbo v0, "mobile_data_enable"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/MobileDataPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    .line 632
    const-string/jumbo v0, "data_usage_summary"

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/DataUsagePreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    .line 635
    :try_start_0
    const-string/jumbo v0, "com.android.systemui"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 636
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string/jumbo v3, "config_show4GForLTE"

    .line 637
    const-string/jumbo v4, "bool"

    const-string/jumbo v5, "com.android.systemui"

    .line 636
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 638
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 645
    :goto_0
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    .line 648
    const-string/jumbo v0, "button_roaming_key"

    .line 647
    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/RestrictedSwitchPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    .line 650
    const-string/jumbo v0, "preferred_network_mode_key"

    .line 649
    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    .line 652
    const-string/jumbo v0, "enabled_networks_key"

    .line 651
    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    .line 654
    const-string/jumbo v0, "advanced_options"

    .line 653
    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/AdvancedOptionsPreference;

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mAdvancedOptions:Lcom/android/phone/AdvancedOptionsPreference;

    .line 655
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/RestrictedSwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 657
    const-string/jumbo v0, "cdma_lte_data_service_key"

    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mLteDataServicePref:Landroid/preference/Preference;

    .line 659
    const-string/jumbo v0, "carrier_settings_euicc_key"

    invoke-virtual {v2, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    .line 660
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 663
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoCountMax()I

    move-result v0

    .line 664
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mActiveSubInfos:Ljava/util/List;

    .line 666
    new-instance v0, Landroid/content/IntentFilter;

    .line 667
    const-string/jumbo v2, "android.intent.action.RADIO_TECHNOLOGY"

    .line 666
    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 668
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 670
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onCreate:-"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    return-void

    .line 639
    :catch_0
    move-exception v0

    .line 640
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v2, "NameNotFoundException for show4GFotLTE"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    iput-boolean v6, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mShow4GForLTE:Z

    goto :goto_0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .prologue
    .line 676
    const v0, 0x1090049

    .line 677
    const/4 v1, 0x0

    .line 676
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 697
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->unbindNetworkQueryService()V

    .line 698
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onDestroy()V

    .line 699
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 700
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 702
    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 1685
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 1686
    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 1698
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 1699
    const/4 v0, 0x1

    return v0

    .line 1701
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPause()V
    .locals 3

    .prologue
    .line 1091
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onPause()V

    .line 1092
    const-string/jumbo v0, "onPause:+"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1094
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 1096
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 1097
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mOnSubscriptionsChangeListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 1096
    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 1098
    const-string/jumbo v0, "onPause:-"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1099
    return-void
.end method

.method public onPositiveButtonClick(Landroid/app/DialogFragment;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 328
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->setDataRoamingEnabled(Z)V

    .line 329
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v0, v1}, Lcom/android/phone/RestrictedSwitchPreference;->setChecked(Z)V

    .line 330
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1110
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 1111
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    if-ne p1, v0, :cond_1

    .line 1114
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1116
    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1118
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1119
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1120
    sget v4, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 1117
    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 1121
    if-eq v0, v2, :cond_0

    .line 1124
    packed-switch v0, :pswitch_data_0

    .line 1152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid Network Mode ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ") chosen. Ignore."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->loge(Ljava/lang/String;)V

    .line 1153
    return v6

    .line 1157
    :pswitch_0
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1158
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1156
    invoke-static {v2, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1161
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mHandler:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

    invoke-virtual {v2, v5}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    .line 1246
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBody()V

    .line 1248
    return v6

    .line 1164
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    if-ne p1, v0, :cond_2

    .line 1165
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1167
    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1168
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "buttonNetworkMode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1170
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1171
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1172
    sget v4, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 1169
    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 1173
    if-eq v0, v2, :cond_0

    .line 1176
    packed-switch v0, :pswitch_data_1

    .line 1198
    :pswitch_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid Network Mode ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ") chosen. Ignore."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->loge(Ljava/lang/String;)V

    .line 1199
    return v6

    .line 1202
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->UpdateEnabledNetworksValueAndSummary(I)V

    .line 1205
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1204
    invoke-static {v2, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1209
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mHandler:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;

    invoke-virtual {v2, v5}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 1212
    :cond_2
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    if-ne p1, v0, :cond_3

    .line 1213
    check-cast p1, Landroid/preference/SwitchPreference;

    .line 1214
    invoke-virtual {p1}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1215
    invoke-virtual {p1, v0}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 1216
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 1217
    invoke-virtual {p1}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v1

    .line 1216
    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->setEnhanced4gLteModeSetting(Landroid/content/Context;Z)V

    goto/16 :goto_0

    .line 1218
    :cond_3
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    if-ne p1, v0, :cond_5

    .line 1219
    const-string/jumbo v0, "onPreferenceTreeClick: preference == mButtonDataRoam."

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->log(Ljava/lang/String;)V

    .line 1222
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    invoke-virtual {v0}, Lcom/android/phone/RestrictedSwitchPreference;->isChecked()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1224
    iput-boolean v5, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mOkClicked:Z

    .line 1225
    new-instance v0, Lcom/android/phone/RoamingDialogFragment;

    invoke-direct {v0}, Lcom/android/phone/RoamingDialogFragment;-><init>()V

    .line 1226
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string/jumbo v2, "RoamingDialogFragment"

    invoke-virtual {v0, v1, v2}, Lcom/android/phone/RoamingDialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 1228
    return v5

    .line 1230
    :cond_4
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, v5}, Lcom/android/internal/telephony/Phone;->setDataRoamingEnabled(Z)V

    .line 1232
    return v6

    .line 1233
    :cond_5
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    if-ne p1, v0, :cond_0

    .line 1236
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {v0}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1237
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneInterfaceManager;->enableVideoCalling(Z)V

    .line 1238
    return v6

    .line 1240
    :cond_6
    const-string/jumbo v0, "mVideoCallingPref should be disabled if mButton4glte is not checked."

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->loge(Ljava/lang/String;)V

    .line 1241
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v5}, Landroid/preference/SwitchPreference;->setEnabled(Z)V

    .line 1242
    return v5

    .line 1124
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    .line 1176
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x1

    .line 347
    invoke-direct {p0, p1, p2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->sendMetricsEventPreferenceClicked(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)V

    .line 350
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 351
    invoke-virtual {p2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "enhanced_4g_lte"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 352
    return v4

    .line 353
    :cond_0
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

    if-eqz v2, :cond_1

    .line 354
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mGsmUmtsOptions:Lcom/android/phone/GsmUmtsOptions;

    invoke-virtual {v2, p2}, Lcom/android/phone/GsmUmtsOptions;->preferenceTreeClick(Landroid/preference/Preference;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 355
    return v4

    .line 356
    :cond_1
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    if-eqz v2, :cond_3

    .line 357
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mCdmaOptions:Lcom/android/phone/CdmaOptions;

    invoke-virtual {v2, p2}, Lcom/android/phone/CdmaOptions;->preferenceTreeClick(Landroid/preference/Preference;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 358
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 360
    iput-object p2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mClickedPreference:Landroid/preference/Preference;

    .line 364
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v2, "com.android.internal.intent.action.ACTION_SHOW_NOTICE_ECM_BLOCK_OTHERS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 365
    const/16 v1, 0x11

    .line 363
    invoke-virtual {p0, v0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 367
    :cond_2
    return v4

    .line 368
    :cond_3
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    if-ne p2, v2, :cond_4

    .line 371
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 372
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "preferred_network_mode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 373
    sget v2, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 370
    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 374
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonPreferredNetworkMode:Landroid/preference/ListPreference;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 375
    return v4

    .line 376
    :cond_4
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mLteDataServicePref:Landroid/preference/Preference;

    if-ne p2, v2, :cond_8

    .line 378
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 379
    const-string/jumbo v2, "setup_prepaid_data_service_url"

    .line 377
    invoke-static {v0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 380
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 381
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    .line 382
    if-nez v0, :cond_5

    .line 383
    const-string/jumbo v0, ""

    .line 385
    :cond_5
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    move-object v0, v1

    .line 387
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 388
    invoke-virtual {p0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->startActivity(Landroid/content/Intent;)V

    .line 392
    :goto_1
    return v4

    .line 386
    :cond_6
    new-array v1, v4, [Ljava/lang/CharSequence;

    aput-object v0, v1, v5

    invoke-static {v2, v1}, Landroid/text/TextUtils;->expandTemplate(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 390
    :cond_7
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "Missing SETUP_PREPAID_DATA_SERVICE_URL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 393
    :cond_8
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    if-ne p2, v1, :cond_9

    .line 395
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "preferred_network_mode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 397
    sget v2, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->preferredNetworkMode:I

    .line 394
    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 398
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonEnabledNetworks:Landroid/preference/ListPreference;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 399
    return v4

    .line 400
    :cond_9
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    if-ne p2, v0, :cond_a

    .line 402
    return v4

    .line 403
    :cond_a
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mEuiccSettingsPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_b

    .line 404
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.telephony.euicc.action.MANAGE_EMBEDDED_SUBSCRIPTIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {p0, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->startActivity(Landroid/content/Intent;)V

    .line 406
    return v4

    .line 407
    :cond_b
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mWiFiCallingPref:Landroid/preference/Preference;

    if-eq p2, v0, :cond_c

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mVideoCallingPref:Landroid/preference/SwitchPreference;

    if-ne p2, v0, :cond_d

    .line 409
    :cond_c
    return v5

    .line 408
    :cond_d
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mMobileDataPref:Lcom/android/phone/MobileDataPreference;

    if-eq p2, v0, :cond_c

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mDataUsagePref:Lcom/android/phone/DataUsagePreference;

    if-eq p2, v0, :cond_c

    .line 410
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mAdvancedOptions:Lcom/android/phone/AdvancedOptionsPreference;

    if-ne p2, v0, :cond_e

    .line 411
    iput-boolean v4, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mExpandAdvancedFields:Z

    .line 412
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateBody()V

    .line 413
    return v4

    .line 418
    :cond_e
    invoke-virtual {p1, v5}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 420
    return v5
.end method

.method public onResume()V
    .locals 4

    .prologue
    .line 717
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onResume()V

    .line 718
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onResume:+"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    iget-boolean v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mUnavailable:Z

    if-eqz v0, :cond_0

    .line 721
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onResume:- ignore mUnavailable == false"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    return-void

    .line 725
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 726
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 727
    :cond_1
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onResume:- with no valid activity."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    return-void

    .line 732
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 737
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButtonDataRoam:Lcom/android/phone/RestrictedSwitchPreference;

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getDataRoamingEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/phone/RestrictedSwitchPreference;->setChecked(Z)V

    .line 739
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    const-string/jumbo v2, "preferred_network_mode_key"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    if-nez v1, :cond_3

    .line 740
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    const-string/jumbo v2, "enabled_networks_key"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 741
    :cond_3
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updatePreferredNetworkUIFromDb()V

    .line 744
    :cond_4
    invoke-static {v0}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 745
    invoke-static {v0}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice(Landroid/content/Context;)Z

    move-result v1

    .line 744
    if-eqz v1, :cond_5

    .line 746
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v3, 0x20

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 750
    :cond_5
    invoke-static {v0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 751
    invoke-static {v0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 752
    :goto_0
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mButton4glte:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, v0}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 755
    invoke-direct {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->updateCallingCategory()V

    .line 757
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mOnSubscriptionsChangeListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 759
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onResume:-"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    return-void

    .line 750
    :cond_6
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 587
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 591
    const-string/jumbo v0, "expand_advanced_fields"

    iget-boolean v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->mExpandAdvancedFields:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 592
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 334
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getListView()Landroid/widget/ListView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 335
    invoke-virtual {p0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 337
    :cond_0
    return-void
.end method
