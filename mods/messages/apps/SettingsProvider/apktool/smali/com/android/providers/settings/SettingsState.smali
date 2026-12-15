.class final Lcom/android/providers/settings/SettingsState;
.super Ljava/lang/Object;
.source "SettingsState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/providers/settings/SettingsState$1;,
        Lcom/android/providers/settings/SettingsState$HistoricalOperation;,
        Lcom/android/providers/settings/SettingsState$MyHandler;,
        Lcom/android/providers/settings/SettingsState$Setting;
    }
.end annotation


# static fields
.field private static final sLock:Ljava/lang/Object;

.field private static sSystemSignature:Landroid/content/pm/Signature;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "sLock"
    .end annotation
.end field

.field private static final sSystemUids:Landroid/util/SparseIntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "sLock"
    .end annotation
.end field


# instance fields
.field private final mContext:Landroid/content/Context;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private mDirty:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mHistoricalOperations:Ljava/util/List;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/providers/settings/SettingsState$HistoricalOperation;",
            ">;"
        }
    .end annotation
.end field

.field public final mKey:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private mLastNotWrittenMutationTimeMillis:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mMaxBytesPerAppPackage:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private mNextHistoricalOpIdx:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private mNextId:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mNullSetting:Lcom/android/providers/settings/SettingsState$Setting;

.field private final mPackageToMemoryUsage:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mSettings:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/android/providers/settings/SettingsState$Setting;",
            ">;"
        }
    .end annotation
.end field

.field private final mStatePersistFile:Ljava/io/File;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private mVersion:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mWriteLock:Ljava/lang/Object;

.field private mWriteScheduled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field


# direct methods
.method static synthetic -get0(Lcom/android/providers/settings/SettingsState;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/providers/settings/SettingsState;)J
    .locals 2

    iget-wide v0, p0, Lcom/android/providers/settings/SettingsState;->mNextId:J

    return-wide v0
.end method

.method static synthetic -set0(Lcom/android/providers/settings/SettingsState;J)J
    .locals 1

    iput-wide p1, p0, Lcom/android/providers/settings/SettingsState;->mNextId:J

    return-wide p1
.end method

