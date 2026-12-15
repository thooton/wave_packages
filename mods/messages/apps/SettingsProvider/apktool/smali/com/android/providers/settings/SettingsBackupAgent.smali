.class public Lcom/android/providers/settings/SettingsBackupAgent;
.super Landroid/app/backup/BackupAgentHelper;
.source "SettingsBackupAgent.java"


# static fields
.field private static final EMPTY_DATA:[B

.field private static final NULL_VALUE:[B

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final STATE_SIZES:[I


# instance fields
.field private mRestoredFromSdkInt:I

.field private mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

.field private mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 66
    new-array v0, v2, [B

    sput-object v0, Lcom/android/providers/settings/SettingsBackupAgent;->NULL_VALUE:[B

    .line 102
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/providers/settings/SettingsBackupAgent;->STATE_SIZES:[I

    .line 124
    new-array v0, v2, [B

    sput-object v0, Lcom/android/providers/settings/SettingsBackupAgent;->EMPTY_DATA:[B

    .line 128
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 129
    const-string/jumbo v1, "name"

    aput-object v1, v0, v2

    .line 130
    const-string/jumbo v1, "value"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 128
    sput-object v0, Lcom/android/providers/settings/SettingsBackupAgent;->PROJECTION:[Ljava/lang/String;

    .line 62
    return-void

    .line 102
    nop

    :array_0
    .array-data 4
        0x0
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 62
    invoke-direct {p0}, Landroid/app/backup/BackupAgentHelper;-><init>()V

    return-void
.end method

.method private final concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 676
    if-eqz p2, :cond_0

    array-length v0, p2

    if-nez v0, :cond_1

    .line 677
    :cond_0
    return-object p1

    .line 679
    :cond_1
    array-length v0, p1

    .line 680
    array-length v1, p2

    .line 681
    add-int v2, v0, v1

    new-array v2, v2, [Ljava/lang/String;

    .line 682
    invoke-static {p1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 683
    invoke-static {p2, v3, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 684
    return-object v2
.end method

.method private extractRelevantValues(Landroid/database/Cursor;[Ljava/lang/String;)[B
    .locals 16

    .prologue
    .line 747
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-nez v1, :cond_0

    .line 748
    const-string/jumbo v1, "SettingsBackupAgent"

    const-string/jumbo v2, "Couldn\'t read from the cursor"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    const/4 v1, 0x0

    new-array v1, v1, [B

    return-object v1

    .line 752
    :cond_0
    const-string/jumbo v1, "name"

    move-object/from16 v0, p1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 753
    const-string/jumbo v1, "value"

    move-object/from16 v0, p1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 756
    const/4 v3, 0x0

    .line 757
    const/4 v2, 0x0

    .line 758
    move-object/from16 v0, p2

    array-length v9, v0

    .line 759
    mul-int/lit8 v1, v9, 0x2

    new-array v10, v1, [[B

    .line 760
    new-instance v11, Landroid/util/ArrayMap;

    invoke-direct {v11}, Landroid/util/ArrayMap;-><init>()V

    .line 761
    const/4 v1, 0x0

    move v6, v1

    :goto_0
    if-ge v6, v9, :cond_5

    .line 762
    aget-object v12, p2, v6

    .line 765
    const/4 v5, 0x0

    .line 766
    const/4 v1, 0x0

    .line 767
    invoke-virtual {v11, v12}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_2

    .line 768
    invoke-virtual {v11, v12}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 769
    const/4 v4, 0x1

    move v15, v4

    move-object v4, v1

    move v1, v15

    .line 784
    :goto_1
    if-nez v1, :cond_3

    move v1, v2

    move v2, v3

    .line 761
    :goto_2
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    move v3, v2

    move v2, v1

    goto :goto_0

    .line 780
    :cond_1
    invoke-virtual {v11, v13, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 771
    :cond_2
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v4

    if-nez v4, :cond_8

    .line 772
    move-object/from16 v0, p1

    invoke-interface {v0, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 773
    move-object/from16 v0, p1

    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 774
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 775
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 777
    const/4 v1, 0x1

    .line 778
    goto :goto_1

    .line 789
    :cond_3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v1, v12, v4}, Lcom/android/providers/settings/SettingsHelper;->onBackupValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 792
    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 793
    array-length v5, v4

    add-int/lit8 v5, v5, 0x4

    add-int/2addr v3, v5

    .line 794
    mul-int/lit8 v5, v2, 0x2

    aput-object v4, v10, v5

    .line 796
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 797
    :goto_3
    array-length v4, v1

    add-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    .line 798
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    aput-object v1, v10, v4

    .line 800
    add-int/lit8 v1, v2, 0x1

    move v2, v3

    goto :goto_2

    .line 796
    :cond_4
    sget-object v1, Lcom/android/providers/settings/SettingsBackupAgent;->NULL_VALUE:[B

    goto :goto_3

    .line 808
    :cond_5
    new-array v4, v3, [B

    .line 809
    const/4 v3, 0x0

    .line 810
    mul-int/lit8 v5, v2, 0x2

    .line 811
    const/4 v1, 0x0

    move v2, v1

    move v1, v3

    :goto_4
    if-ge v2, v5, :cond_7

    .line 812
    aget-object v3, v10, v2

    .line 813
    sget-object v6, Lcom/android/providers/settings/SettingsBackupAgent;->NULL_VALUE:[B

    if-eq v3, v6, :cond_6

    .line 814
    array-length v6, v3

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v1, v6}, Lcom/android/providers/settings/SettingsBackupAgent;->writeInt([BII)I

    move-result v1

    .line 815
    move-object/from16 v0, p0

    invoke-direct {v0, v4, v1, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->writeBytes([BI[B)I

    move-result v1

    .line 811
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 817
    :cond_6
    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v1, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->writeInt([BII)I

    move-result v1

    goto :goto_5

    .line 820
    :cond_7
    return-object v4

    :cond_8
    move-object v4, v5

    goto :goto_1
.end method

.method private getGlobalSettings()[B
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 540
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/android/providers/settings/SettingsBackupAgent;->PROJECTION:[Ljava/lang/String;

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 543
    :try_start_0
    sget-object v0, Landroid/provider/Settings$Global;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->extractRelevantValues(Landroid/database/Cursor;[Ljava/lang/String;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 545
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 543
    return-object v0

    .line 544
    :catchall_0
    move-exception v0

    .line 545
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 544
    throw v0
.end method

.method private getLockSettings(I)[B
    .locals 8

    .prologue
    .line 553
    new-instance v2, Lcom/android/internal/widget/LockPatternUtils;

    invoke-direct {v2, p0}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    .line 554
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isOwnerInfoEnabled(I)Z

    move-result v1

    .line 555
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->getOwnerInfo(I)Ljava/lang/String;

    move-result-object v0

    .line 556
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isLockPatternEnabled(I)Z

    .line 557
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isVisiblePatternEnabled(I)Z

    move-result v3

    .line 559
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->getPowerButtonInstantlyLocks(I)Z

    move-result v4

    .line 561
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 562
    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 564
    :try_start_0
    const-string/jumbo v7, "owner_info_enabled"

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 565
    if-eqz v1, :cond_3

    const-string/jumbo v1, "1"

    :goto_0
    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 566
    if-eqz v0, :cond_0

    .line 567
    const-string/jumbo v1, "owner_info"

    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 568
    if-eqz v0, :cond_4

    :goto_1
    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 570
    :cond_0
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isVisiblePatternEverChosen(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 571
    const-string/jumbo v0, "visible_pattern_enabled"

    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 572
    if-eqz v3, :cond_5

    const-string/jumbo v0, "1"

    :goto_2
    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 574
    :cond_1
    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isPowerButtonInstantlyLocksEverChosen(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 575
    const-string/jumbo v0, "power_button_instantly_locks"

    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 576
    if-eqz v4, :cond_6

    const-string/jumbo v0, "1"

    :goto_3
    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 579
    :cond_2
    const-string/jumbo v0, ""

    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 580
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 583
    :goto_4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 565
    :cond_3
    :try_start_1
    const-string/jumbo v1, "0"

    goto :goto_0

    .line 568
    :cond_4
    const-string/jumbo v0, ""

    goto :goto_1

    .line 572
    :cond_5
    const-string/jumbo v0, "0"

    goto :goto_2

    .line 576
    :cond_6
    const-string/jumbo v0, "0"
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 581
    :catch_0
    move-exception v0

    goto :goto_4
.end method

.method private getNetworkPolicies()[B
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 852
    const-string/jumbo v0, "netpolicy"

    invoke-virtual {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkPolicyManager;

    .line 853
    invoke-virtual {v0}, Landroid/net/NetworkPolicyManager;->getNetworkPolicies()[Landroid/net/NetworkPolicy;

    move-result-object v2

    .line 854
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 855
    if-eqz v2, :cond_1

    array-length v0, v2

    if-eqz v0, :cond_1

    .line 856
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-direct {v4, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 858
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 859
    array-length v0, v2

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 860
    array-length v5, v2

    move v0, v1

    :goto_0
    if-ge v0, v5, :cond_1

    aget-object v1, v2, v0

    .line 861
    if-eqz v1, :cond_0

    .line 862
    invoke-virtual {v1}, Landroid/net/NetworkPolicy;->getBytesForBackup()[B

    move-result-object v1

    .line 863
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 864
    array-length v6, v1

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 865
    invoke-virtual {v4, v1}, Ljava/io/DataOutputStream;->write([B)V

    .line 860
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 867
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Ljava/io/DataOutputStream;->writeByte(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 870
    :catch_0
    move-exception v0

    .line 871
    const-string/jumbo v1, "SettingsBackupAgent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Failed to convert NetworkPolicies to byte array "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 875
    :cond_1
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private getNewWifiConfigData()[B
    .locals 1

    .prologue
    .line 879
    iget-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->retrieveBackupData()[B

    move-result-object v0

    return-object v0
.end method

.method private getSecureSettings()[B
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 530
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/android/providers/settings/SettingsBackupAgent;->PROJECTION:[Ljava/lang/String;

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 533
    :try_start_0
    sget-object v0, Landroid/provider/Settings$Secure;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->extractRelevantValues(Landroid/database/Cursor;[Ljava/lang/String;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 535
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 533
    return-object v0

    .line 534
    :catchall_0
    move-exception v0

    .line 535
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 534
    throw v0
.end method

.method private getSoftAPConfiguration()[B
    .locals 4

    .prologue
    .line 832
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getBytesForBackup()[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    .line 833
    :catch_0
    move-exception v0

    .line 834
    const-string/jumbo v1, "SettingsBackupAgent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to marshal SoftAPConfiguration"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method private getSystemSettings()[B
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 520
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/android/providers/settings/SettingsBackupAgent;->PROJECTION:[Ljava/lang/String;

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 523
    :try_start_0
    sget-object v0, Landroid/provider/Settings$System;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->extractRelevantValues(Landroid/database/Cursor;[Ljava/lang/String;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 525
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 523
    return-object v0

    .line 524
    :catchall_0
    move-exception v0

    .line 525
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 524
    throw v0
.end method

.method private readInt([BI)I
    .locals 2

    .prologue
    .line 941
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    .line 942
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 941
    or-int/2addr v0, v1

    .line 943
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 941
    or-int/2addr v0, v1

    .line 944
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x0

    .line 941
    or-int/2addr v0, v1

    .line 945
    return v0
.end method

.method private readOldChecksums(Landroid/os/ParcelFileDescriptor;)[J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x7

    .line 464
    const/16 v1, 0xa

    new-array v2, v1, [J

    .line 466
    new-instance v3, Ljava/io/DataInputStream;

    .line 467
    new-instance v1, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 466
    invoke-direct {v3, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 470
    :try_start_0
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 471
    if-le v1, v0, :cond_1

    .line 476
    :goto_0
    const/4 v1, 0x0

    :goto_1
    sget-object v4, Lcom/android/providers/settings/SettingsBackupAgent;->STATE_SIZES:[I

    aget v4, v4, v0

    if-ge v1, v4, :cond_0

    .line 477
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v4

    aput-wide v4, v2, v1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 476
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 479
    :catch_0
    move-exception v0

    .line 483
    :cond_0
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V

    .line 484
    return-object v2

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method private restoreLockSettings(ILandroid/app/backup/BackupDataInput;)V
    .locals 3

    .prologue
    .line 728
    invoke-virtual {p2}, Landroid/app/backup/BackupDataInput;->getDataSize()I

    move-result v0

    new-array v0, v0, [B

    .line 730
    :try_start_0
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 735
    array-length v1, v0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreLockSettings(I[BI)V

    .line 736
    return-void

    .line 731
    :catch_0
    move-exception v0

    .line 732
    const-string/jumbo v0, "SettingsBackupAgent"

    const-string/jumbo v1, "Couldn\'t read entity data"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    return-void
.end method

.method private restoreLockSettings(I[BI)V
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 694
    new-instance v0, Lcom/android/internal/widget/LockPatternUtils;

    invoke-direct {v0, p0}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    .line 696
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p2, v2, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 697
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 701
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4

    .line 702
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v3

    .line 706
    const-string/jumbo v4, "owner_info_enabled"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 708
    const-string/jumbo v1, "1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/LockPatternUtils;->setOwnerInfoEnabled(ZI)V

    goto :goto_0

    .line 723
    :catch_0
    move-exception v0

    .line 725
    :goto_1
    return-void

    .line 706
    :cond_1
    const-string/jumbo v4, "owner_info"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 711
    invoke-virtual {v0, v3, p1}, Lcom/android/internal/widget/LockPatternUtils;->setOwnerInfo(Ljava/lang/String;I)V

    goto :goto_0

    .line 706
    :cond_2
    const-string/jumbo v4, "visible_pattern_enabled"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 714
    invoke-virtual {v0, p1}, Lcom/android/internal/widget/LockPatternUtils;->reportPatternWasChosen(I)V

    .line 715
    const-string/jumbo v1, "1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/LockPatternUtils;->setVisiblePatternEnabled(ZI)V

    goto :goto_0

    .line 706
    :cond_3
    const-string/jumbo v4, "power_button_instantly_locks"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 718
    const-string/jumbo v1, "1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/LockPatternUtils;->setPowerButtonInstantlyLocks(ZI)V

    goto :goto_0

    .line 722
    :cond_4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1
.end method

.method private restoreNetworkPolicies([B)V
    .locals 8

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 891
    const-string/jumbo v0, "netpolicy"

    invoke-virtual {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkPolicyManager;

    .line 892
    if-eqz p1, :cond_1

    array-length v2, p1

    if-eqz v2, :cond_1

    .line 893
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 895
    :try_start_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 896
    if-lt v3, v4, :cond_0

    if-le v3, v4, :cond_2

    .line 897
    :cond_0
    new-instance v0, Landroid/util/BackupUtils$BadVersionException;

    .line 898
    const-string/jumbo v1, "Unknown Backup Serialization Version"

    .line 897
    invoke-direct {v0, v1}, Landroid/util/BackupUtils$BadVersionException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/util/BackupUtils$BadVersionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 913
    :catch_0
    move-exception v0

    .line 915
    const-string/jumbo v1, "SettingsBackupAgent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to convert byte array to NetworkPolicies "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    :cond_1
    :goto_0
    return-void

    .line 900
    :cond_2
    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 901
    new-array v4, v3, [Landroid/net/NetworkPolicy;

    .line 902
    :goto_1
    if-ge v1, v3, :cond_4

    .line 903
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    .line 904
    if-nez v5, :cond_3

    .line 902
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 905
    :cond_3
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 906
    new-array v6, v5, [B

    .line 907
    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7, v5}, Ljava/io/DataInputStream;->read([BII)I

    .line 909
    new-instance v5, Ljava/io/DataInputStream;

    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-direct {v7, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v5, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 908
    invoke-static {v5}, Landroid/net/NetworkPolicy;->getNetworkPolicyFromBackup(Ljava/io/DataInputStream;)Landroid/net/NetworkPolicy;

    move-result-object v5

    aput-object v5, v4, v1

    goto :goto_2

    .line 912
    :cond_4
    invoke-virtual {v0, v4}, Landroid/net/NetworkPolicyManager;->setNetworkPolicies([Landroid/net/NetworkPolicy;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/util/BackupUtils$BadVersionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method private restoreNewWifiConfigData([B)V
    .locals 1

    .prologue
    .line 886
    iget-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->restoreBackupData([B)V

    .line 887
    return-void
.end method

.method private restoreSettings(Landroid/app/backup/BackupDataInput;Landroid/net/Uri;Ljava/util/HashSet;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/backup/BackupDataInput;",
            "Landroid/net/Uri;",
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 588
    invoke-virtual {p1}, Landroid/app/backup/BackupDataInput;->getDataSize()I

    move-result v0

    new-array v0, v0, [B

    .line 590
    :try_start_0
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 595
    array-length v1, v0

    invoke-direct {p0, v0, v1, p2, p3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings([BILandroid/net/Uri;Ljava/util/HashSet;)V

    .line 596
    return-void

    .line 591
    :catch_0
    move-exception v0

    .line 592
    const-string/jumbo v0, "SettingsBackupAgent"

    const-string/jumbo v1, "Couldn\'t read entity data"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    return-void
.end method

.method private restoreSettings([BILandroid/net/Uri;Ljava/util/HashSet;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/Uri;",
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 607
    sget-object v2, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 608
    sget-object v2, Landroid/provider/Settings$Secure;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    .line 609
    sget-object v3, Landroid/provider/Settings$Secure;->LEGACY_RESTORE_SETTINGS:[Ljava/lang/String;

    .line 608
    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    .line 621
    :goto_0
    const/4 v8, 0x0

    .line 622
    new-instance v13, Landroid/util/ArrayMap;

    invoke-direct {v13}, Landroid/util/ArrayMap;-><init>()V

    .line 623
    new-instance v5, Landroid/content/ContentValues;

    const/4 v2, 0x2

    invoke-direct {v5, v2}, Landroid/content/ContentValues;-><init>(I)V

    .line 624
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    .line 625
    invoke-virtual/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 627
    array-length v14, v10

    .line 628
    const/4 v3, 0x0

    move v12, v3

    :goto_1
    if-ge v12, v14, :cond_9

    .line 629
    aget-object v7, v10, v12

    .line 631
    const/4 v11, 0x0

    .line 632
    const/4 v9, 0x0

    .line 633
    invoke-virtual {v13, v7}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v3

    if-ltz v3, :cond_4

    .line 634
    invoke-virtual {v13, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 635
    const/4 v6, 0x1

    move v11, v8

    move-object v8, v3

    move v3, v6

    .line 659
    :goto_2
    if-nez v3, :cond_7

    .line 628
    :goto_3
    add-int/lit8 v3, v12, 0x1

    move v12, v3

    move v8, v11

    goto :goto_1

    .line 610
    :cond_0
    sget-object v2, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 611
    sget-object v2, Landroid/provider/Settings$System;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    .line 612
    sget-object v3, Landroid/provider/Settings$System;->LEGACY_RESTORE_SETTINGS:[Ljava/lang/String;

    .line 611
    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    goto :goto_0

    .line 613
    :cond_1
    sget-object v2, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 614
    sget-object v2, Landroid/provider/Settings$Global;->SETTINGS_TO_BACKUP:[Ljava/lang/String;

    .line 615
    sget-object v3, Landroid/provider/Settings$Global;->LEGACY_RESTORE_SETTINGS:[Ljava/lang/String;

    .line 614
    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->concat([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    goto :goto_0

    .line 617
    :cond_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Unknown URI: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 655
    :cond_3
    invoke-virtual {v13, v3, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    :cond_4
    move/from16 v0, p2

    if-ge v8, v0, :cond_a

    .line 639
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v8}, Lcom/android/providers/settings/SettingsBackupAgent;->readInt([BI)I

    move-result v6

    .line 640
    add-int/lit8 v8, v8, 0x4

    .line 641
    if-ltz v6, :cond_6

    new-instance v3, Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-direct {v3, v0, v8, v6}, Ljava/lang/String;-><init>([BII)V

    .line 642
    :goto_4
    add-int/2addr v6, v8

    .line 643
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v6}, Lcom/android/providers/settings/SettingsBackupAgent;->readInt([BI)I

    move-result v15

    .line 644
    add-int/lit8 v8, v6, 0x4

    .line 645
    const/4 v6, 0x0

    .line 646
    if-ltz v15, :cond_5

    .line 647
    new-instance v6, Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-direct {v6, v0, v8, v15}, Ljava/lang/String;-><init>([BII)V

    .line 648
    add-int/2addr v8, v15

    .line 650
    :cond_5
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 652
    const/4 v3, 0x1

    move v11, v8

    move-object v8, v6

    .line 653
    goto/16 :goto_2

    .line 641
    :cond_6
    const/4 v3, 0x0

    goto :goto_4

    .line 663
    :cond_7
    if-eqz p4, :cond_8

    move-object/from16 v0, p4

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 664
    sget-object v6, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    .line 667
    :goto_5
    move-object/from16 v0, p0

    iget v9, v0, Lcom/android/providers/settings/SettingsBackupAgent;->mRestoredFromSdkInt:I

    move-object/from16 v3, p0

    .line 666
    invoke-virtual/range {v2 .. v9}, Lcom/android/providers/settings/SettingsHelper;->restoreValue(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/content/ContentValues;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_3

    :cond_8
    move-object/from16 v6, p3

    .line 665
    goto :goto_5

    .line 673
    :cond_9
    return-void

    :cond_a
    move v3, v9

    move-object/from16 v16, v11

    move v11, v8

    move-object/from16 v8, v16

    goto/16 :goto_2
.end method

.method private restoreSoftApConfiguration([B)V
    .locals 4

    .prologue
    .line 842
    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 841
    invoke-static {v0}, Landroid/net/wifi/WifiConfiguration;->getWifiConfigFromBackup(Ljava/io/DataInputStream;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 844
    iget-object v1, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiManager;->setWifiApConfiguration(Landroid/net/wifi/WifiConfiguration;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/util/BackupUtils$BadVersionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 848
    :goto_0
    return-void

    .line 845
    :catch_0
    move-exception v0

    .line 846
    const-string/jumbo v1, "SettingsBackupAgent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to unMarshal SoftAPConfiguration "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private restoreSupplicantWifiConfigData([B[B)V
    .locals 1

    .prologue
    .line 827
    iget-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1, p2}, Landroid/net/wifi/WifiManager;->restoreSupplicantBackupData([B[B)V

    .line 828
    return-void
.end method

.method private writeBytes([BI[B)I
    .locals 2

    .prologue
    .line 936
    array-length v0, p3

    const/4 v1, 0x0

    invoke-static {p3, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy([BI[BII)V

    .line 937
    array-length v0, p3

    add-int/2addr v0, p2

    return v0
.end method

.method private writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J
    .locals 3

    .prologue
    .line 501
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 502
    invoke-virtual {v0, p4}, Ljava/util/zip/CRC32;->update([B)V

    .line 503
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    .line 504
    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 505
    return-wide p1

    .line 511
    :cond_0
    :try_start_0
    array-length v2, p4

    invoke-virtual {p5, p3, v2}, Landroid/app/backup/BackupDataOutput;->writeEntityHeader(Ljava/lang/String;I)I

    .line 512
    array-length v2, p4

    invoke-virtual {p5, p4, v2}, Landroid/app/backup/BackupDataOutput;->writeEntityData([BI)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 516
    :goto_0
    return-wide v0

    .line 513
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private writeInt([BII)I
    .locals 2

    .prologue
    .line 928
    add-int/lit8 v0, p2, 0x0

    shr-int/lit8 v1, p3, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 929
    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p3, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 930
    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p3, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 931
    add-int/lit8 v0, p2, 0x3

    shr-int/lit8 v1, p3, 0x0

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 932
    add-int/lit8 v0, p2, 0x4

    return v0
.end method

.method private writeNewChecksums([JLandroid/os/ParcelFileDescriptor;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 489
    new-instance v1, Ljava/io/DataOutputStream;

    .line 490
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 489
    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 492
    const/4 v0, 0x7

    invoke-virtual {v1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 493
    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v0, v2, :cond_0

    .line 494
    aget-wide v2, p1, v0

    invoke-virtual {v1, v2, v3}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 493
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 496
    :cond_0
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 497
    return-void
.end method


# virtual methods
.method public onBackup(Landroid/os/ParcelFileDescriptor;Landroid/app/backup/BackupDataOutput;Landroid/os/ParcelFileDescriptor;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 171
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSystemSettings()[B

    move-result-object v7

    .line 172
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSecureSettings()[B

    move-result-object v2

    .line 173
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getGlobalSettings()[B

    move-result-object v9

    .line 174
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v3

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->getLockSettings(I)[B

    move-result-object v10

    .line 175
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v3}, Lcom/android/providers/settings/SettingsHelper;->getLocaleData()[B

    move-result-object v11

    .line 176
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSoftAPConfiguration()[B

    move-result-object v12

    .line 177
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getNetworkPolicies()[B

    move-result-object v13

    .line 178
    invoke-direct/range {p0 .. p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getNewWifiConfigData()[B

    move-result-object v14

    .line 180
    invoke-direct/range {p0 .. p1}, Lcom/android/providers/settings/SettingsBackupAgent;->readOldChecksums(Landroid/os/ParcelFileDescriptor;)[J

    move-result-object v15

    .line 183
    const/4 v3, 0x0

    aget-wide v4, v15, v3

    const-string/jumbo v6, "system"

    move-object/from16 v3, p0

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v4

    .line 182
    const/4 v3, 0x0

    aput-wide v4, v15, v3

    .line 185
    const/4 v3, 0x1

    aget-wide v4, v15, v3

    const-string/jumbo v6, "secure"

    move-object/from16 v3, p0

    move-object v7, v2

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 184
    const/4 v4, 0x1

    aput-wide v2, v15, v4

    .line 187
    const/4 v2, 0x5

    aget-wide v4, v15, v2

    const-string/jumbo v6, "global"

    move-object/from16 v3, p0

    move-object v7, v9

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 186
    const/4 v4, 0x5

    aput-wide v2, v15, v4

    .line 189
    const/4 v2, 0x2

    aget-wide v4, v15, v2

    const-string/jumbo v6, "locale"

    move-object/from16 v3, p0

    move-object v7, v11

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 188
    const/4 v4, 0x2

    aput-wide v2, v15, v4

    .line 190
    const-wide/16 v2, 0x0

    const/4 v4, 0x3

    aput-wide v2, v15, v4

    .line 191
    const-wide/16 v2, 0x0

    const/4 v4, 0x4

    aput-wide v2, v15, v4

    .line 193
    const/4 v2, 0x6

    aget-wide v4, v15, v2

    const-string/jumbo v6, "lock_settings"

    move-object/from16 v3, p0

    move-object v7, v10

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 192
    const/4 v4, 0x6

    aput-wide v2, v15, v4

    .line 196
    const/4 v2, 0x7

    aget-wide v4, v15, v2

    const-string/jumbo v6, "softap_config"

    move-object/from16 v3, p0

    move-object v7, v12

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 195
    const/4 v4, 0x7

    aput-wide v2, v15, v4

    .line 199
    const/16 v2, 0x8

    aget-wide v4, v15, v2

    const-string/jumbo v6, "network_policies"

    move-object/from16 v3, p0

    move-object v7, v13

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 198
    const/16 v4, 0x8

    aput-wide v2, v15, v4

    .line 202
    const/16 v2, 0x9

    aget-wide v4, v15, v2

    const-string/jumbo v6, "wifi_new_config"

    move-object/from16 v3, p0

    move-object v7, v14

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/providers/settings/SettingsBackupAgent;->writeIfChanged(JLjava/lang/String;[BLandroid/app/backup/BackupDataOutput;)J

    move-result-wide v2

    .line 201
    const/16 v4, 0x9

    aput-wide v2, v15, v4

    .line 205
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v0, v15, v1}, Lcom/android/providers/settings/SettingsBackupAgent;->writeNewChecksums([JLandroid/os/ParcelFileDescriptor;)V

    .line 206
    return-void
.end method

.method public onCreate()V
    .locals 1

    .prologue
    .line 162
    new-instance v0, Lcom/android/providers/settings/SettingsHelper;

    invoke-direct {v0, p0}, Lcom/android/providers/settings/SettingsHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    .line 163
    const-string/jumbo v0, "wifi"

    invoke-virtual {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 164
    invoke-super {p0}, Landroid/app/backup/BackupAgentHelper;->onCreate()V

    .line 165
    return-void
.end method

.method public onFullBackup(Landroid/app/backup/FullBackupDataOutput;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 291
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSystemSettings()[B

    move-result-object v0

    .line 292
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSecureSettings()[B

    move-result-object v1

    .line 293
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getGlobalSettings()[B

    move-result-object v2

    .line 294
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->getLockSettings(I)[B

    move-result-object v3

    .line 295
    iget-object v4, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsHelper;->getLocaleData()[B

    move-result-object v4

    .line 296
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getSoftAPConfiguration()[B

    move-result-object v5

    .line 297
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getNetworkPolicies()[B

    move-result-object v6

    .line 298
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getNewWifiConfigData()[B

    move-result-object v7

    .line 302
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsBackupAgent;->getFilesDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    .line 303
    new-instance v9, Ljava/io/File;

    const-string/jumbo v10, "flattened-data"

    invoke-direct {v9, v8, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    :try_start_0
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 306
    new-instance v10, Ljava/io/BufferedOutputStream;

    invoke-direct {v10, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 307
    new-instance v8, Ljava/io/DataOutputStream;

    invoke-direct {v8, v10}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 310
    const/4 v10, 0x6

    invoke-virtual {v8, v10}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 313
    array-length v10, v0

    invoke-virtual {v8, v10}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 314
    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 318
    array-length v0, v1

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 319
    invoke-virtual {v8, v1}, Ljava/io/DataOutputStream;->write([B)V

    .line 323
    array-length v0, v2

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 324
    invoke-virtual {v8, v2}, Ljava/io/DataOutputStream;->write([B)V

    .line 326
    array-length v0, v4

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 327
    invoke-virtual {v8, v4}, Ljava/io/DataOutputStream;->write([B)V

    .line 329
    array-length v0, v3

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 330
    invoke-virtual {v8, v3}, Ljava/io/DataOutputStream;->write([B)V

    .line 332
    array-length v0, v5

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 333
    invoke-virtual {v8, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 335
    array-length v0, v6

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 336
    invoke-virtual {v8, v6}, Ljava/io/DataOutputStream;->write([B)V

    .line 340
    array-length v0, v7

    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 341
    invoke-virtual {v8, v7}, Ljava/io/DataOutputStream;->write([B)V

    .line 343
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->flush()V

    .line 346
    invoke-virtual {p0, v9, p1}, Lcom/android/providers/settings/SettingsBackupAgent;->fullBackupFile(Ljava/io/File;Landroid/app/backup/FullBackupDataOutput;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 348
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 350
    return-void

    .line 347
    :catchall_0
    move-exception v0

    .line 348
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 347
    throw v0
.end method

.method public onRestore(Landroid/app/backup/BackupDataInput;ILandroid/os/ParcelFileDescriptor;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x0

    .line 213
    iput p2, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mRestoredFromSdkInt:I

    .line 215
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 216
    invoke-static {v3}, Landroid/provider/Settings$System;->getMovedToGlobalSettings(Ljava/util/Set;)V

    .line 217
    invoke-static {v3}, Landroid/provider/Settings$Secure;->getMovedToGlobalSettings(Ljava/util/Set;)V

    move-object v0, v1

    move-object v2, v1

    .line 221
    :goto_0
    invoke-virtual {p1}, Landroid/app/backup/BackupDataInput;->readNextHeader()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 222
    invoke-virtual {p1}, Landroid/app/backup/BackupDataInput;->getKey()Ljava/lang/String;

    move-result-object v4

    .line 223
    invoke-virtual {p1}, Landroid/app/backup/BackupDataInput;->getDataSize()I

    move-result v5

    .line 224
    const-string/jumbo v6, "system"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 226
    sget-object v4, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, p1, v4, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings(Landroid/app/backup/BackupDataInput;Landroid/net/Uri;Ljava/util/HashSet;)V

    .line 227
    iget-object v4, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsHelper;->applyAudioSettings()V

    goto :goto_0

    .line 224
    :cond_0
    const-string/jumbo v6, "secure"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 231
    sget-object v4, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, p1, v4, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings(Landroid/app/backup/BackupDataInput;Landroid/net/Uri;Ljava/util/HashSet;)V

    goto :goto_0

    .line 224
    :cond_1
    const-string/jumbo v6, "global"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 235
    sget-object v4, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, p1, v4, v1}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings(Landroid/app/backup/BackupDataInput;Landroid/net/Uri;Ljava/util/HashSet;)V

    goto :goto_0

    .line 224
    :cond_2
    const-string/jumbo v6, "\uffedWIFI"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 239
    new-array v2, v5, [B

    .line 240
    invoke-virtual {p1, v2, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    goto :goto_0

    .line 224
    :cond_3
    const-string/jumbo v6, "locale"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 244
    new-array v4, v5, [B

    .line 245
    invoke-virtual {p1, v4, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    .line 246
    iget-object v6, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v6, v4, v5}, Lcom/android/providers/settings/SettingsHelper;->setLocaleData([BI)V

    goto :goto_0

    .line 224
    :cond_4
    const-string/jumbo v6, "\uffedCONFIG_WIFI"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 250
    new-array v0, v5, [B

    .line 251
    invoke-virtual {p1, v0, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    goto :goto_0

    .line 224
    :cond_5
    const-string/jumbo v6, "lock_settings"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 255
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v4

    invoke-direct {p0, v4, p1}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreLockSettings(ILandroid/app/backup/BackupDataInput;)V

    goto/16 :goto_0

    .line 224
    :cond_6
    const-string/jumbo v6, "softap_config"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 259
    new-array v4, v5, [B

    .line 260
    invoke-virtual {p1, v4, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    .line 261
    invoke-direct {p0, v4}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSoftApConfiguration([B)V

    goto/16 :goto_0

    .line 224
    :cond_7
    const-string/jumbo v6, "network_policies"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 265
    new-array v4, v5, [B

    .line 266
    invoke-virtual {p1, v4, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    .line 267
    invoke-direct {p0, v4}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreNetworkPolicies([B)V

    goto/16 :goto_0

    .line 224
    :cond_8
    const-string/jumbo v6, "wifi_new_config"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 271
    new-array v4, v5, [B

    .line 272
    invoke-virtual {p1, v4, v7, v5}, Landroid/app/backup/BackupDataInput;->readEntityData([BII)I

    .line 273
    invoke-direct {p0, v4}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreNewWifiConfigData([B)V

    goto/16 :goto_0

    .line 277
    :cond_9
    invoke-virtual {p1}, Landroid/app/backup/BackupDataInput;->skipEntityData()V

    goto/16 :goto_0

    .line 283
    :cond_a
    if-eqz v2, :cond_b

    .line 284
    invoke-direct {p0, v2, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSupplicantWifiConfigData([B[B)V

    .line 287
    :cond_b
    return-void
.end method

.method public onRestoreFile(Landroid/os/ParcelFileDescriptor;JILjava/lang/String;Ljava/lang/String;JJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 360
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 361
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 363
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 365
    const/4 v0, 0x6

    if-gt v2, v0, :cond_d

    .line 367
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 368
    invoke-static {v3}, Landroid/provider/Settings$System;->getMovedToGlobalSettings(Ljava/util/Set;)V

    .line 369
    invoke-static {v3}, Landroid/provider/Settings$Secure;->getMovedToGlobalSettings(Ljava/util/Set;)V

    .line 372
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 374
    new-array v0, v4, [B

    .line 375
    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5, v4}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 376
    sget-object v5, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0, v4, v5, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings([BILandroid/net/Uri;Ljava/util/HashSet;)V

    .line 379
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 381
    array-length v5, v0

    if-le v4, v5, :cond_0

    new-array v0, v4, [B

    .line 382
    :cond_0
    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5, v4}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 383
    sget-object v5, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0, v4, v5, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings([BILandroid/net/Uri;Ljava/util/HashSet;)V

    .line 386
    const/4 v4, 0x2

    if-lt v2, v4, :cond_2

    .line 387
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 389
    array-length v5, v0

    if-le v4, v5, :cond_1

    new-array v0, v4, [B

    .line 390
    :cond_1
    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5, v4}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 391
    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    .line 392
    sget-object v5, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0, v4, v5, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSettings([BILandroid/net/Uri;Ljava/util/HashSet;)V

    .line 396
    :cond_2
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 398
    array-length v4, v0

    if-le v3, v4, :cond_3

    new-array v0, v3, [B

    .line 399
    :cond_3
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 400
    iget-object v4, p0, Lcom/android/providers/settings/SettingsBackupAgent;->mSettingsHelper:Lcom/android/providers/settings/SettingsHelper;

    invoke-virtual {v4, v0, v3}, Lcom/android/providers/settings/SettingsHelper;->setLocaleData([BI)V

    .line 403
    const/4 v4, 0x6

    if-ge v2, v4, :cond_4

    .line 405
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 407
    new-array v5, v4, [B

    .line 408
    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v4}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 411
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 413
    new-array v4, v4, [B

    .line 414
    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 415
    invoke-direct {p0, v5, v4}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSupplicantWifiConfigData([B[B)V

    .line 418
    :cond_4
    const/4 v3, 0x3

    if-lt v2, v3, :cond_6

    .line 419
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 421
    array-length v4, v0

    if-le v3, v4, :cond_5

    new-array v0, v3, [B

    .line 422
    :cond_5
    if-lez v3, :cond_6

    .line 423
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 424
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v4

    invoke-direct {p0, v4, v0, v3}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreLockSettings(I[BI)V

    .line 428
    :cond_6
    const/4 v3, 0x4

    if-lt v2, v3, :cond_8

    .line 429
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 431
    array-length v4, v0

    if-le v3, v4, :cond_7

    new-array v0, v3, [B

    .line 432
    :cond_7
    if-lez v3, :cond_8

    .line 433
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 434
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreSoftApConfiguration([B)V

    .line 438
    :cond_8
    const/4 v3, 0x5

    if-lt v2, v3, :cond_a

    .line 439
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 441
    array-length v4, v0

    if-le v3, v4, :cond_9

    new-array v0, v3, [B

    .line 442
    :cond_9
    if-lez v3, :cond_a

    .line 443
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 444
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreNetworkPolicies([B)V

    .line 448
    :cond_a
    const/4 v3, 0x6

    if-lt v2, v3, :cond_c

    .line 449
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 451
    array-length v3, v0

    if-le v2, v3, :cond_b

    new-array v0, v2, [B

    .line 452
    :cond_b
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 453
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsBackupAgent;->restoreNewWifiConfigData([B)V

    .line 461
    :cond_c
    return-void

    .line 458
    :cond_d
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 459
    new-instance v0, Ljava/io/IOException;

    const-string/jumbo v1, "Invalid file schema"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
