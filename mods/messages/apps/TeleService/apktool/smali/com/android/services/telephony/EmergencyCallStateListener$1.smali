.class Lcom/android/services/telephony/EmergencyCallStateListener$1;
.super Landroid/os/Handler;
.source "EmergencyCallStateListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/EmergencyCallStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/EmergencyCallStateListener;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/EmergencyCallStateListener;Landroid/os/Looper;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/EmergencyCallStateListener$1;->this$0:Lcom/android/services/telephony/EmergencyCallStateListener;

    .line 57
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .prologue
    .line 60
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 79
    const-string/jumbo v0, "handleMessage: unexpected message: %d."

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->wtf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 82
    :goto_0
    return-void

    .line 62
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 64
    :try_start_0
    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/Phone;

    .line 66
    iget-object v2, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v2, Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    .line 67
    iget-object v3, p0, Lcom/android/services/telephony/EmergencyCallStateListener$1;->this$0:Lcom/android/services/telephony/EmergencyCallStateListener;

    invoke-static {v3, v1, v2}, Lcom/android/services/telephony/EmergencyCallStateListener;->-wrap2(Lcom/android/services/telephony/EmergencyCallStateListener;Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    goto :goto_0

    .line 68
    :catchall_0
    move-exception v1

    .line 69
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 68
    throw v1

    .line 73
    :pswitch_1
    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener$1;->this$0:Lcom/android/services/telephony/EmergencyCallStateListener;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/telephony/ServiceState;

    invoke-static {v1, v0}, Lcom/android/services/telephony/EmergencyCallStateListener;->-wrap1(Lcom/android/services/telephony/EmergencyCallStateListener;Landroid/telephony/ServiceState;)V

    goto :goto_0

    .line 76
    :pswitch_2
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener$1;->this$0:Lcom/android/services/telephony/EmergencyCallStateListener;

    invoke-static {v0}, Lcom/android/services/telephony/EmergencyCallStateListener;->-wrap0(Lcom/android/services/telephony/EmergencyCallStateListener;)V

    goto :goto_0

    .line 60
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
