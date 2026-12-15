.class final Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;
.super Ljava/lang/Object;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SettingsRegistry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$MyHandler;,
        Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;
    }
.end annotation


# instance fields
.field private final mBackupManager:Landroid/app/backup/BackupManager;

.field private mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

.field private final mHandler:Landroid/os/Handler;

.field private mSettingsCreationBuildId:Ljava/lang/String;

.field private final mSettingsStates:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Lcom/android/providers/settings/SettingsState;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/providers/settings/SettingsProvider;


# direct methods
.method static synthetic -get0(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;)Landroid/app/backup/BackupManager;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mBackupManager:Landroid/app/backup/BackupManager;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;)Lcom/android/providers/settings/GenerationRegistry;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;)Landroid/util/SparseArray;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/SettingsState;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureLegacyDefaultValueAndSystemSetUpdatedLocked(Lcom/android/providers/settings/SettingsState;I)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsForUserLocked(Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/providers/settings/SettingsProvider;)V
    .locals 2

    .prologue
    .line 2140
    iput-object p1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2130
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    .line 2141
    new-instance v0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$MyHandler;

    invoke-virtual {p1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$MyHandler;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mHandler:Landroid/os/Handler;

    .line 2142
    new-instance v0, Lcom/android/providers/settings/GenerationRegistry;

    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/providers/settings/GenerationRegistry;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

    .line 2143
    new-instance v0, Landroid/app/backup/BackupManager;

    invoke-virtual {p1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mBackupManager:Landroid/app/backup/BackupManager;

    .line 2144
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateAllLegacySettingsIfNeeded()V

    .line 2145
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->syncSsaidTableOnStart()V

    .line 2146
    return-void
.end method

.method private ensureLegacyDefaultValueAndSystemSetUpdatedLocked(Lcom/android/providers/settings/SettingsState;I)V
    .locals 10

    .prologue
    const/4 v0, 0x0

    .line 3472
    invoke-virtual {p1}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v7

    .line 3473
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    move v6, v0

    .line 3474
    :goto_0
    if-ge v6, v8, :cond_3

    .line 3475
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 3476
    invoke-virtual {p1, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v9

    .line 3481
    const/4 v0, -0x1

    .line 3483
    :try_start_0
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v2}, Lcom/android/providers/settings/SettingsProvider;->-get3(Lcom/android/providers/settings/SettingsProvider;)Landroid/content/pm/IPackageManager;

    move-result-object v2

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4, p2}, Landroid/content/pm/IPackageManager;->getPackageUid(Ljava/lang/String;II)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    .line 3487
    :goto_1
    if-gez v0, :cond_1

    .line 3488
    const-string/jumbo v0, "SettingsProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unknown package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3474
    :cond_0
    :goto_2
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_0

    .line 3492
    :cond_1
    :try_start_1
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 3493
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 3492
    invoke-static {v2, v3, v0}, Lcom/android/providers/settings/SettingsState;->isSystemPackage(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    .line 3494
    if-eqz v0, :cond_2

    .line 3495
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 3496
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x1

    move-object v0, p1

    .line 3495
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 3505
    :catch_0
    move-exception v0

    .line 3508
    const-string/jumbo v1, "SettingsProvider"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Error upgrading setting: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 3497
    :cond_2
    :try_start_2
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->isDefaultFromSystem()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3503
    invoke-virtual {p1, v1}, Lcom/android/providers/settings/SettingsState;->resetSettingDefaultValueLocked(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 3512
    :cond_3
    return-void

    .line 3484
    :catch_1
    move-exception v2

    goto :goto_1
.end method

.method private ensureSecureSettingAndroidIdSetLocked(Lcom/android/providers/settings/SettingsState;)V
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 2716
    const-string/jumbo v0, "android_id"

    invoke-virtual {p1, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    .line 2718
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2719
    return-void

    .line 2722
    :cond_0
    iget v0, p1, Lcom/android/providers/settings/SettingsState;->mKey:I

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v6

    .line 2725
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 2727
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v7

    .line 2729
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2731
    if-nez v7, :cond_1

    .line 2733
    return-void

    .line 2728
    :catchall_0
    move-exception v0

    .line 2729
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2728
    throw v0

    .line 2736
    :cond_1
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    .line 2737
    const-string/jumbo v1, "android_id"

    .line 2738
    const-string/jumbo v5, "android"

    const/4 v4, 0x1

    move-object v0, p1

    .line 2737
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 2740
    const-string/jumbo v0, "SettingsProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Generated and saved new ANDROID_ID ["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2741
    const-string/jumbo v3, "] for user "

    .line 2740
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2744
    invoke-virtual {v7}, Landroid/content/pm/UserInfo;->isRestricted()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2745
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2746
    const-string/jumbo v1, "dropbox"

    .line 2745
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/DropBoxManager;

    .line 2747
    if-eqz v0, :cond_2

    const-string/jumbo v1, "restricted_profile_ssaid"

    invoke-virtual {v0, v1}, Landroid/os/DropBoxManager;->isTagEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2748
    const-string/jumbo v1, "restricted_profile_ssaid"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2749
    const-string/jumbo v4, ","

    .line 2748
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2749
    const-string/jumbo v4, "restricted_profile_ssaid"

    .line 2748
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2749
    const-string/jumbo v4, ","

    .line 2748
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2749
    const-string/jumbo v3, "\n"

    .line 2748
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/DropBoxManager;->addText(Ljava/lang/String;Ljava/lang/String;)V

    .line 2752
    :cond_2
    return-void
.end method

.method private ensureSettingsStateLocked(I)V
    .locals 7

    .prologue
    .line 2324
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2325
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getMaxBytesPerPackageForType(I)I

    move-result v5

    .line 2326
    new-instance v0, Lcom/android/providers/settings/SettingsState;

    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v2}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v2

    .line 2327
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsFile(I)Ljava/io/File;

    move-result-object v3

    iget-object v4, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v4}, Lcom/android/providers/settings/SettingsProvider;->-get1(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/HandlerThread;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    move v4, p1

    .line 2326
    invoke-direct/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/io/File;IILandroid/os/Looper;)V

    .line 2328
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2330
    :cond_0
    return-void
.end method

.method private generateUserKeyLocked(I)V
    .locals 6

    .prologue
    .line 2150
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 2151
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    .line 2152
    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 2155
    invoke-static {v0}, Landroid/util/ByteStringUtils;->toHexString([B)Ljava/lang/String;

    move-result-object v2

    .line 2158
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2159
    const-string/jumbo v1, "userkey"

    .line 2160
    const-string/jumbo v5, "android"

    .line 2159
    const/4 v3, 0x0

    .line 2160
    const/4 v4, 0x1

    .line 2159
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v0

    .line 2162
    if-nez v0, :cond_0

    .line 2163
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Ssaid settings not accessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2165
    :cond_0
    return-void
.end method

.method private getLengthPrefix([B)[B
    .locals 2

    .prologue
    .line 2168
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private getMaxBytesPerPackageForType(I)I
    .locals 1

    .prologue
    .line 2847
    packed-switch p1, :pswitch_data_0

    .line 2855
    :pswitch_0
    const/16 v0, 0x4e20

    return v0

    .line 2851
    :pswitch_1
    const/4 v0, -0x1

    return v0

    .line 2847
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private getNotificationUriFor(ILjava/lang/String;)Landroid/net/Uri;
    .locals 3

    .prologue
    .line 2832
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isGlobalSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2833
    if-eqz p2, :cond_0

    sget-object v0, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_0
    return-object v0

    .line 2834
    :cond_0
    sget-object v0, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_0

    .line 2835
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSecureSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2836
    if-eqz p2, :cond_2

    sget-object v0, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_1
    return-object v0

    .line 2837
    :cond_2
    sget-object v0, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_1

    .line 2838
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSystemSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2839
    if-eqz p2, :cond_4

    sget-object v0, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_2
    return-object v0

    .line 2840
    :cond_4
    sget-object v0, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_2

    .line 2842
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid settings key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getSettingsFile(I)Ljava/io/File;
    .locals 3

    .prologue
    .line 2810
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isGlobalSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2811
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    .line 2812
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    .line 2813
    const-string/jumbo v2, "settings_global.xml"

    .line 2812
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 2814
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSystemSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2815
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    .line 2816
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    .line 2817
    const-string/jumbo v2, "settings_system.xml"

    .line 2816
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 2818
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSecureSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2819
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    .line 2820
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    .line 2821
    const-string/jumbo v2, "settings_secure.xml"

    .line 2820
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 2822
    :cond_2
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSsaidSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2823
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    .line 2824
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    .line 2825
    const-string/jumbo v2, "settings_ssaid.xml"

    .line 2824
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 2827
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid settings key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private isGlobalSettingsKey(I)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 2794
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private isSecureSettingsKey(I)Z
    .locals 2

    .prologue
    .line 2802
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isSsaidSettingsKey(I)Z
    .locals 2

    .prologue
    .line 2806
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isSystemSettingsKey(I)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 2798
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private maybeNotifyProfiles(IILandroid/net/Uri;Ljava/lang/String;Ljava/util/Collection;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 2778
    invoke-interface {p5, p4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2779
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/os/UserManager;->getProfileIdsWithDisabled(I)[I

    move-result-object v2

    array-length v3, v2

    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_1

    aget v4, v2, v0

    .line 2781
    if-eq v4, p2, :cond_0

    .line 2782
    iget-object v5, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mHandler:Landroid/os/Handler;

    const/4 v6, 0x1

    invoke-virtual {v5, v6, v4, v1, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    .line 2784
    invoke-static {p1, v4}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v4

    .line 2785
    iget-object v5, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

    invoke-virtual {v5, v4}, Lcom/android/providers/settings/GenerationRegistry;->incrementGeneration(I)V

    .line 2787
    iget-object v4, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 2779
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2791
    :cond_1
    return-void
.end method

.method private migrateAllLegacySettingsIfNeeded()V
    .locals 9

    .prologue
    const/4 v0, 0x0

    .line 2587
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v1}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 2588
    const/4 v1, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v1, v3}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v1

    .line 2589
    invoke-direct {p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsFile(I)Ljava/io/File;

    move-result-object v1

    .line 2590
    invoke-static {v1}, Lcom/android/providers/settings/SettingsState;->stateFileExists(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v2

    .line 2591
    return-void

    .line 2594
    :cond_0
    :try_start_1
    sget-object v1, Landroid/os/Build;->ID:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsCreationBuildId:Ljava/lang/String;

    .line 2596
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-wide v4

    .line 2598
    :try_start_2
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v1}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/os/UserManager;->getUsers(Z)Ljava/util/List;

    move-result-object v3

    .line 2600
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    move v1, v0

    .line 2601
    :goto_0
    if-ge v1, v6, :cond_2

    .line 2602
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    .line 2604
    new-instance v7, Lcom/android/providers/settings/DatabaseHelper;

    iget-object v8, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v8}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8, v0}, Lcom/android/providers/settings/DatabaseHelper;-><init>(Landroid/content/Context;I)V

    .line 2605
    invoke-virtual {v7}, Lcom/android/providers/settings/DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v8

    .line 2606
    invoke-direct {p0, v7, v8, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsForUserLocked(Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V

    .line 2609
    new-instance v7, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;

    invoke-direct {v7, p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V

    .line 2610
    invoke-virtual {v7}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->upgradeIfNeededLocked()V

    .line 2613
    iget-object v7, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v7}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v7

    new-instance v8, Landroid/os/UserHandle;

    invoke-direct {v8, v0}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/os/UserManager;->isUserRunning(Landroid/os/UserHandle;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 2614
    const/4 v7, 0x0

    invoke-virtual {p0, v0, v7}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->removeUserStateLocked(IZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2601
    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 2618
    :cond_2
    :try_start_3
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v2

    .line 2621
    return-void

    .line 2617
    :catchall_0
    move-exception v0

    .line 2618
    :try_start_4
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2617
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2587
    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private migrateLegacySettingsForUserIfNeededLocked(I)V
    .locals 2

    .prologue
    .line 2625
    const/4 v0, 0x2

    invoke-static {v0, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2626
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsFile(I)Ljava/io/File;

    move-result-object v0

    .line 2627
    invoke-static {v0}, Lcom/android/providers/settings/SettingsState;->stateFileExists(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2628
    return-void

    .line 2631
    :cond_0
    new-instance v0, Lcom/android/providers/settings/DatabaseHelper;

    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/providers/settings/DatabaseHelper;-><init>(Landroid/content/Context;I)V

    .line 2632
    invoke-virtual {v0}, Lcom/android/providers/settings/DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 2634
    invoke-direct {p0, v0, v1, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsForUserLocked(Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V

    .line 2635
    return-void
.end method

.method private migrateLegacySettingsForUserLocked(Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V
    .locals 6

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 2640
    invoke-static {v4, p3}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2641
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2642
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2643
    const-string/jumbo v1, "system"

    invoke-direct {p0, v0, p2, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    .line 2644
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2649
    const/4 v0, 0x2

    invoke-static {v0, p3}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2650
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2651
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2652
    const-string/jumbo v1, "secure"

    invoke-direct {p0, v0, p2, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    .line 2653
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSecureSettingAndroidIdSetLocked(Lcom/android/providers/settings/SettingsState;)V

    .line 2654
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2659
    if-nez p3, :cond_1

    .line 2660
    invoke-static {v2, p3}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2661
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2662
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2663
    const-string/jumbo v1, "global"

    invoke-direct {p0, v0, p2, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    .line 2665
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsCreationBuildId:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 2666
    const-string/jumbo v1, "database_creation_buildid"

    .line 2667
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsCreationBuildId:Ljava/lang/String;

    .line 2668
    const-string/jumbo v5, "android"

    .line 2666
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 2670
    :cond_0
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2675
    :cond_1
    invoke-virtual {p1}, Lcom/android/providers/settings/DatabaseHelper;->dropDatabase()V

    .line 2679
    return-void
.end method

.method private migrateLegacySettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 2683
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 2684
    invoke-virtual {v0, p3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 2686
    invoke-static {}, Lcom/android/providers/settings/SettingsProvider;->-get0()[Ljava/lang/String;

    move-result-object v2

    move-object v1, p2

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    move-object v7, v3

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 2689
    if-nez v6, :cond_0

    .line 2690
    return-void

    .line 2694
    :cond_0
    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-nez v0, :cond_1

    .line 2711
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 2695
    return-void

    .line 2698
    :cond_1
    :try_start_1
    const-string/jumbo v0, "name"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 2699
    const-string/jumbo v0, "value"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 2701
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/providers/settings/SettingsState;->setVersionLocked(I)V

    .line 2703
    :goto_0
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2704
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2705
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2707
    const-string/jumbo v5, "android"

    .line 2706
    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 2708
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2710
    :catchall_0
    move-exception v0

    .line 2711
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 2710
    throw v0

    .line 2711
    :cond_2
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 2713
    return-void
.end method

.method private notifyForSettingsChange(ILjava/lang/String;)V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 2755
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v2

    .line 2756
    invoke-direct {p0, p1, p2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getNotificationUriFor(ILjava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 2758
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

    invoke-virtual {v0, p1}, Lcom/android/providers/settings/GenerationRegistry;->incrementGeneration(I)V

    .line 2760
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mHandler:Landroid/os/Handler;

    .line 2761
    const/4 v1, 0x0

    .line 2760
    invoke-virtual {v0, v6, v2, v1, v3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2763
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSecureSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2764
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v1

    .line 2765
    invoke-static {}, Lcom/android/providers/settings/SettingsProvider;->-get6()Ljava/util/Set;

    move-result-object v5

    move-object v0, p0

    move-object v4, p2

    .line 2764
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->maybeNotifyProfiles(IILandroid/net/Uri;Ljava/lang/String;Ljava/util/Collection;)V

    .line 2767
    sget-object v0, Lcom/android/providers/settings/SettingsProvider;->sSystemCloneFromParentOnDependency:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    move-object v0, p0

    move v1, v6

    move-object v4, p2

    .line 2766
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->maybeNotifyProfiles(IILandroid/net/Uri;Ljava/lang/String;Ljava/util/Collection;)V

    .line 2773
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2774
    return-void

    .line 2768
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->isSystemSettingsKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2769
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getTypeFromKey(I)I

    move-result v1

    .line 2770
    invoke-static {}, Lcom/android/providers/settings/SettingsProvider;->-get7()Ljava/util/Set;

    move-result-object v5

    move-object v0, p0

    move-object v4, p2

    .line 2769
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->maybeNotifyProfiles(IILandroid/net/Uri;Ljava/lang/String;Ljava/util/Collection;)V

    goto :goto_0
.end method

.method private peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 2575
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2576
    if-eqz v0, :cond_0

    .line 2577
    return-object v0

    .line 2580
    :cond_0
    invoke-static {p1}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsForUserLocked(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2581
    return-object v1

    .line 2583
    :cond_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    return-object v0
.end method


# virtual methods
.method public deleteSettingLocked(IILjava/lang/String;ZLjava/util/Set;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 2414
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v1

    .line 2416
    const/4 v0, 0x0

    .line 2417
    invoke-direct {p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v2

    .line 2418
    if-eqz v2, :cond_0

    .line 2419
    invoke-virtual {v2, p3}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z

    move-result v0

    .line 2422
    :cond_0
    if-eqz v0, :cond_1

    if-eqz p5, :cond_1

    invoke-interface {p5, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2423
    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2426
    :cond_1
    if-nez p4, :cond_2

    if-eqz v0, :cond_3

    .line 2427
    :cond_2
    invoke-direct {p0, v1, p3}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    .line 2429
    :cond_3
    return v0
.end method

.method public ensureSettingsForUserLocked(I)Z
    .locals 4

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 2287
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2288
    const-string/jumbo v0, "SettingsProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Requested user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " does not exist"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2289
    return v3

    .line 2293
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->migrateLegacySettingsForUserIfNeededLocked(I)V

    .line 2296
    if-nez p1, :cond_1

    .line 2297
    invoke-static {v3, v3}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2298
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2302
    :cond_1
    invoke-static {v2, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2303
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2306
    invoke-virtual {p0, v2, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2307
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSecureSettingAndroidIdSetLocked(Lcom/android/providers/settings/SettingsState;)V

    .line 2310
    invoke-static {v1, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2311
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2314
    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2315
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->ensureSettingsStateLocked(I)V

    .line 2318
    new-instance v0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;

    invoke-direct {v0, p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V

    .line 2319
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->upgradeIfNeededLocked()V

    .line 2320
    return v1
.end method

.method public generateSsaidLocked(Landroid/content/pm/PackageInfo;I)Lcom/android/providers/settings/SettingsState$Setting;
    .locals 9

    .prologue
    const/16 v8, 0x10

    const/4 v1, 0x0

    const/4 v7, 0x3

    const/4 v3, 0x0

    .line 2173
    const-string/jumbo v0, "userkey"

    invoke-virtual {p0, v7, p2, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingLocked(IILjava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    .line 2174
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2175
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    .line 2177
    :cond_0
    invoke-direct {p0, p2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->generateUserKeyLocked(I)V

    .line 2178
    const-string/jumbo v0, "userkey"

    invoke-virtual {p0, v7, p2, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingLocked(IILjava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    .line 2179
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2180
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    .line 2181
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "User key not accessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2184
    :cond_2
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 2187
    invoke-static {v0}, Landroid/util/ByteStringUtils;->fromHexToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 2191
    if-eqz v0, :cond_3

    array-length v2, v0

    if-eq v2, v8, :cond_4

    array-length v2, v0

    const/16 v4, 0x20

    if-eq v2, v4, :cond_4

    .line 2192
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "User key invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2197
    :cond_4
    :try_start_0
    const-string/jumbo v2, "HmacSHA256"

    invoke-static {v2}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v2

    .line 2198
    new-instance v4, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v2}, Ljavax/crypto/Mac;->getAlgorithm()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2, v4}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 2206
    :goto_0
    iget-object v4, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v4, v4

    if-ge v0, v4, :cond_5

    .line 2207
    iget-object v4, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    .line 2208
    invoke-direct {p0, v4}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getLengthPrefix([B)[B

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {v2, v5, v1, v6}, Ljavax/crypto/Mac;->update([BII)V

    .line 2209
    invoke-virtual {v2, v4}, Ljavax/crypto/Mac;->update([B)V

    .line 2206
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2201
    :catch_0
    move-exception v0

    .line 2202
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "Key is corrupted"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 2199
    :catch_1
    move-exception v0

    .line 2200
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "HmacSHA256 is not available"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 2213
    :cond_5
    invoke-virtual {v2}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v0

    invoke-static {v0}, Landroid/util/ByteStringUtils;->toHexString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2214
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 2213
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 2217
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 2218
    invoke-virtual {p0, v7, p2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2220
    iget-object v5, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 2219
    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v0

    .line 2222
    if-nez v0, :cond_6

    .line 2223
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Ssaid settings not accessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2226
    :cond_6
    invoke-virtual {p0, v7, p2, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingLocked(IILjava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    return-object v0
.end method

.method public getKnownUsersLocked()Landroid/util/SparseBooleanArray;
    .locals 4

    .prologue
    .line 2273
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 2274
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 2275
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2274
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 2277
    :cond_0
    return-object v1
.end method

.method public getSettingLocked(IILjava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 2456
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2458
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2459
    if-nez v0, :cond_0

    .line 2460
    return-object v1

    .line 2464
    :cond_0
    invoke-virtual {v0, p3}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    return-object v0
.end method

.method public getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;
    .locals 1

    .prologue
    .line 2281
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2282
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    return-object v0
.end method

.method public getSettingsNamesLocked(II)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2264
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2265
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2266
    if-nez v0, :cond_0

    .line 2267
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 2269
    :cond_0
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public insertSettingLocked(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/util/Set;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 2393
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v7

    .line 2395
    const/4 v2, 0x0

    .line 2396
    invoke-direct {p0, v7}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v1

    .line 2397
    if-eqz v1, :cond_0

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    move-object v6, p7

    .line 2398
    invoke-virtual/range {v1 .. v6}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v2

    .line 2402
    :cond_0
    if-eqz v2, :cond_1

    if-eqz p9, :cond_1

    move-object/from16 v0, p9

    invoke-interface {v0, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2403
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2406
    :cond_1
    if-nez p8, :cond_2

    if-eqz v2, :cond_3

    .line 2407
    :cond_2
    invoke-direct {p0, v7, p3}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    .line 2409
    :cond_3
    return v2
.end method

.method public onPackageRemovedLocked(Ljava/lang/String;I)V
    .locals 2

    .prologue
    .line 2561
    const/4 v0, 0x1

    invoke-static {v0, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    .line 2562
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2563
    if-eqz v0, :cond_0

    .line 2564
    invoke-virtual {v0, p1}, Lcom/android/providers/settings/SettingsState;->onPackageRemovedLocked(Ljava/lang/String;)V

    .line 2566
    :cond_0
    return-void
.end method

.method public onUidRemovedLocked(I)V
    .locals 2

    .prologue
    .line 2570
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 2569
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2571
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z

    .line 2572
    return-void
.end method

.method public removeUserStateLocked(IZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 2336
    const/4 v0, 0x1

    invoke-static {v0, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v1

    .line 2337
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2338
    if-eqz v0, :cond_0

    .line 2339
    if-eqz p2, :cond_3

    .line 2340
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 2341
    invoke-virtual {v0, v3}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    .line 2353
    :cond_0
    :goto_0
    const/4 v0, 0x2

    invoke-static {v0, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v1

    .line 2354
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2355
    if-eqz v0, :cond_1

    .line 2356
    if-eqz p2, :cond_4

    .line 2357
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 2358
    invoke-virtual {v0, v3}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    .line 2370
    :cond_1
    :goto_1
    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v1

    .line 2371
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState;

    .line 2372
    if-eqz v0, :cond_2

    .line 2373
    if-eqz p2, :cond_5

    .line 2374
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mSettingsStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 2375
    invoke-virtual {v0, v3}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    .line 2387
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->mGenerationRegistry:Lcom/android/providers/settings/GenerationRegistry;

    invoke-virtual {v0, p1}, Lcom/android/providers/settings/GenerationRegistry;->onUserRemoved(I)V

    .line 2388
    return-void

    .line 2343
    :cond_3
    new-instance v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$1;

    invoke-direct {v2, p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$1;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V

    invoke-virtual {v0, v2}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 2360
    :cond_4
    new-instance v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$2;

    invoke-direct {v2, p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$2;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V

    invoke-virtual {v0, v2}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 2377
    :cond_5
    new-instance v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$3;

    invoke-direct {v2, p0, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$3;-><init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V

    invoke-virtual {v0, v2}, Lcom/android/providers/settings/SettingsState;->destroyLocked(Ljava/lang/Runnable;)V

    goto :goto_2
.end method

.method public resetSettingsLocked(IILjava/lang/String;ILjava/lang/String;)V
    .locals 9

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 2469
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v3

    .line 2470
    invoke-direct {p0, v3}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v4

    .line 2471
    if-nez v4, :cond_0

    .line 2472
    return-void

    .line 2475
    :cond_0
    packed-switch p4, :pswitch_data_0

    .line 2553
    :cond_1
    return-void

    .line 2477
    :pswitch_0
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2479
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v6

    .line 2480
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 2481
    if-eqz p5, :cond_3

    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->getTag()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    if-nez v6, :cond_2

    .line 2484
    :cond_3
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->resetSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 2486
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    .line 2489
    :goto_1
    if-eqz v0, :cond_2

    .line 2490
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    goto :goto_0

    .line 2496
    :pswitch_1
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2498
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v6

    .line 2499
    iget-object v7, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v7}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 2500
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 2499
    invoke-static {v7, v6}, Lcom/android/providers/settings/SettingsState;->isSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_b

    .line 2501
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->resetSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 2503
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    .line 2506
    :goto_3
    if-eqz v0, :cond_4

    .line 2507
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    goto :goto_2

    .line 2513
    :pswitch_2
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2515
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v6

    .line 2516
    iget-object v7, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v7}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 2517
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 2516
    invoke-static {v7, v8}, Lcom/android/providers/settings/SettingsState;->isSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_a

    .line 2518
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->isDefaultFromSystem()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 2519
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->resetSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 2521
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    .line 2528
    :goto_5
    if-eqz v0, :cond_5

    .line 2529
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    goto :goto_4

    .line 2523
    :cond_6
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 2525
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    goto :goto_5

    .line 2535
    :pswitch_3
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->getSettingNamesLocked()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2536
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v6

    .line 2538
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState$Setting;->isDefaultFromSystem()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 2539
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->resetSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 2541
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    .line 2547
    :goto_7
    if-eqz v0, :cond_7

    .line 2548
    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    goto :goto_6

    .line 2543
    :cond_8
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 2545
    invoke-direct {p0, v3, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    move v0, v1

    goto :goto_7

    :cond_9
    move v0, v2

    goto :goto_7

    :cond_a
    move v0, v2

    goto :goto_5

    :cond_b
    move v0, v2

    goto/16 :goto_3

    :cond_c
    move v0, v2

    goto/16 :goto_1

    .line 2475
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public syncSsaidTableOnStart()V
    .locals 7

    .prologue
    .line 2230
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 2232
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUsers(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/UserInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2236
    :try_start_1
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v1}, Lcom/android/providers/settings/SettingsProvider;->-get3(Lcom/android/providers/settings/SettingsProvider;)Landroid/content/pm/IPackageManager;

    move-result-object v1

    iget v4, v0, Landroid/content/pm/UserInfo;->id:I

    const/4 v5, 0x0

    invoke-interface {v1, v5, v4}, Landroid/content/pm/IPackageManager;->getInstalledPackages(II)Landroid/content/pm/ParceledListSlice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    .line 2240
    :try_start_2
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 2241
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 2242
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2230
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    .line 2237
    :catch_0
    move-exception v0

    .line 2238
    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Package manager not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2246
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    .line 2247
    iget v5, v0, Landroid/content/pm/UserInfo;->id:I

    const/4 v6, 0x3

    invoke-virtual {p0, v6, v5}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsNamesLocked(II)Ljava/util/List;

    move-result-object v5

    .line 2246
    invoke-direct {v1, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2248
    const-string/jumbo v5, "userkey"

    invoke-interface {v1, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2251
    invoke-interface {v1, v4}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 2255
    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    .line 2254
    const/4 v4, 0x3

    invoke-virtual {p0, v4, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v4

    .line 2256
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2257
    invoke-virtual {v4, v0}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_2
    monitor-exit v2

    .line 2261
    return-void
.end method

.method public updateSettingLocked(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/util/Set;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 2435
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v7

    .line 2437
    const/4 v2, 0x0

    .line 2438
    invoke-direct {p0, v7}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->peekSettingsStateLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v1

    .line 2439
    if-eqz v1, :cond_0

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    move-object v6, p7

    .line 2440
    invoke-virtual/range {v1 .. v6}, Lcom/android/providers/settings/SettingsState;->updateSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v2

    .line 2444
    :cond_0
    if-eqz v2, :cond_1

    if-eqz p9, :cond_1

    move-object/from16 v0, p9

    invoke-interface {v0, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2445
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 2448
    :cond_1
    if-nez p8, :cond_2

    if-eqz v2, :cond_3

    .line 2449
    :cond_2
    invoke-direct {p0, v7, p3}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->notifyForSettingsChange(ILjava/lang/String;)V

    .line 2452
    :cond_3
    return v2
.end method
