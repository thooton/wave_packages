.class public Lcom/android/phone/CarrierConfigLoader;
.super Lcom/android/internal/telephony/ICarrierConfigLoader$Stub;
.source "CarrierConfigLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/CarrierConfigLoader$1;,
        Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;,
        Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;
    }
.end annotation


# static fields
.field private static sInstance:Lcom/android/phone/CarrierConfigLoader;


# instance fields
.field private final mBootReceiver:Landroid/content/BroadcastReceiver;

.field private mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

.field private mConfigFromDefaultApp:[Landroid/os/PersistableBundle;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mHasSentConfigChange:[Z

.field private final mPackageReceiver:Landroid/content/BroadcastReceiver;

.field private final mPlatformCarrierConfigPackage:Ljava/lang/String;

.field private mServiceConnection:[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;


# direct methods
.method static synthetic -get0(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromDefaultApp:[Landroid/os/PersistableBundle;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/phone/CarrierConfigLoader;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/phone/CarrierConfigLoader;)[Z
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHasSentConfigChange:[Z

    return-object v0
.end method

.method static synthetic -get5(Lcom/android/phone/CarrierConfigLoader;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mPlatformCarrierConfigPackage:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mServiceConnection:[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/PersistableBundle;
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Lcom/android/phone/CarrierConfigLoader;->restoreConfigFromXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/CarrierConfigLoader;I)Landroid/service/carrier/CarrierIdentifier;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getCarrierIdForPhoneId(I)Landroid/service/carrier/CarrierIdentifier;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap10(Lcom/android/phone/CarrierConfigLoader;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->updateConfigForPhoneId(I)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;IILjava/lang/String;)Z
    .locals 1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/phone/CarrierConfigLoader;->bindToConfigPackage(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap3(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->clearCachedConfigForPackage(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap4(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getCarrierPackageForPhoneId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap5(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getIccIdForPhoneId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap6(Lcom/android/phone/CarrierConfigLoader;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->broadcastConfigChangedIntent(I)V

    return-void
.end method

.method static synthetic -wrap7(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap8(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap9(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/phone/CarrierConfigLoader;->saveConfigToXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 386
    invoke-direct {p0}, Lcom/android/internal/telephony/ICarrierConfigLoader$Stub;-><init>()V

    .line 99
    new-instance v0, Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;

    invoke-direct {v0, p0, v4}, Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;-><init>(Lcom/android/phone/CarrierConfigLoader;Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;)V

    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mBootReceiver:Landroid/content/BroadcastReceiver;

    .line 101
    new-instance v0, Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;

    invoke-direct {v0, p0, v4}, Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;-><init>(Lcom/android/phone/CarrierConfigLoader;Lcom/android/phone/CarrierConfigLoader$ConfigLoaderBroadcastReceiver;)V

    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mPackageReceiver:Landroid/content/BroadcastReceiver;

    .line 158
    new-instance v0, Lcom/android/phone/CarrierConfigLoader$1;

    invoke-direct {v0, p0}, Lcom/android/phone/CarrierConfigLoader$1;-><init>(Lcom/android/phone/CarrierConfigLoader;)V

    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    .line 387
    iput-object p1, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    .line 389
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    const v1, 0x7f0b0253

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 388
    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mPlatformCarrierConfigPackage:Ljava/lang/String;

    .line 391
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 392
    const-string/jumbo v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 393
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mBootReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 397
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 398
    const-string/jumbo v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 399
    const-string/jumbo v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 400
    const-string/jumbo v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 401
    const-string/jumbo v0, "package"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 402
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mPackageReceiver:Landroid/content/BroadcastReceiver;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    move-object v0, p1

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 404
    invoke-static {p1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    .line 405
    new-array v1, v0, [Landroid/os/PersistableBundle;

    iput-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromDefaultApp:[Landroid/os/PersistableBundle;

    .line 406
    new-array v1, v0, [Landroid/os/PersistableBundle;

    iput-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    .line 407
    new-array v1, v0, [Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    iput-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mServiceConnection:[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    .line 408
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHasSentConfigChange:[Z

    .line 410
    const-string/jumbo v0, "carrier_config"

    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 411
    const-string/jumbo v0, "CarrierConfigLoader has started"

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 412
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 413
    return-void
.end method

.method private bindToConfigPackage(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 4

    .prologue
    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Binding to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " for phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 445
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.service.carrier.CarrierService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 446
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 447
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mServiceConnection:[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    new-instance v2, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    invoke-direct {v2, p0, p2, p3, p4}, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;-><init>(Lcom/android/phone/CarrierConfigLoader;IILjava/lang/String;)V

    aput-object v2, v1, p2

    .line 449
    :try_start_0
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader;->mServiceConnection:[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    aget-object v2, v2, p2

    .line 450
    const/4 v3, 0x1

    .line 449
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    return v0

    .line 451
    :catch_0
    move-exception v0

    .line 452
    const/4 v0, 0x0

    return v0
.end method

.method private broadcastConfigChangedIntent(I)V
    .locals 2

    .prologue
    .line 433
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 434
    const/high16 v1, 0x5000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 436
    invoke-static {v0, p1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 437
    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/app/ActivityManager;->broadcastStickyIntent(Landroid/content/Intent;I)V

    .line 438
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHasSentConfigChange:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 439
    return-void
.end method

.method private clearCachedConfigForPackage(Ljava/lang/String;)Z
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v0, 0x0

    .line 643
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 644
    new-instance v2, Lcom/android/phone/CarrierConfigLoader$2;

    invoke-direct {v2, p0, p1}, Lcom/android/phone/CarrierConfigLoader$2;-><init>(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 653
    if-eqz v1, :cond_0

    array-length v2, v1

    if-ge v2, v6, :cond_1

    :cond_0
    return v0

    .line 654
    :cond_1
    array-length v2, v1

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v3, v1, v0

    .line 655
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "deleting "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 656
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 654
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 658
    :cond_2
    return v6
.end method

.method private getCarrierIdForPhoneId(I)Landroid/service/carrier/CarrierIdentifier;
    .locals 9

    .prologue
    const/4 v8, 0x3

    .line 457
    const-string/jumbo v1, ""

    .line 458
    const-string/jumbo v2, ""

    .line 459
    const-string/jumbo v4, ""

    .line 460
    const-string/jumbo v5, ""

    .line 461
    const-string/jumbo v6, ""

    .line 462
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorNameForPhone(I)Ljava/lang/String;

    move-result-object v3

    .line 463
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v0

    .line 465
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v8, :cond_0

    .line 466
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 467
    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 469
    :cond_0
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 470
    if-eqz v0, :cond_1

    .line 471
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubscriberId()Ljava/lang/String;

    move-result-object v4

    .line 472
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object v5

    .line 473
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getGroupIdLevel2()Ljava/lang/String;

    move-result-object v6

    .line 476
    :cond_1
    new-instance v0, Landroid/service/carrier/CarrierIdentifier;

    invoke-direct/range {v0 .. v6}, Landroid/service/carrier/CarrierIdentifier;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private getCarrierPackageForPhoneId(I)Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 481
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 483
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.service.carrier.CarrierService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 481
    invoke-virtual {v0, v1, p1}, Landroid/telephony/TelephonyManager;->getCarrierPackageNamesForIntentAndPhone(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 484
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 485
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 487
    :cond_0
    return-object v4
.end method

.method private getFilenameForConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 663
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "carrierconfig-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getIccIdForPhoneId(I)Ljava/lang/String;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 492
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 493
    return-object v1

    .line 495
    :cond_0
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 496
    if-nez v0, :cond_1

    .line 497
    return-object v1

    .line 499
    :cond_1
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getPackageVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 669
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 670
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    .line 671
    :catch_0
    move-exception v0

    .line 672
    const/4 v0, 0x0

    return-object v0
.end method

.method static init(Landroid/content/Context;)Lcom/android/phone/CarrierConfigLoader;
    .locals 4

    .prologue
    .line 422
    const-class v1, Lcom/android/phone/CarrierConfigLoader;

    monitor-enter v1

    .line 423
    :try_start_0
    sget-object v0, Lcom/android/phone/CarrierConfigLoader;->sInstance:Lcom/android/phone/CarrierConfigLoader;

    if-nez v0, :cond_0

    .line 424
    new-instance v0, Lcom/android/phone/CarrierConfigLoader;

    invoke-direct {v0, p0}, Lcom/android/phone/CarrierConfigLoader;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/phone/CarrierConfigLoader;->sInstance:Lcom/android/phone/CarrierConfigLoader;

    .line 428
    :goto_0
    sget-object v0, Lcom/android/phone/CarrierConfigLoader;->sInstance:Lcom/android/phone/CarrierConfigLoader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 426
    :cond_0
    :try_start_1
    const-string/jumbo v0, "CarrierConfigLoader"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "init() called multiple times!  sInstance = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/android/phone/CarrierConfigLoader;->sInstance:Lcom/android/phone/CarrierConfigLoader;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 422
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 873
    const-string/jumbo v0, "CarrierConfigLoader"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 877
    const-string/jumbo v0, "CarrierConfigLoader"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    return-void
.end method

.method private printConfig(Landroid/os/PersistableBundle;Ljava/io/PrintWriter;Ljava/lang/String;)V
    .locals 5

    .prologue
    .line 792
    new-instance v1, Lcom/android/internal/util/IndentingPrintWriter;

    const-string/jumbo v0, "    "

    invoke-direct {v1, p2, v0}, Lcom/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 793
    if-nez p1, :cond_0

    .line 794
    invoke-virtual {v1}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()V

    .line 795
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, " : null "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 796
    return-void

    .line 798
    :cond_0
    invoke-virtual {v1}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()V

    .line 799
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, " : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 800
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/os/PersistableBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 801
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 802
    invoke-virtual {v1}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()V

    .line 803
    invoke-virtual {v1}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()V

    .line 804
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 805
    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, [Ljava/lang/Object;

    if-eqz v3, :cond_1

    .line 806
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 807
    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 806
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 808
    :cond_1
    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, [I

    if-eqz v3, :cond_2

    .line 809
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 811
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 814
    :cond_3
    return-void
.end method

.method private restoreConfigFromXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/PersistableBundle;
    .locals 9

    .prologue
    const/4 v7, 0x2

    const/4 v1, 0x0

    .line 582
    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getPackageVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 583
    if-nez v2, :cond_0

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Failed to get package version for: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    .line 585
    return-object v1

    .line 587
    :cond_0
    if-eqz p1, :cond_1

    if-nez p2, :cond_2

    .line 588
    :cond_1
    const-string/jumbo v0, "Cannot restore config with null packageName or iccid."

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    .line 589
    return-object v1

    .line 591
    :cond_2
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 598
    :cond_3
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    .line 599
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {p0, p1, p2}, Lcom/android/phone/CarrierConfigLoader;->getFilenameForConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 598
    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 600
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 601
    const-string/jumbo v0, "utf-8"

    invoke-interface {v4, v3, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 604
    :cond_4
    :goto_0
    :try_start_1
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_5

    .line 606
    if-ne v1, v7, :cond_6

    const-string/jumbo v5, "package_version"

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 607
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    .line 608
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 609
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Saved version mismatch: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " vs "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 618
    :cond_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    move-object v1, v0

    .line 630
    :goto_1
    return-object v1

    .line 614
    :cond_6
    if-ne v1, v7, :cond_4

    const-string/jumbo v1, "bundle_data"

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 615
    invoke-static {v4}, Landroid/os/PersistableBundle;->restoreFromXml(Lorg/xmlpull/v1/XmlPullParser;)Landroid/os/PersistableBundle;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5

    move-result-object v0

    goto :goto_0

    .line 626
    :catch_0
    move-exception v0

    .line 627
    :goto_2
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    goto :goto_1

    .line 623
    :catch_1
    move-exception v0

    .line 624
    :goto_3
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    goto :goto_1

    .line 620
    :catch_2
    move-exception v0

    .line 621
    :goto_4
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    goto :goto_1

    .line 620
    :catch_3
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_4

    .line 623
    :catch_4
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_3

    .line 626
    :catch_5
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_2
.end method

.method private saveConfigToXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V
    .locals 5

    .prologue
    .line 517
    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 518
    :cond_0
    const-string/jumbo v0, "Cannot save config with null packageName or iccid."

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    .line 519
    return-void

    .line 526
    :cond_1
    if-eqz p4, :cond_2

    invoke-virtual {p4}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 527
    :cond_2
    return-void

    .line 530
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getPackageVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 531
    if-nez v0, :cond_4

    .line 532
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Failed to get package version for: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    .line 533
    return-void

    .line 535
    :cond_4
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 541
    :cond_5
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    .line 542
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {p0, p1, p2}, Lcom/android/phone/CarrierConfigLoader;->getFilenameForConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 541
    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 543
    new-instance v2, Lcom/android/internal/util/FastXmlSerializer;

    invoke-direct {v2}, Lcom/android/internal/util/FastXmlSerializer;-><init>()V

    .line 544
    const-string/jumbo v3, "utf-8"

    invoke-virtual {v2, v1, v3}, Lcom/android/internal/util/FastXmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 545
    const-string/jumbo v3, "utf-8"

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/android/internal/util/FastXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 546
    const-string/jumbo v3, "carrier_config"

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/android/internal/util/FastXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 547
    const-string/jumbo v3, "package_version"

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/android/internal/util/FastXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 548
    invoke-virtual {v2, v0}, Lcom/android/internal/util/FastXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 549
    const-string/jumbo v0, "package_version"

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/util/FastXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 550
    const-string/jumbo v0, "bundle_data"

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/util/FastXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 551
    invoke-virtual {p4, v2}, Landroid/os/PersistableBundle;->saveToXml(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 552
    const-string/jumbo v0, "bundle_data"

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/util/FastXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 553
    const-string/jumbo v0, "carrier_config"

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/util/FastXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 554
    invoke-virtual {v2}, Lcom/android/internal/util/FastXmlSerializer;->endDocument()V

    .line 555
    invoke-virtual {v2}, Lcom/android/internal/util/FastXmlSerializer;->flush()V

    .line 556
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 564
    :goto_0
    return-void

    .line 561
    :catch_0
    move-exception v0

    .line 562
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    goto :goto_0

    .line 558
    :catch_1
    move-exception v0

    .line 559
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->loge(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private updateConfigForPhoneId(I)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 685
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    .line 686
    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->getCarrierPackageForPhoneId(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 687
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    aput-object v1, v0, p1

    .line 689
    :cond_0
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x7

    const/4 v3, -0x1

    invoke-virtual {v1, v2, p1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 690
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 770
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "android.permission.DUMP"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 772
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Permission Denial: can\'t dump carrierconfig from from pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 773
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 772
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 773
    const-string/jumbo v1, ", uid="

    .line 772
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 773
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 772
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 774
    return-void

    .line 776
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "CarrierConfigLoader: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 777
    :goto_0
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 778
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Phone Id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 780
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 781
    const-string/jumbo v2, "Default Values from CarrierConfigManager"

    .line 780
    invoke-direct {p0, v1, p2, v2}, Lcom/android/phone/CarrierConfigLoader;->printConfig(Landroid/os/PersistableBundle;Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 782
    const-string/jumbo v1, ""

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 784
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromDefaultApp:[Landroid/os/PersistableBundle;

    aget-object v1, v1, v0

    const-string/jumbo v2, "mConfigFromDefaultApp"

    invoke-direct {p0, v1, p2, v2}, Lcom/android/phone/CarrierConfigLoader;->printConfig(Landroid/os/PersistableBundle;Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 785
    const-string/jumbo v1, ""

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 787
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    aget-object v1, v1, v0

    const-string/jumbo v2, "mConfigFromCarrierApp"

    invoke-direct {p0, v1, p2, v2}, Lcom/android/phone/CarrierConfigLoader;->printConfig(Landroid/os/PersistableBundle;Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 777
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 789
    :cond_1
    return-void
.end method

.method public getConfigForSubId(I)Landroid/os/PersistableBundle;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 696
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 701
    :goto_0
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    .line 702
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 703
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 704
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromDefaultApp:[Landroid/os/PersistableBundle;

    aget-object v2, v2, v0

    .line 705
    if-eqz v2, :cond_0

    .line 706
    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->putAll(Landroid/os/PersistableBundle;)V

    .line 707
    :cond_0
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader;->mConfigFromCarrierApp:[Landroid/os/PersistableBundle;

    aget-object v0, v2, v0

    .line 708
    if-eqz v0, :cond_1

    .line 709
    invoke-virtual {v1, v0}, Landroid/os/PersistableBundle;->putAll(Landroid/os/PersistableBundle;)V

    .line 711
    :cond_1
    return-object v1

    .line 698
    :catch_0
    move-exception v0

    .line 699
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public getDefaultCarrierServicePackageName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 765
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mPlatformCarrierConfigPackage:Ljava/lang/String;

    return-object v0
.end method

.method public notifyConfigChangedForSubId(I)V
    .locals 5

    .prologue
    .line 716
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    .line 717
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 718
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Ignore invalid phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " for subId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 719
    return-void

    .line 721
    :cond_0
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 722
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 721
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 724
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->checkCarrierPrivilegesForPackage(Ljava/lang/String;)I

    move-result v2

    .line 728
    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    .line 729
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "android.permission.MODIFY_PHONE_STATE"

    .line 730
    const-string/jumbo v4, "Require carrier privileges or MODIFY_PHONE_STATE permission."

    .line 729
    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    :cond_1
    invoke-direct {p0, v1}, Lcom/android/phone/CarrierConfigLoader;->clearCachedConfigForPackage(Ljava/lang/String;)Z

    .line 737
    invoke-direct {p0, v0}, Lcom/android/phone/CarrierConfigLoader;->updateConfigForPhoneId(I)V

    .line 738
    return-void
.end method

.method public updateConfigForPhoneId(ILjava/lang/String;)V
    .locals 4

    .prologue
    .line 742
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mContext:Landroid/content/Context;

    .line 743
    const-string/jumbo v1, "android.permission.MODIFY_PHONE_STATE"

    const/4 v2, 0x0

    .line 742
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "update config for phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " simState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->log(Ljava/lang/String;)V

    .line 745
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 746
    return-void

    .line 749
    :cond_0
    const-string/jumbo v0, "ABSENT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 754
    :cond_1
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {v1, v2, p1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 761
    :cond_2
    :goto_0
    return-void

    .line 749
    :cond_3
    const-string/jumbo v0, "CARD_IO_ERROR"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "CARD_RESTRICTED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "UNKNOWN"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "LOADED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 758
    :goto_1
    invoke-direct {p0, p1}, Lcom/android/phone/CarrierConfigLoader;->updateConfigForPhoneId(I)V

    goto :goto_0

    .line 749
    :cond_4
    const-string/jumbo v0, "LOCKED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1
.end method