.method static synthetic -wrap0(Lcom/android/providers/settings/SettingsState;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->doWriteState()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 138
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/providers/settings/SettingsState;->sLock:Ljava/lang/Object;

    .line 141
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    .line 80
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;Ljava/io/File;IILandroid/os/Looper;)V
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState;->mWriteLock:Ljava/lang/Object;

    .line 156
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    .line 167
    new-instance v0, Lcom/android/providers/settings/SettingsState$1;

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p0

    move-object v4, v3

    move-object v6, v3

    move-object v7, v3

    invoke-direct/range {v0 .. v7}, Lcom/android/providers/settings/SettingsState$1;-><init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState;->mNullSetting:Lcom/android/providers/settings/SettingsState$Setting;

    .line 181
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    .line 203
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState;->mContext:Landroid/content/Context;

    .line 204
    iput-object p2, p0, Lcom/android/providers/settings/SettingsState;->mLock:Ljava/lang/Object;

    .line 205
    iput-object p3, p0, Lcom/android/providers/settings/SettingsState;->mStatePersistFile:Ljava/io/File;

    .line 206
    iput p4, p0, Lcom/android/providers/settings/SettingsState;->mKey:I

    .line 207
    new-instance v0, Lcom/android/providers/settings/SettingsState$MyHandler;

    invoke-direct {v0, p0, p6}, Lcom/android/providers/settings/SettingsState$MyHandler;-><init>(Lcom/android/providers/settings/SettingsState;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    .line 208
    const/16 v0, 0x4e20

    if-ne p5, v0, :cond_1

    .line 209
    iput p5, p0, Lcom/android/providers/settings/SettingsState;->mMaxBytesPerAppPackage:I

    .line 210
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState;->mPackageToMemoryUsage:Landroid/util/ArrayMap;

    .line 216
    :goto_0
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_0

    .line 217
    new-instance v3, Ljava/util/ArrayList;

    const/16 v0, 0x14

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 216
    :cond_0
    iput-object v3, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    .line 219
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_0
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->readStateSyncLocked()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 222
    return-void

    .line 212
    :cond_1
    iput p5, p0, Lcom/android/providers/settings/SettingsState;->mMaxBytesPerAppPackage:I

    .line 213
    iput-object v3, p0, Lcom/android/providers/settings/SettingsState;->mPackageToMemoryUsage:Landroid/util/ArrayMap;

    goto :goto_0

    .line 219
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 416
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    if-nez v0, :cond_0

    .line 417
    return-void

    .line 419
    :cond_0
    new-instance v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;

    .line 420
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 421
    if-eqz p2, :cond_1

    new-instance v5, Lcom/android/providers/settings/SettingsState$Setting;

    invoke-direct {v5, p0, p2}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V

    :cond_1
    move-object v1, p0

    move-object v4, p1

    .line 419
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState$HistoricalOperation;-><init>(Lcom/android/providers/settings/SettingsState;JLjava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 422
    iget v1, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    iget-object v2, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_3

    .line 423
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 427
    :goto_0
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    .line 428
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_2

    .line 429
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    .line 431
    :cond_2
    return-void

    .line 425
    :cond_3
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    iget v2, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    invoke-interface {v1, v2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private static base64Decode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 995
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState;->fromBytes([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static base64Encode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 991
    invoke-static {p0}, Lcom/android/providers/settings/SettingsState;->toBytes(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private doWriteState()V
    .locals 17

    .prologue
    .line 572
    const/4 v11, 0x0

    .line 576
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/providers/settings/SettingsState;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 577
    :try_start_0
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    .line 578
    new-instance v13, Landroid/util/ArrayMap;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-direct {v13, v3}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 579
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/android/providers/settings/SettingsState;->mDirty:Z

    .line 580
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/android/providers/settings/SettingsState;->mWriteScheduled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    .line 583
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/android/providers/settings/SettingsState;->mWriteLock:Ljava/lang/Object;

    monitor-enter v14

    .line 588
    :try_start_1
    new-instance v15, Landroid/util/AtomicFile;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/providers/settings/SettingsState;->mStatePersistFile:Ljava/io/File;

    invoke-direct {v15, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 589
    const/4 v2, 0x0

    .line 591
    :try_start_2
    invoke-virtual {v15}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result-object v10

    .line 593
    :try_start_3
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v2

    .line 594
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v10, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 595
    const-string/jumbo v3, "http://xmlpull.org/v1/doc/features.html#indent-output"

    .line 596
    const/4 v4, 0x1

    .line 595
    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 597
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 598
    const-string/jumbo v3, "settings"

    const/4 v4, 0x0

    invoke-interface {v2, v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 599
    const-string/jumbo v3, "version"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-interface {v2, v4, v3, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 601
    invoke-virtual {v13}, Landroid/util/ArrayMap;->size()I

    move-result v16

    .line 602
    const/4 v1, 0x0

    move v12, v1

    :goto_0
    move/from16 v0, v16

    if-ge v12, v0, :cond_0

    .line 603
    invoke-virtual {v13, v12}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/android/providers/settings/SettingsState$Setting;

    move-object v9, v0

    .line 605
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getName()Ljava/lang/String;

    move-result-object v4

    .line 606
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 607
    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->getTag()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9}, Lcom/android/providers/settings/SettingsState$Setting;->isDefaultFromSystem()Z

    move-result v9

    .line 605
    invoke-static/range {v1 .. v9}, Lcom/android/providers/settings/SettingsState;->writeSingleSetting(ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 602
    add-int/lit8 v1, v12, 0x1

    move v12, v1

    goto :goto_0

    .line 576
    :catchall_0
    move-exception v1

    monitor-exit v2

    throw v1

    .line 615
    :cond_0
    :try_start_4
    const-string/jumbo v1, "settings"

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 616
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 617
    invoke-virtual {v15, v10}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 619
    const/4 v1, 0x1

    .line 628
    :try_start_5
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_1
    monitor-exit v14

    .line 632
    if-eqz v1, :cond_1

    .line 633
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/providers/settings/SettingsState;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 634
    :try_start_6
    const-string/jumbo v1, "persist"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v1, v3}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    monitor-exit v2

    .line 637
    :cond_1
    return-void

    .line 624
    :catch_0
    move-exception v1

    .line 625
    :goto_2
    :try_start_7
    const-string/jumbo v3, "SettingsState"

    const-string/jumbo v4, "Failed to write settings, restoring backup"

    invoke-static {v3, v4, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 626
    invoke-virtual {v15, v2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 628
    :try_start_8
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    move v1, v11

    goto :goto_1

    .line 627
    :catchall_1
    move-exception v1

    move-object v10, v2

    .line 628
    :goto_3
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 627
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 583
    :catchall_2
    move-exception v1

    monitor-exit v14

    throw v1

    .line 633
    :catchall_3
    move-exception v1

    monitor-exit v2

    throw v1

    .line 627
    :catchall_4
    move-exception v1

    goto :goto_3

    :catchall_5
    move-exception v1

    move-object v10, v2

    goto :goto_3

    .line 624
    :catch_1
    move-exception v1

    move-object v2, v10

    goto :goto_2
.end method

.method private static fromBytes([B)Ljava/lang/String;
    .locals 5

    .prologue
    .line 1014
    new-instance v1, Ljava/lang/StringBuffer;

    array-length v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1016
    array-length v0, p0

    add-int/lit8 v2, v0, -0x1

    .line 1018
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    .line 1019
    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v0, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    int-to-char v3, v3

    .line 1020
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1018
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 1022
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getValueAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 684
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    const/16 v1, 0x79

    if-lt v0, v1, :cond_2

    .line 685
    invoke-interface {p1, v2, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 686
    if-eqz v0, :cond_0

    .line 687
    return-object v0

    .line 689
    :cond_0
    invoke-interface {p1, v2, p3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 690
    if-eqz v0, :cond_1

    .line 691
    invoke-static {v0}, Lcom/android/providers/settings/SettingsState;->base64Decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 694
    :cond_1
    return-object v2

    .line 697
    :cond_2
    invoke-interface {p1, v2, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 698
    const-string/jumbo v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 699
    return-object v2

    .line 701
    :cond_3
    return-object v0
.end method

.method private hasSettingLocked(Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 531
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static isBinary(Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 976
    if-nez p0, :cond_0

    .line 977
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    :cond_0
    move v0, v1

    .line 980
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_5

    .line 981
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 982
    const/16 v4, 0x20

    if-lt v2, v4, :cond_2

    const v4, 0xd7ff

    if-gt v2, v4, :cond_2

    :cond_1
    move v2, v3

    .line 983
    :goto_1
    if-nez v2, :cond_4

    .line 984
    return v3

    .line 982
    :cond_2
    const v4, 0xe000

    if-lt v2, v4, :cond_3

    const v4, 0xfffd

    if-le v2, v4, :cond_1

    :cond_3
    move v2, v1

    goto :goto_1

    .line 980
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 987
    :cond_5
    return v1
.end method

.method public static isSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 1026
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/android/providers/settings/SettingsState;->isSystemPackage(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public static isSystemPackage(Landroid/content/Context;Ljava/lang/String;I)Z
    .locals 11

    .prologue
    const/16 v6, 0x2710

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 1030
    sget-object v1, Lcom/android/providers/settings/SettingsState;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1031
    :try_start_0
    const-string/jumbo v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit v1

    .line 1032
    return v10

    .line 1036
    :cond_0
    :try_start_1
    const-string/jumbo v0, "com.android.shell"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1037
    const-string/jumbo v0, "root"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v0

    .line 1036
    if-eqz v0, :cond_2

    :cond_1
    monitor-exit v1

    .line 1038
    return v9

    .line 1042
    :cond_2
    :try_start_2
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 1043
    if-ge v0, v6, :cond_3

    .line 1044
    sget-object v2, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0, v0}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v1

    .line 1045
    return v10

    .line 1053
    :cond_3
    :try_start_3
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .line 1055
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result-wide v4

    .line 1059
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;II)I
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-result v3

    .line 1066
    :try_start_5
    invoke-static {v3}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    if-ge v0, v6, :cond_4

    .line 1067
    sget-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3, v3}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1116
    :try_start_6
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    monitor-exit v1

    .line 1068
    return v10

    .line 1061
    :catch_0
    move-exception v0

    .line 1116
    :try_start_7
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    monitor-exit v1

    .line 1062
    return v9

    .line 1072
    :cond_4
    :try_start_8
    sget-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3}, Landroid/util/SparseIntArray;->indexOfKey(I)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-result v0

    if-ltz v0, :cond_5

    .line 1116
    :try_start_9
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    monitor-exit v1

    .line 1073
    return v10

    .line 1078
    :cond_5
    :try_start_a
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    .line 1077
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 1079
    invoke-virtual {v0}, Landroid/content/pm/PackageManagerInternal;->getSetupWizardPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1080
    sget-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3, v3}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 1116
    :try_start_b
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    monitor-exit v1

    .line 1081
    return v10

    .line 1087
    :cond_6
    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1088
    const/16 v6, 0x40

    .line 1087
    invoke-virtual {v0, p1, v6, v2}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 1089
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_7

    .line 1091
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_7

    .line 1093
    sget-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3, v3}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 1116
    :try_start_d
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    monitor-exit v1

    .line 1094
    return v10

    .line 1096
    :catch_1
    move-exception v0

    .line 1116
    :try_start_e
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    monitor-exit v1

    .line 1097
    return v9

    .line 1101
    :cond_7
    :try_start_f
    sget-object v2, Lcom/android/providers/settings/SettingsState;->sSystemSignature:Landroid/content/pm/Signature;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    if-nez v2, :cond_8

    .line 1103
    :try_start_10
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 1104
    const-string/jumbo v6, "android"

    const/16 v7, 0x40

    .line 1105
    const/4 v8, 0x0

    .line 1103
    invoke-virtual {v2, v6, v7, v8}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 1105
    const/4 v6, 0x0

    .line 1103
    aget-object v2, v2, v6

    sput-object v2, Lcom/android/providers/settings/SettingsState;->sSystemSignature:Landroid/content/pm/Signature;
    :try_end_10
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10 .. :try_end_10} :catch_2
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 1111
    :cond_8
    :try_start_11
    sget-object v2, Lcom/android/providers/settings/SettingsState;->sSystemSignature:Landroid/content/pm/Signature;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v6, 0x0

    aget-object v0, v0, v6

    invoke-virtual {v2, v0}, Landroid/content/pm/Signature;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1112
    sget-object v0, Lcom/android/providers/settings/SettingsState;->sSystemUids:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3, v3}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    .line 1116
    :try_start_12
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    monitor-exit v1

    .line 1113
    return v10

    .line 1106
    :catch_2
    move-exception v0

    .line 1116
    :try_start_13
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    monitor-exit v1

    .line 1108
    return v9

    .line 1116
    :cond_9
    :try_start_14
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    monitor-exit v1

    .line 1119
    return v9

    .line 1115
    :catchall_0
    move-exception v0

    .line 1116
    :try_start_15
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1115
    throw v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    .line 1030
    :catchall_1
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private parseSettingsLocked(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .prologue
    const/4 v12, 0x3

    const/4 v9, 0x0

    .line 758
    const-string/jumbo v0, "version"

    invoke-interface {p1, v9, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    .line 760
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v10

    .line 762
    :cond_0
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 763
    if-ne v0, v12, :cond_1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    if-le v1, v10, :cond_2

    .line 764
    :cond_1
    if-eq v0, v12, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 768
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 769
    const-string/jumbo v1, "setting"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 770
    const-string/jumbo v0, "id"

    invoke-interface {p1, v9, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 771
    const-string/jumbo v0, "name"

    invoke-interface {p1, v9, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 772
    const-string/jumbo v0, "value"

    const-string/jumbo v1, "valueBase64"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/providers/settings/SettingsState;->getValueAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 773
    const-string/jumbo v0, "package"

    invoke-interface {p1, v9, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 774
    const-string/jumbo v0, "defaultValue"

    .line 775
    const-string/jumbo v1, "defaultValueBase64"

    .line 774
    invoke-direct {p0, p1, v0, v1}, Lcom/android/providers/settings/SettingsState;->getValueAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 777
    const/4 v7, 0x0

    .line 778
    if-eqz v4, :cond_3

    .line 780
    const-string/jumbo v0, "defaultSysSet"

    .line 779
    invoke-interface {p1, v9, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    .line 781
    const-string/jumbo v0, "tag"

    const-string/jumbo v1, "tagBase64"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/providers/settings/SettingsState;->getValueAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 783
    :goto_1
    iget-object v11, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    new-instance v0, Lcom/android/providers/settings/SettingsState$Setting;

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v11, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 791
    :cond_2
    return-void

    :cond_3
    move-object v6, v9

    goto :goto_1
.end method

.method private parseStateLocked(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x3

    .line 740
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    .line 742
    :cond_0
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    .line 743
    if-ne v1, v3, :cond_1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    if-le v2, v0, :cond_2

    .line 744
    :cond_1
    if-eq v1, v3, :cond_0

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    .line 748
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 749
    const-string/jumbo v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 750
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsState;->parseSettingsLocked(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_0

    .line 753
    :cond_2
    return-void
.end method

.method private readStateSyncLocked()V
    .locals 4

    .prologue
    .line 709
    :try_start_0
    new-instance v0, Landroid/util/AtomicFile;

    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mStatePersistFile:Ljava/io/File;

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 716
    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 717
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 718
    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsState;->parseStateLocked(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 724
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 726
    return-void

    .line 710
    :catch_0
    move-exception v0

    .line 711
    const-string/jumbo v0, "SettingsState"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "No settings state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/providers/settings/SettingsState;->mStatePersistFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 712
    const-string/jumbo v0, "initialize"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 713
    return-void

    .line 719
    :catch_1
    move-exception v0

    .line 720
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed parsing settings file: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/providers/settings/SettingsState;->mStatePersistFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 721
    const-string/jumbo v3, "SettingsState"

    invoke-static {v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 723
    :catchall_0
    move-exception v0

    .line 724
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 723
    throw v0
.end method

.method private scheduleWriteIfNeededLocked()V
    .locals 1

    .prologue
    .line 536
    iget-boolean v0, p0, Lcom/android/providers/settings/SettingsState;->mDirty:Z

    if-nez v0, :cond_0

    .line 537
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/providers/settings/SettingsState;->mDirty:Z

    .line 538
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->writeStateAsyncLocked()V

    .line 540
    :cond_0
    return-void
.end method

.method static setValueAttribute(Ljava/lang/String;Ljava/lang/String;ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 665
    const/16 v0, 0x79

    if-lt p2, v0, :cond_2

    .line 666
    if-nez p4, :cond_0

    .line 681
    :goto_0
    return-void

    .line 668
    :cond_0
    invoke-static {p4}, Lcom/android/providers/settings/SettingsState;->isBinary(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 669
    invoke-static {p4}, Lcom/android/providers/settings/SettingsState;->base64Encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v1, p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 671
    :cond_1
    invoke-interface {p3, v1, p0, p4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 675
    :cond_2
    if-nez p4, :cond_3

    .line 676
    const-string/jumbo v0, "null"

    invoke-interface {p3, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 678
    :cond_3
    invoke-interface {p3, v1, p0, p4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0
.end method

.method public static stateFileExists(Ljava/io/File;)Z
    .locals 1

    .prologue
    .line 734
    new-instance v0, Landroid/util/AtomicFile;

    invoke-direct {v0, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 735
    invoke-virtual {v0}, Landroid/util/AtomicFile;->exists()Z

    move-result v0

    return v0
.end method

.method private static toBytes(Ljava/lang/String;)[B
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 1003
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    new-array v2, v1, [B

    move v1, v0

    .line 1005
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_0

    .line 1006
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1007
    add-int/lit8 v4, v1, 0x1

    shr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v2, v1

    .line 1008
    add-int/lit8 v1, v4, 0x1

    int-to-byte v3, v3

    aput-byte v3, v2, v4

    .line 1005
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1010
    :cond_0
    return-object v2
.end method

.method private updateMemoryUsagePerPackageLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 497
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mMaxBytesPerAppPackage:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 498
    return-void

    .line 501
    :cond_0
    const-string/jumbo v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 502
    return-void

    .line 505
    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    move v4, v0

    .line 506
    :goto_0
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    move v3, v0

    .line 507
    :goto_1
    if-eqz p4, :cond_4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    move v2, v0

    .line 508
    :goto_2
    if-eqz p5, :cond_5

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v0

    .line 509
    :goto_3
    add-int/2addr v0, v3

    sub-int/2addr v0, v4

    sub-int v2, v0, v2

    .line 512
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mPackageToMemoryUsage:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 513
    if-eqz v0, :cond_6

    .line 514
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, v2

    .line 513
    :goto_4
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 516
    iget v1, p0, Lcom/android/providers/settings/SettingsState;->mMaxBytesPerAppPackage:I

    if-le v0, v1, :cond_7

    .line 517
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "You are adding too many system settings. You should stop using system settings for app specific data package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    move v4, v1

    .line 505
    goto :goto_0

    :cond_3
    move v3, v1

    .line 506
    goto :goto_1

    :cond_4
    move v2, v1

    .line 507
    goto :goto_2

    :cond_5
    move v0, v1

    .line 508
    goto :goto_3

    :cond_6
    move v0, v2

    .line 514
    goto :goto_4

    .line 527
    :cond_7
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mPackageToMemoryUsage:Landroid/util/ArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    return-void
.end method

.method static writeSingleSetting(ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 642
    if-eqz p2, :cond_0

    invoke-static {p2}, Lcom/android/providers/settings/SettingsState;->isBinary(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p3, :cond_1

    .line 645
    :cond_0
    return-void

    .line 642
    :cond_1
    invoke-static {p3}, Lcom/android/providers/settings/SettingsState;->isBinary(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 643
    if-eqz p6, :cond_0

    invoke-static {p6}, Lcom/android/providers/settings/SettingsState;->isBinary(Ljava/lang/String;)Z

    move-result v0

    .line 642
    if-nez v0, :cond_0

    .line 647
    const-string/jumbo v0, "setting"

    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 648
    const-string/jumbo v0, "id"

    invoke-interface {p1, v2, v0, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 649
    const-string/jumbo v0, "name"

    invoke-interface {p1, v2, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 650
    const-string/jumbo v0, "value"

    const-string/jumbo v1, "valueBase64"

    invoke-static {v0, v1, p0, p1, p4}, Lcom/android/providers/settings/SettingsState;->setValueAttribute(Ljava/lang/String;Ljava/lang/String;ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 652
    const-string/jumbo v0, "package"

    invoke-interface {p1, v2, v0, p6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 653
    if-eqz p5, :cond_2

    .line 654
    const-string/jumbo v0, "defaultValue"

    const-string/jumbo v1, "defaultValueBase64"

    invoke-static {v0, v1, p0, p1, p5}, Lcom/android/providers/settings/SettingsState;->setValueAttribute(Ljava/lang/String;Ljava/lang/String;ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 656
    const-string/jumbo v0, "defaultSysSet"

    invoke-static {p8}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 657
    const-string/jumbo v0, "tag"

    const-string/jumbo v1, "tagBase64"

    invoke-static {v0, v1, p0, p1, p7}, Lcom/android/providers/settings/SettingsState;->setValueAttribute(Ljava/lang/String;Ljava/lang/String;ILorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 660
    :cond_2
    const-string/jumbo v0, "setting"

    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 661
    return-void
.end method

.method private writeStateAsyncLocked()V
    .locals 10

    .prologue
    const-wide/16 v8, 0x7d0

    const-wide/16 v6, 0xc8

    const/4 v4, 0x1

    .line 543
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 545
    iget-boolean v2, p0, Lcom/android/providers/settings/SettingsState;->mWriteScheduled:Z

    if-eqz v2, :cond_1

    .line 546
    iget-object v2, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 550
    iget-wide v2, p0, Lcom/android/providers/settings/SettingsState;->mLastNotWrittenMutationTimeMillis:J

    .line 549
    sub-long v2, v0, v2

    .line 551
    cmp-long v2, v2, v8

    if-ltz v2, :cond_0

    .line 552
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 553
    return-void

    .line 557
    :cond_0
    iget-wide v2, p0, Lcom/android/providers/settings/SettingsState;->mLastNotWrittenMutationTimeMillis:J

    add-long/2addr v2, v8

    sub-long v0, v2, v0

    .line 558
    const-wide/16 v2, 0x0

    .line 557
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 559
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 561
    iget-object v2, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 562
    iget-object v3, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 569
    :goto_0
    return-void

    .line 564
    :cond_1
    iput-wide v0, p0, Lcom/android/providers/settings/SettingsState;->mLastNotWrittenMutationTimeMillis:J

    .line 565
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 566
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, v6, v7}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 567
    iput-boolean v4, p0, Lcom/android/providers/settings/SettingsState;->mWriteScheduled:Z

    goto :goto_0
.end method


# virtual methods
.method public deleteSettingLocked(Ljava/lang/String;)Z
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 356
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsState;->hasSettingLocked(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 357
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 360
    :cond_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/providers/settings/SettingsState$Setting;

    .line 362
    invoke-static {v6}, Lcom/android/providers/settings/SettingsState$Setting;->-get1(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6}, Lcom/android/providers/settings/SettingsState$Setting;->-get2(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v2

    .line 363
    invoke-static {v6}, Lcom/android/providers/settings/SettingsState$Setting;->-get0(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v5, v3

    .line 362
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    const-string/jumbo v0, "delete"

    invoke-direct {p0, v0, v6}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 367
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 369
    const/4 v0, 0x1

    return v0
.end method

.method public destroyLocked(Ljava/lang/Runnable;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 403
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 404
    if-eqz p1, :cond_1

    .line 405
    iget-boolean v0, p0, Lcom/android/providers/settings/SettingsState;->mDirty:Z

    if-eqz v0, :cond_0

    .line 407
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 409
    return-void

    .line 411
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 413
    :cond_1
    return-void
.end method

.method public dumpHistoricalOperations(Ljava/io/PrintWriter;)V
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 466
    iget-object v2, p0, Lcom/android/providers/settings/SettingsState;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 467
    :try_start_0
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v2

    .line 468
    return-void

    .line 470
    :cond_0
    :try_start_1
    const-string/jumbo v1, "Historical operations"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 471
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    move v1, v0

    .line 472
    :goto_0
    if-ge v1, v3, :cond_3

    .line 473
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mNextHistoricalOpIdx:I

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, v1

    .line 474
    if-gez v0, :cond_1

    .line 475
    add-int/2addr v0, v3

    .line 477
    :cond_1
    iget-object v4, p0, Lcom/android/providers/settings/SettingsState;->mHistoricalOperations:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;

    .line 478
    iget-wide v4, v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mTimestamp:J

    invoke-static {v4, v5}, Landroid/util/TimeUtils;->formatForLogging(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 479
    const-string/jumbo v4, " "

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 480
    iget-object v4, v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mOperation:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 481
    iget-object v4, v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mSetting:Lcom/android/providers/settings/SettingsState$Setting;

    if-eqz v4, :cond_2

    .line 482
    const-string/jumbo v4, " "

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 486
    iget-object v0, v0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mSetting:Lcom/android/providers/settings/SettingsState$Setting;

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 488
    :cond_2
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 472
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 490
    :cond_3
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 491
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    .line 493
    return-void

    .line 466
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public getNullSetting()Lcom/android/providers/settings/SettingsState$Setting;
    .locals 1

    .prologue
    .line 230
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mNullSetting:Lcom/android/providers/settings/SettingsState$Setting;

    return-object v0
.end method

.method public getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;
    .locals 2

    .prologue
    .line 280
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mNullSetting:Lcom/android/providers/settings/SettingsState$Setting;

    return-object v0

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState$Setting;

    .line 284
    if-eqz v0, :cond_1

    .line 285
    new-instance v1, Lcom/android/providers/settings/SettingsState$Setting;

    invoke-direct {v1, p0, v0}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V

    return-object v1

    .line 287
    :cond_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mNullSetting:Lcom/android/providers/settings/SettingsState$Setting;

    return-object v0
.end method

.method public getSettingNamesLocked()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 269
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 270
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 271
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_0

    .line 272
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 273
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 271
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 275
    :cond_0
    return-object v2
.end method

.method public getVersionLocked()I
    .locals 1

    .prologue
    .line 226
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    return v0
.end method

.method public insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 9

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x0

    .line 319
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    return v5

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState$Setting;

    .line 324
    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-get2(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v2

    move-object v8, v2

    .line 325
    :goto_0
    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-get0(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 328
    :goto_1
    if-eqz v0, :cond_3

    move-object v1, p2

    move v2, p4

    move-object v3, p5

    move-object v4, p3

    .line 329
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState$Setting;->update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4

    .line 330
    return v5

    :cond_1
    move-object v8, v1

    .line 324
    goto :goto_0

    :cond_2
    move-object v7, v1

    .line 325
    goto :goto_1

    .line 334
    :cond_3
    new-instance v0, Lcom/android/providers/settings/SettingsState$Setting;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    move-object v5, p5

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 335
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    :cond_4
    const-string/jumbo v1, "update"

    invoke-direct {p0, v1, v0}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 341
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p5

    move-object v2, v8

    move-object v3, p2

    move-object v4, v7

    .line 340
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 345
    const/4 v0, 0x1

    return v0
.end method

.method public onPackageRemovedLocked(Ljava/lang/String;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 247
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 248
    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_0
    if-ltz v2, :cond_2

    .line 249
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 251
    sget-object v3, Landroid/provider/Settings$System;->PUBLIC_SETTINGS:Ljava/util/Set;

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 252
    sget-object v3, Landroid/provider/Settings$System;->PRIVATE_SETTINGS:Ljava/util/Set;

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 251
    if-eqz v0, :cond_1

    :cond_0
    move v0, v1

    .line 248
    :goto_1
    add-int/lit8 v1, v2, -0x1

    move v2, v1

    move v1, v0

    goto :goto_0

    .line 255
    :cond_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState$Setting;

    .line 256
    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-get1(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 257
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 258
    const/4 v0, 0x1

    goto :goto_1

    .line 262
    :cond_2
    if-eqz v1, :cond_3

    .line 263
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 265
    :cond_3
    return-void

    :cond_4
    move v0, v1

    goto :goto_1
.end method

.method public persistSyncLocked()V
    .locals 2

    .prologue
    .line 350
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 351
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->doWriteState()V

    .line 352
    return-void
.end method

.method public resetSettingDefaultValueLocked(Ljava/lang/String;)V
    .locals 11

    .prologue
    const/4 v4, 0x0

    .line 302
    invoke-virtual {p0, p1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 303
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v9

    .line 305
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v10

    .line 306
    new-instance v0, Lcom/android/providers/settings/SettingsState$Setting;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v3

    .line 307
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getTag()Ljava/lang/String;

    move-result-object v6

    .line 308
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getId()Ljava/lang/String;

    move-result-object v8

    .line 307
    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    .line 306
    invoke-direct/range {v0 .. v8}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 309
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 311
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v2, v9

    move-object v4, v10

    .line 310
    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 314
    :cond_0
    return-void
.end method

.method public resetSettingLocked(Ljava/lang/String;)Z
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 374
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsState;->hasSettingLocked(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 375
    :cond_0
    return v3

    .line 378
    :cond_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsState$Setting;

    .line 380
    new-instance v6, Lcom/android/providers/settings/SettingsState$Setting;

    invoke-direct {v6, p0, v0}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 381
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v4

    .line 384
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->reset()Z

    move-result v1

    if-nez v1, :cond_2

    .line 385
    return v3

    .line 388
    :cond_2
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v3

    .line 389
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v5

    .line 391
    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-get1(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    const-string/jumbo v0, "reset"

    invoke-direct {p0, v0, v6}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 396
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 398
    const/4 v0, 0x1

    return v0
.end method

.method public setVersionLocked(I)V
    .locals 1

    .prologue
    .line 235
    iget v0, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    if-ne p1, v0, :cond_0

    .line 236
    return-void

    .line 238
    :cond_0
    iput p1, p0, Lcom/android/providers/settings/SettingsState;->mVersion:I

    .line 240
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    .line 241
    return-void
.end method

.method public updateSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 1

    .prologue
    .line 293
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsState;->hasSettingLocked(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 294
    const/4 v0, 0x0

    return v0

    .line 297
    :cond_0
    invoke-virtual/range {p0 .. p5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v0

    return v0
.end method
