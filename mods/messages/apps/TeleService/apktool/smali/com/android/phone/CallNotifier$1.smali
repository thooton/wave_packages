.class Lcom/android/phone/CallNotifier$1;
.super Ljava/lang/Object;
.source "CallNotifier.java"

# interfaces
.implements Lcom/qualcomm/qcrilhook/QcRilHookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CallNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/CallNotifier;


# direct methods
.method constructor <init>(Lcom/android/phone/CallNotifier;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onQcRilHookDisconnected()V
    .locals 2

    .prologue
    .line 176
    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    const-string/jumbo v1, "onQcRilHookDisconnected unregistering"

    invoke-static {v0, v1}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get6(Lcom/android/phone/CallNotifier;)Lcom/qualcomm/qcrilhook/QcRilHook;

    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/qualcomm/qcrilhook/QcRilHook;->unregister(Landroid/os/Handler;)V

    .line 178
    return-void
.end method

.method public onQcRilHookReady()V
    .locals 3

    .prologue
    .line 172
    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    const-string/jumbo v1, "onQcRilHookReady registering for EVENT_UNSOL_IP_INCOMING_DTMF"

    invoke-static {v0, v1}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get6(Lcom/android/phone/CallNotifier;)Lcom/qualcomm/qcrilhook/QcRilHook;

    iget-object v0, p0, Lcom/android/phone/CallNotifier$1;->this$0:Lcom/android/phone/CallNotifier;

    const/16 v1, 0x65

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/qualcomm/qcrilhook/QcRilHook;->register(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 174
    return-void
.end method
