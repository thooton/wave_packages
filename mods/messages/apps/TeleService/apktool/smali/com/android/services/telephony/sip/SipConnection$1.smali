.class Lcom/android/services/telephony/sip/SipConnection$1;
.super Landroid/os/Handler;
.source "SipConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/sip/SipConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/sip/SipConnection;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/sip/SipConnection;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/sip/SipConnection$1;->this$0:Lcom/android/services/telephony/sip/SipConnection;

    .line 44
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 47
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 52
    :goto_0
    return-void

    .line 49
    :pswitch_0
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipConnection$1;->this$0:Lcom/android/services/telephony/sip/SipConnection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/services/telephony/sip/SipConnection;->-wrap0(Lcom/android/services/telephony/sip/SipConnection;Z)V

    goto :goto_0

    .line 47
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
