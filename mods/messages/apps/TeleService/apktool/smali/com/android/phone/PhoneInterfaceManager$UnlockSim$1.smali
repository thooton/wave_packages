.class Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;
.super Landroid/os/Handler;
.source "PhoneInterfaceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;


# direct methods
.method constructor <init>(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    .line 1504
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .prologue
    .line 1507
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1508
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 1529
    :goto_0
    return-void

    .line 1510
    :pswitch_0
    const-string/jumbo v1, "PhoneInterfaceManager"

    const-string/jumbo v2, "SUPPLY_PIN_COMPLETE"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1511
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    monitor-enter v1

    .line 1512
    :try_start_0
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-static {v2, v3}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->-set2(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;I)I

    .line 1513
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_1

    .line 1514
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_0

    .line 1515
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 1516
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->PASSWORD_INCORRECT:Lcom/android/internal/telephony/CommandException$Error;

    .line 1515
    if-ne v0, v2, :cond_0

    .line 1517
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->-set1(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;I)I

    .line 1524
    :goto_1
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->-set0(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;Z)Z

    .line 1525
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    goto :goto_0

    .line 1519
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->-set1(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;I)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 1511
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 1522
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$UnlockSim$1;->this$1:Lcom/android/phone/PhoneInterfaceManager$UnlockSim;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/android/phone/PhoneInterfaceManager$UnlockSim;->-set1(Lcom/android/phone/PhoneInterfaceManager$UnlockSim;I)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1508
    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_0
    .end packed-switch
.end method
