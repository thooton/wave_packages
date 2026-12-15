.class Lcom/android/services/telephony/ImsConference$2;
.super Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;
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
    iput-object p1, p0, Lcom/android/services/telephony/ImsConference$2;->this$0:Lcom/android/services/telephony/ImsConference;

    .line 102
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onOriginalConnectionConfigured(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 1

    .prologue
    .line 106
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference$2;->this$0:Lcom/android/services/telephony/ImsConference;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConference;->-get0(Lcom/android/services/telephony/ImsConference;)Lcom/android/services/telephony/TelephonyConnection;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference$2;->this$0:Lcom/android/services/telephony/ImsConference;

    invoke-static {v0}, Lcom/android/services/telephony/ImsConference;->-wrap3(Lcom/android/services/telephony/ImsConference;)V

    .line 109
    :cond_0
    return-void
.end method
