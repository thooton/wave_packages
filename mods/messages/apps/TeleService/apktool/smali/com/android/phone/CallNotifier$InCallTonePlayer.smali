.class Lcom/android/phone/CallNotifier$InCallTonePlayer;
.super Ljava/lang/Thread;
.source "CallNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CallNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InCallTonePlayer"
.end annotation


# instance fields
.field private mState:I

.field private mToneId:I

.field final synthetic this$0:Lcom/android/phone/CallNotifier;


# direct methods
.method constructor <init>(Lcom/android/phone/CallNotifier;I)V
    .locals 1

    .prologue
    .line 401
    iput-object p1, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    .line 402
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 403
    iput p2, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mToneId:I

    .line 404
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mState:I

    .line 405
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    const/16 v0, 0xfa0

    const/16 v1, 0x32

    const/16 v2, 0x50

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 409
    iget-object v5, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "InCallTonePlayer.run(toneId = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mToneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string/jumbo v7, ")..."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    .line 414
    iget-object v5, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v5}, Lcom/android/phone/CallNotifier;->-get4(Lcom/android/phone/CallNotifier;)Lcom/android/internal/telephony/CallManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/CallManager;->getFgPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v7

    .line 416
    iget v5, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mToneId:I

    packed-switch v5, :pswitch_data_0

    .line 482
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Bad toneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mToneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 418
    :pswitch_1
    const/16 v1, 0x16

    .line 421
    const v0, 0x7fffffeb

    move v5, v2

    move v6, v1

    move v2, v0

    .line 490
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get2(Lcom/android/phone/CallNotifier;)Landroid/bluetooth/BluetoothHeadset;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 491
    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get2(Lcom/android/phone/CallNotifier;)Landroid/bluetooth/BluetoothHeadset;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothHeadset;->isAudioOn()Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    move v1, v0

    .line 496
    :goto_1
    new-instance v0, Landroid/media/ToneGenerator;

    invoke-direct {v0, v1, v5}, Landroid/media/ToneGenerator;-><init>(II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 521
    :goto_2
    if-eqz v1, :cond_2

    .line 522
    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get1(Lcom/android/phone/CallNotifier;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    .line 523
    const/4 v5, 0x2

    if-ne v7, v5, :cond_12

    .line 524
    const/16 v5, 0x5d

    if-ne v6, v5, :cond_a

    .line 525
    if-eqz v0, :cond_9

    .line 526
    if-eq v0, v3, :cond_9

    .line 527
    invoke-static {}, Lcom/android/phone/CallNotifier;->-get0()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "- InCallTonePlayer: start playing call tone="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    .line 556
    :cond_0
    :goto_3
    monitor-enter p0

    .line 557
    if-eqz v3, :cond_1

    :try_start_1
    iget v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mState:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    .line 558
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mState:I

    .line 559
    invoke-virtual {v1, v6}, Landroid/media/ToneGenerator;->startTone(I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 561
    add-int/lit8 v0, v2, 0x14

    int-to-long v2, v0

    :try_start_2
    invoke-virtual {p0, v2, v3}, Lcom/android/phone/CallNotifier$InCallTonePlayer;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 566
    :goto_4
    if-eqz v4, :cond_1

    .line 567
    :try_start_3
    invoke-virtual {v1}, Landroid/media/ToneGenerator;->stopTone()V

    .line 571
    :cond_1
    invoke-virtual {v1}, Landroid/media/ToneGenerator;->release()V

    .line 572
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->mState:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    .line 589
    :cond_2
    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-get4(Lcom/android/phone/CallNotifier;)Lcom/android/internal/telephony/CallManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/CallManager;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-ne v0, v1, :cond_3

    .line 590
    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    invoke-static {v0}, Lcom/android/phone/CallNotifier;->-wrap2(Lcom/android/phone/CallNotifier;)V

    .line 592
    :cond_3
    return-void

    .line 424
    :pswitch_2
    const/4 v5, 0x2

    if-ne v7, v5, :cond_4

    .line 425
    const/16 v2, 0x60

    .line 427
    const/16 v0, 0x3e8

    :goto_5
    move v5, v1

    move v6, v2

    move v2, v0

    .line 438
    goto/16 :goto_0

    .line 428
    :cond_4
    if-eq v7, v3, :cond_5

    .line 429
    const/4 v1, 0x3

    if-ne v7, v1, :cond_6

    .line 432
    :cond_5
    const/16 v1, 0x11

    move v9, v2

    move v2, v1

    move v1, v9

    .line 431
    goto :goto_5

    .line 430
    :cond_6
    const/4 v1, 0x5

    if-eq v7, v1, :cond_5

    .line 431
    const/4 v1, 0x4

    if-eq v7, v1, :cond_5

    .line 436
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unexpected phone type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 440
    :pswitch_3
    const/16 v1, 0x12

    move v5, v2

    move v6, v1

    move v2, v0

    .line 443
    goto/16 :goto_0

    .line 446
    :pswitch_4
    const/16 v1, 0x1b

    .line 448
    const/16 v0, 0xc8

    move v5, v2

    move v6, v1

    move v2, v0

    .line 449
    goto/16 :goto_0

    .line 451
    :pswitch_5
    const/16 v1, 0x56

    .line 453
    const/16 v0, 0x1388

    move v5, v2

    move v6, v1

    move v2, v0

    .line 454
    goto/16 :goto_0

    .line 456
    :pswitch_6
    const/16 v1, 0x26

    move v5, v2

    move v6, v1

    move v2, v0

    .line 459
    goto/16 :goto_0

    .line 461
    :pswitch_7
    const/16 v2, 0x25

    .line 463
    const/16 v0, 0x1f4

    move v5, v1

    move v6, v2

    move v2, v0

    .line 464
    goto/16 :goto_0

    .line 467
    :pswitch_8
    const/16 v2, 0x5f

    .line 469
    const/16 v0, 0x177

    move v5, v1

    move v6, v2

    move v2, v0

    .line 470
    goto/16 :goto_0

    .line 472
    :pswitch_9
    const/16 v2, 0x57

    .line 474
    const/16 v0, 0x1388

    move v5, v1

    move v6, v2

    move v2, v0

    .line 475
    goto/16 :goto_0

    .line 477
    :pswitch_a
    const/16 v1, 0x15

    move v5, v2

    move v6, v1

    move v2, v0

    .line 480
    goto/16 :goto_0

    :cond_7
    move v1, v4

    .line 492
    goto/16 :goto_1

    :cond_8
    move v1, v4

    .line 494
    goto/16 :goto_1

    .line 498
    :catch_0
    move-exception v0

    .line 499
    const-string/jumbo v1, "CallNotifier"

    .line 500
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "InCallTonePlayer: Exception caught while creating ToneGenerator: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 499
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    const/4 v0, 0x0

    move-object v1, v0

    goto/16 :goto_2

    :cond_9
    move v9, v4

    move v4, v3

    move v3, v9

    .line 526
    goto/16 :goto_3

    .line 531
    :cond_a
    const/16 v5, 0x60

    if-eq v6, v5, :cond_b

    .line 532
    const/16 v5, 0x26

    if-ne v6, v5, :cond_d

    .line 536
    :cond_b
    if-eqz v0, :cond_13

    .line 537
    invoke-static {}, Lcom/android/phone/CallNotifier;->-get0()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "InCallTonePlayer:playing call fail tone:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    :cond_c
    move v0, v3

    :goto_6
    move v3, v0

    .line 535
    goto/16 :goto_3

    .line 533
    :cond_d
    const/16 v5, 0x27

    if-eq v6, v5, :cond_b

    .line 534
    const/16 v5, 0x25

    if-eq v6, v5, :cond_b

    .line 535
    const/16 v5, 0x5f

    if-eq v6, v5, :cond_b

    .line 541
    const/16 v5, 0x57

    if-eq v6, v5, :cond_e

    .line 542
    const/16 v5, 0x56

    if-ne v6, v5, :cond_11

    .line 543
    :cond_e
    if-eqz v0, :cond_10

    .line 544
    if-eq v0, v3, :cond_10

    .line 545
    invoke-static {}, Lcom/android/phone/CallNotifier;->-get0()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/phone/CallNotifier$InCallTonePlayer;->this$0:Lcom/android/phone/CallNotifier;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "InCallTonePlayer:playing tone for toneType="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/phone/CallNotifier;->-wrap1(Lcom/android/phone/CallNotifier;Ljava/lang/String;)V

    :cond_f
    move v9, v3

    move v3, v4

    move v4, v9

    :cond_10
    move v9, v4

    move v4, v3

    move v3, v9

    .line 542
    goto/16 :goto_3

    :cond_11
    move v4, v3

    .line 550
    goto/16 :goto_3

    :cond_12
    move v4, v3

    .line 553
    goto/16 :goto_3

    .line 562
    :catch_1
    move-exception v0

    .line 563
    :try_start_4
    const-string/jumbo v2, "CallNotifier"

    .line 564
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "InCallTonePlayer stopped: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 563
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_4

    .line 556
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_13
    move v0, v4

    move v4, v3

    goto :goto_6

    .line 416
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_a
    .end packed-switch
.end method
