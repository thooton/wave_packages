.class final Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TtyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TtyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TtyBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TtyManager;


# direct methods
.method private constructor <init>(Lcom/android/services/telephony/TtyManager;)V
    .locals 0

    .prologue
    .line 111
    iput-object p1, p0, Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/services/telephony/TtyManager;Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;-><init>(Lcom/android/services/telephony/TtyManager;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 114
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 115
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v2, "onReceive, action: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    const-string/jumbo v1, "android.telecom.action.CURRENT_TTY_MODE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 118
    const-string/jumbo v0, "android.telecom.intent.extra.CURRENT_TTY_MODE"

    .line 117
    invoke-virtual {p2, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 119
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-static {v1, v0}, Lcom/android/services/telephony/TtyManager;->-wrap1(Lcom/android/services/telephony/TtyManager;I)V

    .line 132
    :cond_0
    :goto_0
    return-void

    .line 120
    :cond_1
    const-string/jumbo v1, "android.telecom.action.TTY_PREFERRED_MODE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    const-string/jumbo v0, "android.telecom.intent.extra.TTY_PREFERRED"

    .line 121
    invoke-virtual {p2, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 123
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$TtyBroadcastReceiver;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-static {v1, v0}, Lcom/android/services/telephony/TtyManager;->-wrap2(Lcom/android/services/telephony/TtyManager;I)V

    .line 126
    if-nez v0, :cond_2

    .line 127
    const-string/jumbo v0, "persist.radio.tty_mode_change"

    const-string/jumbo v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 129
    :cond_2
    const-string/jumbo v0, "persist.radio.tty_mode_change"

    const-string/jumbo v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
