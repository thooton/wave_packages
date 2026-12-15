.class Lcom/android/providers/settings/SettingsProvider$2;
.super Lcom/android/internal/content/PackageMonitor;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/providers/settings/SettingsProvider;->registerBroadcastReceivers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/providers/settings/SettingsProvider;


# direct methods
.method constructor <init>(Lcom/android/providers/settings/SettingsProvider;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/providers/settings/SettingsProvider$2;->this$0:Lcom/android/providers/settings/SettingsProvider;

    .line 771
    invoke-direct {p0}, Lcom/android/internal/content/PackageMonitor;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onPackageRemoved(Ljava/lang/String;I)V
    .locals 3

    .prologue
    .line 774
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$2;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 775
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$2;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get4(Lcom/android/providers/settings/SettingsProvider;)Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    move-result-object v0

    .line 776
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .line 775
    invoke-virtual {v0, p1, v2}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->onPackageRemovedLocked(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 778
    return-void

    .line 774
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onUidRemoved(I)V
    .locals 2

    .prologue
    .line 782
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$2;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get2(Lcom/android/providers/settings/SettingsProvider;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 783
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$2;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get4(Lcom/android/providers/settings/SettingsProvider;)Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->onUidRemovedLocked(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 785
    return-void

    .line 782
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
