.class Lcom/android/services/telephony/ImsConferenceController$2;
.super Landroid/telecom/Connection$Listener;
.source "ImsConferenceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/ImsConferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/ImsConferenceController;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/ImsConferenceController;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    .line 67
    invoke-direct {p0}, Landroid/telecom/Connection$Listener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onConferenceStarted()V
    .locals 2

    .prologue
    .line 87
    const-string/jumbo v0, "onConferenceStarted"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 88
    iget-object v0, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConferenceController;->-wrap0(Lcom/android/services/telephony/ImsConferenceController;)V

    .line 89
    return-void
.end method

.method public onConferenceSupportedChanged(Landroid/telecom/Connection;Z)V
    .locals 2

    .prologue
    .line 93
    const-string/jumbo v0, "onConferenceSupportedChanged"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 94
    iget-object v0, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConferenceController;->-wrap0(Lcom/android/services/telephony/ImsConferenceController;)V

    .line 95
    return-void
.end method

.method public onDestroyed(Landroid/telecom/Connection;)V
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/ImsConferenceController;->remove(Landroid/telecom/Connection;)V

    .line 83
    return-void
.end method

.method public onDisconnected(Landroid/telecom/Connection;Landroid/telecom/DisconnectCause;)V
    .locals 4

    .prologue
    .line 76
    const-string/jumbo v0, "onDisconnected: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/telecom/Connection;->getAddress()Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 77
    iget-object v0, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConferenceController;->-wrap0(Lcom/android/services/telephony/ImsConferenceController;)V

    .line 78
    return-void
.end method

.method public onStateChanged(Landroid/telecom/Connection;I)V
    .locals 4

    .prologue
    .line 70
    const-string/jumbo v0, "onStateChanged: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/telecom/Connection;->getAddress()Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    iget-object v0, p0, Lcom/android/services/telephony/ImsConferenceController$2;->this$0:Lcom/android/services/telephony/ImsConferenceController;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConferenceController;->-wrap0(Lcom/android/services/telephony/ImsConferenceController;)V

    .line 72
    return-void
.end method
