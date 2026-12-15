.class Lcom/android/services/telephony/TtyManager$1;
.super Landroid/os/Handler;
.source "TtyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TtyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TtyManager;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/TtyManager;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    .line 41
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .prologue
    const/4 v4, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 44
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 71
    :goto_0
    return-void

    .line 46
    :pswitch_0
    iget-object v0, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v1, "got setTtyMode response"

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 47
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 48
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    .line 49
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v2, "setTTYMode exception: %s"

    new-array v3, v6, [Ljava/lang/Object;

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    aput-object v0, v3, v5

    invoke-static {v1, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-static {v0}, Lcom/android/services/telephony/TtyManager;->-get0(Lcom/android/services/telephony/TtyManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {p0, v4}, Lcom/android/services/telephony/TtyManager$1;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->queryTTYMode(Landroid/os/Message;)V

    goto :goto_0

    .line 55
    :pswitch_1
    iget-object v0, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v1, "got queryTTYMode response"

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 56
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 57
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_1

    .line 58
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v2, "queryTTYMode exception: %s"

    new-array v3, v6, [Ljava/lang/Object;

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    aput-object v0, v3, v5

    invoke-static {v1, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 60
    :cond_1
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    aget v0, v0, v5

    invoke-static {v0}, Lcom/android/services/telephony/TtyManager;->-wrap0(I)I

    move-result v0

    .line 61
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-static {v1}, Lcom/android/services/telephony/TtyManager;->-get1(Lcom/android/services/telephony/TtyManager;)I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 62
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v2, "setting TTY mode failed, attempted %d, got: %d"

    new-array v3, v4, [Ljava/lang/Object;

    .line 63
    iget-object v4, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    invoke-static {v4}, Lcom/android/services/telephony/TtyManager;->-get1(Lcom/android/services/telephony/TtyManager;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v6

    .line 62
    invoke-static {v1, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 65
    :cond_2
    iget-object v1, p0, Lcom/android/services/telephony/TtyManager$1;->this$0:Lcom/android/services/telephony/TtyManager;

    const-string/jumbo v2, "setting TTY mode to %d succeeded"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v5

    invoke-static {v1, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 44
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
