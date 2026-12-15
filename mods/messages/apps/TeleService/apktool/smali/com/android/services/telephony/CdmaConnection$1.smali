.class Lcom/android/services/telephony/CdmaConnection$1;
.super Landroid/os/Handler;
.source "CdmaConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/CdmaConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/CdmaConnection;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/CdmaConnection;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/CdmaConnection$1;->this$0:Lcom/android/services/telephony/CdmaConnection;

    .line 47
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 52
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 65
    :goto_0
    return-void

    .line 54
    :pswitch_0
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConnection$1;->this$0:Lcom/android/services/telephony/CdmaConnection;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/services/telephony/CdmaConnection;->-wrap2(Lcom/android/services/telephony/CdmaConnection;I)V

    goto :goto_0

    .line 57
    :pswitch_1
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConnection$1;->this$0:Lcom/android/services/telephony/CdmaConnection;

    invoke-static {v0}, Lcom/android/services/telephony/CdmaConnection;->-wrap0(Lcom/android/services/telephony/CdmaConnection;)V

    goto :goto_0

    .line 60
    :pswitch_2
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConnection$1;->this$0:Lcom/android/services/telephony/CdmaConnection;

    invoke-static {v0}, Lcom/android/services/telephony/CdmaConnection;->-wrap1(Lcom/android/services/telephony/CdmaConnection;)V

    goto :goto_0

    .line 52
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
