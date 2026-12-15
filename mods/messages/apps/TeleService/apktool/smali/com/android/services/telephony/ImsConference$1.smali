.class Lcom/android/services/telephony/ImsConference$1;
.super Landroid/telecom/Connection$Listener;
.source "ImsConference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/ImsConference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/ImsConference;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/ImsConference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/ImsConference$1;->this$0:Lcom/android/services/telephony/ImsConference;

    .line 81
    invoke-direct {p0}, Landroid/telecom/Connection$Listener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onDestroyed(Landroid/telecom/Connection;)V
    .locals 1

    .prologue
    .line 90
    check-cast p1, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 91
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference$1;->this$0:Lcom/android/services/telephony/ImsConference;

    invoke-static {v0, p1}, Lcom/android/services/telephony/ImsConference;->-wrap6(Lcom/android/services/telephony/ImsConference;Lcom/android/services/telephony/ConferenceParticipantConnection;)V

    .line 92
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference$1;->this$0:Lcom/android/services/telephony/ImsConference;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConference;->-wrap7(Lcom/android/services/telephony/ImsConference;)V

    .line 93
    return-void
.end method
