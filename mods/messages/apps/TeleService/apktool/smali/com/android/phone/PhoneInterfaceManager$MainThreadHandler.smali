.class final Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;
.super Landroid/os/Handler;
.source "PhoneInterfaceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/PhoneInterfaceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MainThreadHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/PhoneInterfaceManager;


# direct methods
.method private constructor <init>(Lcom/android/phone/PhoneInterfaceManager;)V
    .locals 0

    .prologue
    .line 337
    iput-object p1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;-><init>(Lcom/android/phone/PhoneInterfaceManager;)V

    return-void
.end method

.method private handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 1064
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1065
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 1066
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_0

    .line 1067
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1076
    :goto_0
    monitor-enter v1

    .line 1077
    :try_start_0
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 1079
    return-void

    .line 1069
    :cond_0
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1070
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_1

    .line 1071
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, ": CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_0

    .line 1073
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, ": Unknown exception"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_0

    .line 1076
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 10

    .prologue
    const/4 v3, -0x1

    const/4 v5, 0x1

    const/16 v9, 0x6f

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 346
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 1058
    :pswitch_0
    const-string/jumbo v0, "PhoneInterfaceManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "MainThreadHandler: unexpected message code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1061
    :cond_0
    :goto_0
    return-void

    .line 348
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 349
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v7

    .line 350
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Landroid/util/Pair;

    .line 351
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 352
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/os/ResultReceiver;

    .line 354
    iget-object v8, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    iget-object v9, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->subId:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v8, v9}, Lcom/android/phone/PhoneInterfaceManager;->-wrap0(Lcom/android/phone/PhoneInterfaceManager;I)Z

    move-result v8

    if-nez v8, :cond_1

    .line 356
    const-string/jumbo v4, "PhoneInterfaceManager"

    const-string/jumbo v7, "handleUssdRequest: carrier does not support USSD apis."

    invoke-static {v4, v7}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    new-instance v4, Landroid/telephony/UssdResponse;

    invoke-direct {v4, v2, v6}, Landroid/telephony/UssdResponse;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 358
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 359
    const-string/jumbo v6, "USSD_RESPONSE"

    invoke-virtual {v2, v6, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 360
    invoke-virtual {v1, v3, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 362
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 363
    monitor-enter v0

    .line 364
    :try_start_0
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 366
    return-void

    .line 363
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 370
    :cond_1
    if-eqz v7, :cond_2

    .line 371
    :try_start_1
    invoke-virtual {v7, v2, v1}, Lcom/android/internal/telephony/Phone;->handleUssdRequest(Ljava/lang/String;Landroid/os/ResultReceiver;)Z

    move-result v1

    .line 370
    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;
    :try_end_1
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 377
    :goto_2
    monitor-enter v0

    .line 378
    :try_start_2
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_3
    monitor-exit v0

    goto :goto_0

    :cond_2
    move v1, v4

    .line 372
    goto :goto_1

    .line 373
    :catch_0
    move-exception v1

    .line 374
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    goto :goto_2

    .line 377
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1

    .line 384
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 385
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 386
    if-eqz v1, :cond_3

    .line 387
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/Phone;->handlePinMmi(Ljava/lang/String;)Z

    move-result v4

    .line 386
    :cond_3
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 390
    monitor-enter v0

    .line 391
    :try_start_3
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 390
    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1

    .line 397
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 398
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 400
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Landroid/os/WorkSource;

    invoke-virtual {v2, v1, v0}, Lcom/android/internal/telephony/Phone;->getNeighboringCids(Landroid/os/Message;Landroid/os/WorkSource;)V

    goto/16 :goto_0

    .line 404
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 405
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 406
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_4

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_4

    .line 407
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 413
    :goto_4
    monitor-enter v1

    .line 414
    :try_start_4
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :goto_5
    monitor-exit v1

    goto/16 :goto_0

    .line 410
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    goto :goto_4

    .line 413
    :catchall_3
    move-exception v0

    monitor-exit v1

    throw v0

    .line 419
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 420
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->subId:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 421
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap4(Lcom/android/phone/PhoneInterfaceManager;I)V

    .line 422
    const-string/jumbo v1, ""

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 424
    monitor-enter v0

    .line 425
    :try_start_5
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto/16 :goto_3

    .line 424
    :catchall_4
    move-exception v1

    monitor-exit v0

    throw v1

    .line 430
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 431
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->subId:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 433
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap2(Lcom/android/phone/PhoneInterfaceManager;I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 434
    if-eqz v2, :cond_0

    .line 438
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v2

    .line 439
    const/4 v3, 0x2

    if-ne v2, v3, :cond_5

    .line 442
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap2(Lcom/android/phone/PhoneInterfaceManager;I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->hangupRingingAndActive(Lcom/android/internal/telephony/Phone;)Z

    move-result v1

    .line 450
    :goto_6
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 452
    monitor-enter v0

    .line 453
    :try_start_6
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto/16 :goto_3

    .line 452
    :catchall_5
    move-exception v1

    monitor-exit v0

    throw v1

    .line 443
    :cond_5
    if-ne v2, v5, :cond_6

    .line 445
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-get1(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/CallManager;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->hangup(Lcom/android/internal/telephony/CallManager;)Z

    move-result v1

    goto :goto_6

    .line 447
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Unexpected phone type: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 458
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 459
    iget-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;

    .line 460
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v0, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v0

    .line 461
    if-nez v0, :cond_7

    .line 462
    const-string/jumbo v0, "iccTransmitApduLogicalChannel: No UICC"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 463
    new-instance v0, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v0, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 464
    monitor-enter v1

    .line 465
    :try_start_7
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto/16 :goto_5

    .line 464
    :catchall_6
    move-exception v0

    monitor-exit v1

    throw v0

    .line 468
    :cond_7
    const/16 v2, 0x8

    invoke-virtual {p0, v2, v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 471
    iget v1, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->channel:I

    iget v2, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->cla:I

    iget v3, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->command:I

    .line 472
    iget v4, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p1:I

    iget v5, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p2:I

    iget v6, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p3:I

    iget-object v7, v7, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->data:Ljava/lang/String;

    .line 470
    invoke-virtual/range {v0 .. v8}, Lcom/android/internal/telephony/uicc/UiccCard;->iccTransmitApduLogicalChannel(IIIIIILjava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 478
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 479
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 480
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_8

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_8

    .line 481
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 493
    :goto_7
    monitor-enter v1

    .line 494
    :try_start_8
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto/16 :goto_5

    .line 493
    :catchall_7
    move-exception v0

    monitor-exit v1

    throw v0

    .line 483
    :cond_8
    new-instance v2, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v2, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 484
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_9

    .line 485
    const-string/jumbo v0, "iccTransmitApduLogicalChannel: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_7

    .line 486
    :cond_9
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_a

    .line 487
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "iccTransmitApduLogicalChannel: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 488
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 487
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_7

    .line 490
    :cond_a
    const-string/jumbo v0, "iccTransmitApduLogicalChannel: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_7

    .line 499
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 500
    iget-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;

    .line 501
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v0, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v0

    .line 502
    if-nez v0, :cond_b

    .line 503
    const-string/jumbo v0, "iccTransmitApduBasicChannel: No UICC"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 504
    new-instance v0, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v0, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 505
    monitor-enter v1

    .line 506
    :try_start_9
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    goto/16 :goto_5

    .line 505
    :catchall_8
    move-exception v0

    monitor-exit v1

    throw v0

    .line 509
    :cond_b
    const/16 v2, 0x1e

    invoke-virtual {p0, v2, v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 512
    iget v1, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->cla:I

    iget v2, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->command:I

    iget v3, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p1:I

    iget v4, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p2:I

    .line 513
    iget v5, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p3:I

    iget-object v6, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->data:Ljava/lang/String;

    .line 511
    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/telephony/uicc/UiccCard;->iccTransmitApduBasicChannel(IIIIILjava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 518
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 519
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 520
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_c

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_c

    .line 521
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 533
    :goto_8
    monitor-enter v1

    .line 534
    :try_start_a
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    goto/16 :goto_5

    .line 533
    :catchall_9
    move-exception v0

    monitor-exit v1

    throw v0

    .line 523
    :cond_c
    new-instance v2, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v2, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 524
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_d

    .line 525
    const-string/jumbo v0, "iccTransmitApduBasicChannel: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_8

    .line 526
    :cond_d
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_e

    .line 527
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "iccTransmitApduBasicChannel: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 528
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 527
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_8

    .line 530
    :cond_e
    const-string/jumbo v0, "iccTransmitApduBasicChannel: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_8

    .line 539
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 540
    iget-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;

    .line 541
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v0, v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v0

    .line 542
    if-nez v0, :cond_f

    .line 543
    const-string/jumbo v0, "iccExchangeSimIO: No UICC"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 544
    new-instance v0, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v0, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 545
    monitor-enter v1

    .line 546
    :try_start_b
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto/16 :goto_5

    .line 545
    :catchall_a
    move-exception v0

    monitor-exit v1

    throw v0

    .line 549
    :cond_f
    const/16 v2, 0x20

    invoke-virtual {p0, v2, v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 551
    iget v1, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->cla:I

    .line 552
    iget v2, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->command:I

    iget v3, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p1:I

    iget v4, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p2:I

    iget v5, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->p3:I

    .line 553
    iget-object v6, v8, Lcom/android/phone/PhoneInterfaceManager$IccAPDUArgument;->data:Ljava/lang/String;

    .line 551
    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/telephony/uicc/UiccCard;->iccExchangeSimIO(IIIIILjava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 558
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 559
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 560
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_10

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_10

    .line 561
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 565
    :goto_9
    monitor-enter v1

    .line 566
    :try_start_c
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    goto/16 :goto_5

    .line 565
    :catchall_b
    move-exception v0

    monitor-exit v1

    throw v0

    .line 563
    :cond_10
    new-instance v0, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v0, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    goto :goto_9

    .line 571
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 572
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v1

    .line 573
    if-nez v1, :cond_11

    .line 574
    const-string/jumbo v1, "sendEnvelopeWithStatus: No UICC"

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 575
    new-instance v1, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v1, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 576
    monitor-enter v0

    .line 577
    :try_start_d
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    goto/16 :goto_3

    .line 576
    :catchall_c
    move-exception v1

    monitor-exit v0

    throw v1

    .line 580
    :cond_11
    const/16 v2, 0x1a

    invoke-virtual {p0, v2, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 581
    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/android/internal/telephony/uicc/UiccCard;->sendEnvelopeWithStatus(Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 586
    :pswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 587
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 588
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_12

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_12

    .line 589
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 601
    :goto_a
    monitor-enter v1

    .line 602
    :try_start_e
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_d

    goto/16 :goto_5

    .line 601
    :catchall_d
    move-exception v0

    monitor-exit v1

    throw v0

    .line 591
    :cond_12
    new-instance v2, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v2, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 592
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_13

    .line 593
    const-string/jumbo v0, "sendEnvelopeWithStatus: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_a

    .line 594
    :cond_13
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_14

    .line 595
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendEnvelopeWithStatus: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 596
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 595
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_a

    .line 598
    :cond_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendEnvelopeWithStatus: exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_a

    .line 607
    :pswitch_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 608
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v2

    .line 609
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Landroid/util/Pair;

    .line 610
    if-nez v2, :cond_15

    .line 611
    const-string/jumbo v1, "iccOpenLogicalChannel: No UICC"

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 612
    new-instance v1, Landroid/telephony/IccOpenLogicalChannelResponse;

    .line 613
    const/4 v2, 0x2

    .line 612
    invoke-direct {v1, v3, v2, v6}, Landroid/telephony/IccOpenLogicalChannelResponse;-><init>(II[B)V

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 614
    monitor-enter v0

    .line 615
    :try_start_f
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_e

    goto/16 :goto_3

    .line 614
    :catchall_e
    move-exception v1

    monitor-exit v0

    throw v1

    .line 618
    :cond_15
    const/16 v3, 0xa

    invoke-virtual {p0, v3, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 619
    iget-object v0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 620
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 619
    invoke-virtual {v2, v0, v1, v3}, Lcom/android/internal/telephony/uicc/UiccCard;->iccOpenLogicalChannel(Ljava/lang/String;ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 625
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 626
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 631
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_3c

    .line 632
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 633
    aget v4, v2, v4

    .line 634
    array-length v3, v2

    if-le v3, v5, :cond_16

    .line 635
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    new-array v6, v3, [B

    move v3, v5

    .line 636
    :goto_b
    array-length v7, v2

    if-ge v3, v7, :cond_16

    .line 637
    add-int/lit8 v7, v3, -0x1

    aget v8, v2, v3

    int-to-byte v8, v8

    aput-byte v8, v6, v7

    .line 636
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_16
    move v2, v4

    .line 642
    :goto_c
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_17

    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v3, :cond_17

    .line 643
    const-string/jumbo v0, "PhoneInterfaceManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "iccOpenLogicalChannel: success response "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    new-instance v0, Landroid/telephony/IccOpenLogicalChannelResponse;

    invoke-direct {v0, v2, v5, v6}, Landroid/telephony/IccOpenLogicalChannelResponse;-><init>(II[B)V

    .line 667
    :goto_d
    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 668
    monitor-enter v1

    .line 669
    :try_start_10
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    goto/16 :goto_5

    .line 668
    :catchall_f
    move-exception v0

    monitor-exit v1

    throw v0

    .line 647
    :cond_17
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_18

    .line 648
    const-string/jumbo v3, "iccOpenLogicalChannel: Empty response"

    invoke-static {v3}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 650
    :cond_18
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_19

    .line 651
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "iccOpenLogicalChannel: Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 654
    :cond_19
    const/4 v3, 0x4

    .line 655
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v4, v4, Lcom/android/internal/telephony/CommandException;

    if-eqz v4, :cond_3b

    .line 657
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 658
    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->MISSING_RESOURCE:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v4, :cond_1a

    .line 659
    const/4 v0, 0x2

    .line 664
    :goto_e
    new-instance v3, Landroid/telephony/IccOpenLogicalChannelResponse;

    invoke-direct {v3, v2, v0, v6}, Landroid/telephony/IccOpenLogicalChannelResponse;-><init>(II[B)V

    move-object v0, v3

    goto :goto_d

    .line 660
    :cond_1a
    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->NO_SUCH_ELEMENT:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v4, :cond_3b

    .line 661
    const/4 v0, 0x3

    goto :goto_e

    .line 674
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 675
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v1

    .line 676
    if-nez v1, :cond_1b

    .line 677
    const-string/jumbo v1, "iccCloseLogicalChannel: No UICC"

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 678
    new-instance v1, Lcom/android/internal/telephony/uicc/IccIoResult;

    check-cast v6, [B

    invoke-direct {v1, v9, v4, v6}, Lcom/android/internal/telephony/uicc/IccIoResult;-><init>(II[B)V

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 679
    monitor-enter v0

    .line 680
    :try_start_11
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_10

    goto/16 :goto_3

    .line 679
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1

    .line 683
    :cond_1b
    const/16 v2, 0xc

    invoke-virtual {p0, v2, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 684
    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0, v2}, Lcom/android/internal/telephony/uicc/UiccCard;->iccCloseLogicalChannel(ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 689
    :pswitch_12
    const-string/jumbo v0, "iccCloseLogicalChannel"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 693
    :pswitch_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 694
    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 695
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/Phone;->nvReadItem(ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 699
    :pswitch_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 700
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 701
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_1c

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_1c

    .line 702
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 714
    :goto_f
    monitor-enter v1

    .line 715
    :try_start_12
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_11

    goto/16 :goto_5

    .line 714
    :catchall_11
    move-exception v0

    monitor-exit v1

    throw v0

    .line 704
    :cond_1c
    const-string/jumbo v2, ""

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 705
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_1d

    .line 706
    const-string/jumbo v0, "nvReadItem: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_f

    .line 707
    :cond_1d
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_1e

    .line 708
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "nvReadItem: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 709
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 708
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_f

    .line 711
    :cond_1e
    const-string/jumbo v0, "nvReadItem: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_f

    .line 720
    :pswitch_15
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 721
    const/16 v1, 0x10

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 722
    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    .line 723
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v1, v0, v2}, Lcom/android/internal/telephony/Phone;->nvWriteItem(ILjava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 727
    :pswitch_16
    const-string/jumbo v0, "nvWriteItem"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 731
    :pswitch_17
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 732
    const/16 v1, 0x12

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 733
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, [B

    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/Phone;->nvWriteCdmaPrl([BLandroid/os/Message;)V

    goto/16 :goto_0

    .line 737
    :pswitch_18
    const-string/jumbo v0, "nvWriteCdmaPrl"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 741
    :pswitch_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 742
    const/16 v1, 0x14

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 743
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/Phone;->nvResetConfig(ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 747
    :pswitch_1a
    const-string/jumbo v0, "nvResetConfig"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 751
    :pswitch_1b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 752
    const/16 v1, 0x16

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 753
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 757
    :pswitch_1c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 758
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 759
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_1f

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_1f

    .line 760
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 772
    :goto_10
    monitor-enter v1

    .line 773
    :try_start_13
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_12

    goto/16 :goto_5

    .line 772
    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0

    .line 762
    :cond_1f
    iput-object v6, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 763
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_20

    .line 764
    const-string/jumbo v0, "getPreferredNetworkType: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_10

    .line 765
    :cond_20
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_21

    .line 766
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getPreferredNetworkType: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 767
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 766
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_10

    .line 769
    :cond_21
    const-string/jumbo v0, "getPreferredNetworkType: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_10

    .line 778
    :pswitch_1d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 779
    const/16 v1, 0x18

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 780
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 781
    iget-object v3, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v3, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    goto/16 :goto_0

    .line 785
    :pswitch_1e
    const-string/jumbo v0, "setPreferredNetworkType"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 789
    :pswitch_1f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 790
    const/16 v1, 0x1c

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 791
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, [B

    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/Phone;->invokeOemRilRequestRaw([BLandroid/os/Message;)V

    goto/16 :goto_0

    .line 795
    :pswitch_20
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 796
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 797
    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 798
    monitor-enter v1

    .line 799
    :try_start_14
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_13

    goto/16 :goto_5

    .line 798
    :catchall_13
    move-exception v0

    monitor-exit v1

    throw v0

    .line 804
    :pswitch_21
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 805
    const/16 v1, 0x22

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 806
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Landroid/util/Pair;

    .line 807
    iget-object v3, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v3, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    iget-object v0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v0, v1, v2}, Lcom/android/internal/telephony/Phone;->setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 812
    :pswitch_22
    const-string/jumbo v0, "setVoicemailNumber"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 816
    :pswitch_23
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 817
    const/16 v1, 0x24

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 819
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->setNetworkSelectionModeAutomatic(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 823
    :pswitch_24
    const-string/jumbo v0, "setNetworkSelectionModeAutomatic"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 827
    :pswitch_25
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 828
    const/16 v1, 0x28

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 829
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->getAvailableNetworks(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 833
    :pswitch_26
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 834
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 836
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_22

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_22

    .line 837
    new-instance v2, Lcom/android/internal/telephony/CellNetworkScanResult;

    .line 839
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 837
    invoke-direct {v2, v5, v0}, Lcom/android/internal/telephony/CellNetworkScanResult;-><init>(ILjava/util/List;)V

    move-object v0, v2

    .line 859
    :goto_11
    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 860
    monitor-enter v1

    .line 861
    :try_start_15
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_14

    goto/16 :goto_5

    .line 860
    :catchall_14
    move-exception v0

    monitor-exit v1

    throw v0

    .line 841
    :cond_22
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_23

    .line 842
    const-string/jumbo v2, "getCellNetworkScanResults: Empty response"

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 844
    :cond_23
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_24

    .line 845
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getCellNetworkScanResults: Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 847
    :cond_24
    const/4 v2, 0x4

    .line 848
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v3, v3, Lcom/android/internal/telephony/CommandException;

    if-eqz v3, :cond_3a

    .line 850
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 851
    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->RADIO_NOT_AVAILABLE:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v3, :cond_25

    .line 852
    const/4 v0, 0x2

    .line 857
    :goto_12
    new-instance v2, Lcom/android/internal/telephony/CellNetworkScanResult;

    invoke-direct {v2, v0, v6}, Lcom/android/internal/telephony/CellNetworkScanResult;-><init>(ILjava/util/List;)V

    move-object v0, v2

    goto :goto_11

    .line 853
    :cond_25
    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v3, :cond_3a

    .line 854
    const/4 v0, 0x3

    goto :goto_12

    .line 866
    :pswitch_27
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 868
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$ManualNetworkSelectionArgument;

    .line 869
    const/16 v2, 0x2a

    invoke-virtual {p0, v2, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 871
    iget-object v3, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v3, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap1(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v3, v1, Lcom/android/phone/PhoneInterfaceManager$ManualNetworkSelectionArgument;->operatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    .line 872
    iget-boolean v1, v1, Lcom/android/phone/PhoneInterfaceManager$ManualNetworkSelectionArgument;->persistSelection:Z

    .line 871
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/internal/telephony/Phone;->selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V

    goto/16 :goto_0

    .line 876
    :pswitch_28
    const-string/jumbo v0, "setNetworkSelectionModeManual"

    invoke-direct {p0, p1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->handleNullReturnEvent(Landroid/os/Message;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 880
    :pswitch_29
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 881
    const/16 v1, 0x26

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 882
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/Phone;->getModemActivityInfo(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 886
    :pswitch_2a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 887
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 888
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_27

    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v1, :cond_27

    .line 889
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v9, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 901
    :goto_13
    iget-object v0, v9, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    if-nez v0, :cond_26

    .line 902
    new-instance v1, Landroid/telephony/ModemActivityInfo;

    const-wide/16 v2, 0x0

    move v5, v4

    move v7, v4

    move v8, v4

    invoke-direct/range {v1 .. v8}, Landroid/telephony/ModemActivityInfo;-><init>(JII[III)V

    iput-object v1, v9, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 904
    :cond_26
    monitor-enter v9

    .line 905
    :try_start_16
    invoke-virtual {v9}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_15

    monitor-exit v9

    goto/16 :goto_0

    .line 891
    :cond_27
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v1, :cond_28

    .line 892
    const-string/jumbo v0, "queryModemActivityInfo: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_13

    .line 893
    :cond_28
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_29

    .line 894
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryModemActivityInfo: CommandException: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 895
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 894
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_13

    .line 897
    :cond_29
    const-string/jumbo v0, "queryModemActivityInfo: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_13

    .line 904
    :catchall_15
    move-exception v0

    monitor-exit v9

    throw v0

    .line 910
    :pswitch_2b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 911
    const/16 v1, 0x2c

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 912
    iget-object v2, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v2}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 913
    iget-object v0, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 912
    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/Phone;->setAllowedCarriers(Ljava/util/List;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 918
    :pswitch_2c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 919
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 920
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_2b

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_2b

    .line 921
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 933
    :goto_14
    iget-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    if-nez v0, :cond_2a

    .line 934
    new-array v0, v5, [I

    aput v3, v0, v4

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 936
    :cond_2a
    monitor-enter v1

    .line 937
    :try_start_17
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_16

    goto/16 :goto_5

    .line 936
    :catchall_16
    move-exception v0

    monitor-exit v1

    throw v0

    .line 923
    :cond_2b
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_2c

    .line 924
    const-string/jumbo v0, "setAllowedCarriers: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_14

    .line 925
    :cond_2c
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_2d

    .line 926
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "setAllowedCarriers: CommandException: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 927
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 926
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_14

    .line 929
    :cond_2d
    const-string/jumbo v0, "setAllowedCarriers: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_14

    .line 942
    :pswitch_2d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 943
    const/16 v1, 0x2e

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 944
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-get2(Lcom/android/phone/PhoneInterfaceManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/Phone;->getAllowedCarriers(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 948
    :pswitch_2e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 949
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 950
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_2f

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_2f

    .line 951
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 963
    :goto_15
    iget-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    if-nez v0, :cond_2e

    .line 964
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 966
    :cond_2e
    monitor-enter v1

    .line 967
    :try_start_18
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_17

    goto/16 :goto_5

    .line 966
    :catchall_17
    move-exception v0

    monitor-exit v1

    throw v0

    .line 953
    :cond_2f
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_30

    .line 954
    const-string/jumbo v0, "getAllowedCarriers: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_15

    .line 955
    :cond_30
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_31

    .line 956
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getAllowedCarriers: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 957
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 956
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_15

    .line 959
    :cond_31
    const-string/jumbo v0, "getAllowedCarriers: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_15

    .line 972
    :pswitch_2f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 973
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 974
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_32

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_32

    .line 975
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 985
    :goto_16
    monitor-enter v1

    .line 986
    :try_start_19
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_18

    goto/16 :goto_5

    .line 985
    :catchall_18
    move-exception v0

    monitor-exit v1

    throw v0

    .line 977
    :cond_32
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 978
    const-string/jumbo v3, "Failed to retrieve Forbidden Plmns"

    .line 977
    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 979
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v0, :cond_33

    .line 980
    const-string/jumbo v0, "getForbiddenPlmns: Empty response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_16

    .line 982
    :cond_33
    const-string/jumbo v0, "getForbiddenPlmns: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_16

    .line 991
    :pswitch_30
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 992
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v2

    .line 993
    if-nez v2, :cond_34

    .line 994
    const-string/jumbo v1, "getForbiddenPlmns() UiccCard is null"

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 995
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 996
    const-string/jumbo v2, "getForbiddenPlmns() UiccCard is null"

    .line 995
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 997
    monitor-enter v0

    .line 998
    :try_start_1a
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_19

    goto/16 :goto_3

    .line 997
    :catchall_19
    move-exception v1

    monitor-exit v0

    throw v1

    .line 1002
    :cond_34
    iget-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->argument:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 1003
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/uicc/UiccCard;->getApplicationByType(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v2

    .line 1004
    if-nez v2, :cond_35

    .line 1005
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getForbiddenPlmns() no app with specified type -- "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 1007
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v2, "Failed to get UICC App"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1008
    monitor-enter v0

    .line 1009
    :try_start_1b
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_1a

    goto/16 :goto_3

    .line 1008
    :catchall_1a
    move-exception v1

    monitor-exit v0

    throw v1

    .line 1016
    :cond_35
    const/16 v1, 0x31

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1017
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/uicc/SIMRecords;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/SIMRecords;->getForbiddenPlmns(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 1022
    :pswitch_31
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 1023
    iget-object v1, p0, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v1, v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap3(Lcom/android/phone/PhoneInterfaceManager;Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v1

    .line 1024
    if-nez v1, :cond_36

    .line 1025
    const-string/jumbo v1, "getAtr: No UICC"

    invoke-static {v1}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    .line 1026
    const-string/jumbo v1, ""

    iput-object v1, v0, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1027
    monitor-enter v0

    .line 1028
    :try_start_1c
    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_1b

    goto/16 :goto_3

    .line 1027
    :catchall_1b
    move-exception v1

    monitor-exit v0

    throw v1

    .line 1031
    :cond_36
    const/16 v2, 0x33

    invoke-virtual {p0, v2, v0}, Lcom/android/phone/PhoneInterfaceManager$MainThreadHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1032
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/UiccCard;->getAtr(Landroid/os/Message;)V

    goto/16 :goto_0

    .line 1037
    :pswitch_32
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1038
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;

    .line 1039
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_37

    .line 1040
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1052
    :goto_17
    monitor-enter v1

    .line 1053
    :try_start_1d
    invoke-virtual {v1}, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->notifyAll()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_1c

    goto/16 :goto_5

    .line 1052
    :catchall_1c
    move-exception v0

    monitor-exit v1

    throw v0

    .line 1042
    :cond_37
    const-string/jumbo v2, ""

    iput-object v2, v1, Lcom/android/phone/PhoneInterfaceManager$MainThreadRequest;->result:Ljava/lang/Object;

    .line 1043
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_38

    .line 1044
    const-string/jumbo v0, "ccExchangeSimIO: Empty Response"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_17

    .line 1045
    :cond_38
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/internal/telephony/CommandException;

    if-eqz v2, :cond_39

    .line 1046
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "iccTransmitApduBasicChannel: CommandException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1047
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1046
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_17

    .line 1049
    :cond_39
    const-string/jumbo v0, "iccTransmitApduBasicChannel: Unknown exception"

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-wrap5(Ljava/lang/String;)V

    goto :goto_17

    :cond_3a
    move v0, v2

    goto/16 :goto_12

    :cond_3b
    move v0, v3

    goto/16 :goto_e

    :cond_3c
    move v2, v3

    goto/16 :goto_c

    .line 346
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_0
        :pswitch_7
        :pswitch_8
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_14
        :pswitch_15
        :pswitch_16
        :pswitch_17
        :pswitch_18
        :pswitch_19
        :pswitch_1a
        :pswitch_1b
        :pswitch_1c
        :pswitch_1d
        :pswitch_1e
        :pswitch_d
        :pswitch_e
        :pswitch_1f
        :pswitch_20
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_21
        :pswitch_22
        :pswitch_23
        :pswitch_24
        :pswitch_29
        :pswitch_2a
        :pswitch_25
        :pswitch_26
        :pswitch_27
        :pswitch_28
        :pswitch_2b
        :pswitch_2c
        :pswitch_2d
        :pswitch_2e
        :pswitch_1
        :pswitch_30
        :pswitch_2f
        :pswitch_31
        :pswitch_32
    .end packed-switch
.end method
