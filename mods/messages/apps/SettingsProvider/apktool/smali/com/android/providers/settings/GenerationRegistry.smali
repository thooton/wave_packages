.class final Lcom/android/providers/settings/GenerationRegistry;
.super Ljava/lang/Object;
.source "GenerationRegistry.java"


# instance fields
.field private mBackingStore:Landroid/util/MemoryIntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mKeyToIndexMap:Landroid/util/SparseIntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    .line 48
    iput-object p1, p0, Lcom/android/providers/settings/GenerationRegistry;->mLock:Ljava/lang/Object;

    .line 49
    return-void
.end method

.method private destroyBackingStore()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 134
    iget-object v0, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;

    if-eqz v0, :cond_0

    .line 136
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;

    invoke-virtual {v0}, Landroid/util/MemoryIntArray;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    :goto_0
    iput-object v3, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;

    .line 145
    :cond_0
    return-void

    .line 140
    :catch_0
    move-exception v0

    .line 141
    const-string/jumbo v1, "GenerationRegistry"

    const-string/jumbo v2, "Cannot close generation memory array"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private static findNextEmptyIndex(Landroid/util/MemoryIntArray;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 180
    invoke-virtual {p0}, Landroid/util/MemoryIntArray;->size()I

    move-result v1

    .line 181
    :goto_0
    if-ge v0, v1, :cond_1

    .line 182
    invoke-virtual {p0, v0}, Landroid/util/MemoryIntArray;->get(I)I

    move-result v2

    if-nez v2, :cond_0

    .line 183
    return v0

    .line 181
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 186
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private getBackingStoreLocked()Landroid/util/MemoryIntArray;
    .locals 3

    .prologue
    .line 115
    iget-object v0, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;

    if-nez v0, :cond_0

    .line 120
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0xd

    .line 122
    :try_start_0
    new-instance v1, Landroid/util/MemoryIntArray;

    invoke-direct {v1, v0}, Landroid/util/MemoryIntArray;-><init>(I)V

    iput-object v1, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/providers/settings/GenerationRegistry;->mBackingStore:Landroid/util/MemoryIntArray;

    return-object v0

    .line 126
    :catch_0
    move-exception v0

    .line 127
    const-string/jumbo v1, "GenerationRegistry"

    const-string/jumbo v2, "Error creating generation tracker"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private static getKeyIndexLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 162
    const/4 v0, -0x1

    invoke-virtual {p1, p0, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 163
    if-gez v0, :cond_0

    .line 164
    invoke-static {p2}, Lcom/android/providers/settings/GenerationRegistry;->findNextEmptyIndex(Landroid/util/MemoryIntArray;)I

    move-result v0

    .line 165
    if-ltz v0, :cond_1

    .line 166
    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/util/MemoryIntArray;->set(II)V

    .line 167
    invoke-virtual {p1, p0, v0}, Landroid/util/SparseIntArray;->append(II)V

    .line 176
    :cond_0
    :goto_0
    return v0

    .line 173
    :cond_1
    const-string/jumbo v1, "GenerationRegistry"

    const-string/jumbo v2, "Could not allocate generation index"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private static resetSlotForKeyLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 149
    const/4 v0, -0x1

    invoke-virtual {p1, p0, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 150
    if-ltz v0, :cond_0

    .line 151
    invoke-virtual {p1, p0}, Landroid/util/SparseIntArray;->delete(I)V

    .line 152
    invoke-virtual {p2, v0, v1}, Landroid/util/MemoryIntArray;->set(II)V

    .line 158
    :cond_0
    return-void
.end method


# virtual methods
.method public addGenerationData(Landroid/os/Bundle;I)V
    .locals 4

    .prologue
    .line 70
    iget-object v1, p0, Lcom/android/providers/settings/GenerationRegistry;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 71
    :try_start_0
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->getBackingStoreLocked()Landroid/util/MemoryIntArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 73
    if-eqz v0, :cond_0

    .line 74
    :try_start_1
    iget-object v2, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    invoke-static {p2, v2, v0}, Lcom/android/providers/settings/GenerationRegistry;->getKeyIndexLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)I

    move-result v2

    .line 75
    if-ltz v2, :cond_0

    .line 76
    const-string/jumbo v3, "_track_generation"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 78
    const-string/jumbo v3, "_generation_index"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string/jumbo v3, "_generation"

    .line 80
    invoke-virtual {v0, v2}, Landroid/util/MemoryIntArray;->get(I)I

    move-result v0

    .line 79
    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    monitor-exit v1

    .line 92
    return-void

    .line 87
    :catch_0
    move-exception v0

    .line 88
    :try_start_2
    const-string/jumbo v2, "GenerationRegistry"

    const-string/jumbo v3, "Error adding generation data"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->destroyBackingStore()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 70
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public incrementGeneration(I)V
    .locals 4

    .prologue
    .line 52
    iget-object v1, p0, Lcom/android/providers/settings/GenerationRegistry;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 53
    :try_start_0
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->getBackingStoreLocked()Landroid/util/MemoryIntArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 54
    if-eqz v0, :cond_0

    .line 56
    :try_start_1
    iget-object v2, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    invoke-static {p1, v2, v0}, Lcom/android/providers/settings/GenerationRegistry;->getKeyIndexLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)I

    move-result v2

    .line 57
    if-ltz v2, :cond_0

    .line 58
    invoke-virtual {v0, v2}, Landroid/util/MemoryIntArray;->get(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 59
    invoke-virtual {v0, v2, v3}, Landroid/util/MemoryIntArray;->set(II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    monitor-exit v1

    .line 67
    return-void

    .line 61
    :catch_0
    move-exception v0

    .line 62
    :try_start_2
    const-string/jumbo v2, "GenerationRegistry"

    const-string/jumbo v3, "Error updating generation id"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->destroyBackingStore()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 52
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onUserRemoved(I)V
    .locals 4

    .prologue
    .line 95
    iget-object v1, p0, Lcom/android/providers/settings/GenerationRegistry;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 96
    :try_start_0
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->getBackingStoreLocked()Landroid/util/MemoryIntArray;

    move-result-object v0

    .line 97
    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-lez v2, :cond_0

    .line 100
    const/4 v2, 0x2

    .line 99
    :try_start_1
    invoke-static {v2, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v2

    .line 101
    iget-object v3, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    invoke-static {v2, v3, v0}, Lcom/android/providers/settings/GenerationRegistry;->resetSlotForKeyLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)V

    .line 104
    const/4 v2, 0x1

    .line 103
    invoke-static {v2, p1}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v2

    .line 105
    iget-object v3, p0, Lcom/android/providers/settings/GenerationRegistry;->mKeyToIndexMap:Landroid/util/SparseIntArray;

    invoke-static {v2, v3, v0}, Lcom/android/providers/settings/GenerationRegistry;->resetSlotForKeyLocked(ILandroid/util/SparseIntArray;Landroid/util/MemoryIntArray;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    monitor-exit v1

    .line 112
    return-void

    .line 106
    :catch_0
    move-exception v0

    .line 107
    :try_start_2
    const-string/jumbo v2, "GenerationRegistry"

    const-string/jumbo v3, "Error cleaning up for user"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    invoke-direct {p0}, Lcom/android/providers/settings/GenerationRegistry;->destroyBackingStore()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 95
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
