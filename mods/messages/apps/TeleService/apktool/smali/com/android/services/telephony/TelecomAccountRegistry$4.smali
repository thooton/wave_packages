.class Lcom/android/services/telephony/TelecomAccountRegistry$4;
.super Landroid/database/ContentObserver;
.source "TelecomAccountRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/services/telephony/TelecomAccountRegistry;->setupOnBoot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TelecomAccountRegistry;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/TelecomAccountRegistry;Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$4;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    .line 741
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 1
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 3

    .prologue
    .line 745
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$4;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get1(Lcom/android/services/telephony/TelecomAccountRegistry;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 746
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$4;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get0(Lcom/android/services/telephony/TelecomAccountRegistry;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;

    .line 747
    invoke-virtual {v0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->updateRttCapability()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 745
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_0
    monitor-exit v1

    .line 750
    return-void
.end method
