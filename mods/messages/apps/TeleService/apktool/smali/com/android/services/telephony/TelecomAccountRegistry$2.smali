.class Lcom/android/services/telephony/TelecomAccountRegistry$2;
.super Landroid/content/BroadcastReceiver;
.source "TelecomAccountRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TelecomAccountRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TelecomAccountRegistry;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/TelecomAccountRegistry;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$2;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    .line 537
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 540
    const-string/jumbo v0, "User changed, re-registering phone accounts."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 542
    const-string/jumbo v0, "android.intent.extra.user_handle"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 543
    new-instance v1, Landroid/os/UserHandle;

    invoke-direct {v1, v0}, Landroid/os/UserHandle;-><init>(I)V

    .line 544
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$2;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    iget-object v2, p0, Lcom/android/services/telephony/TelecomAccountRegistry$2;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v2}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserManager;->getPrimaryUser()Landroid/content/pm/UserInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-set0(Lcom/android/services/telephony/TelecomAccountRegistry;Z)Z

    .line 548
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$2;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap1(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 549
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$2;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap0(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 550
    return-void
.end method
