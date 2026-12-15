.class public Lcom/android/services/telephony/DisconnectCauseUtil;
.super Ljava/lang/Object;
.source "DisconnectCauseUtil.java"


# static fields
.field public static mNotificationCode:I

.field public static mNotificationType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/16 v0, 0xff

    .line 33
    sput v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationCode:I

    .line 34
    sput v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationType:I

    .line 31
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toTelecomDisconnectCause(I)Landroid/telecom/DisconnectCause;
    .locals 1

    .prologue
    .line 47
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(II)Landroid/telecom/DisconnectCause;

    move-result-object v0

    return-object v0
.end method

.method public static toTelecomDisconnectCause(II)Landroid/telecom/DisconnectCause;
    .locals 1

    .prologue
    .line 65
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    return-object v0
.end method

.method public static toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;
    .locals 1

    .prologue
    .line 85
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    return-object v0
.end method

.method public static toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;
    .locals 6

    .prologue
    .line 98
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v4

    .line 99
    new-instance v0, Landroid/telecom/DisconnectCause;

    .line 100
    invoke-static {p0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCauseCode(I)I

    move-result v1

    .line 101
    invoke-static {v4, p0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCauseLabel(Landroid/content/Context;I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 102
    invoke-static {v4, p0, p2}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCauseDescription(Landroid/content/Context;II)Ljava/lang/CharSequence;

    move-result-object v3

    .line 103
    invoke-static {v4, p0, p1, p2}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectReason(Landroid/content/Context;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 104
    invoke-static {p0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCauseTone(I)I

    move-result v5

    .line 99
    invoke-direct/range {v0 .. v5}, Landroid/telecom/DisconnectCause;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;I)V

    return-object v0
.end method

.method public static toTelecomDisconnectCause(ILjava/lang/String;III)Landroid/telecom/DisconnectCause;
    .locals 1

    .prologue
    .line 70
    sput p3, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationCode:I

    .line 71
    sput p2, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationType:I

    .line 72
    invoke-static {p0, p1, p4}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    return-object v0
.end method

.method private static toTelecomDisconnectCauseCode(I)I
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 113
    packed-switch p0, :pswitch_data_0

    .line 252
    :pswitch_0
    const-string/jumbo v0, "DisconnectCauseUtil.toTelecomDisconnectCauseCode"

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unrecognized Telephony DisconnectCause "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 252
    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/services/telephony/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    return v3

    .line 115
    :pswitch_1
    const/4 v0, 0x2

    return v0

    .line 118
    :pswitch_2
    const/4 v0, 0x3

    return v0

    .line 121
    :pswitch_3
    const/4 v0, 0x4

    return v0

    .line 124
    :pswitch_4
    const/4 v0, 0x5

    return v0

    .line 127
    :pswitch_5
    const/4 v0, 0x6

    return v0

    .line 131
    :pswitch_6
    const/4 v0, 0x7

    return v0

    .line 143
    :pswitch_7
    const/16 v0, 0x8

    return v0

    .line 190
    :pswitch_8
    const/4 v0, 0x1

    return v0

    .line 239
    :pswitch_9
    const/16 v0, 0x9

    return v0

    .line 243
    :pswitch_a
    return v3

    .line 246
    :pswitch_b
    const/16 v0, 0xc

    return v0

    .line 249
    :pswitch_c
    const/16 v0, 0xb

    return v0

    .line 113
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_a
        :pswitch_a
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_6
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_5
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_3
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_b
        :pswitch_c
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_0
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_6
    .end packed-switch
.end method

.method private static toTelecomDisconnectCauseDescription(Landroid/content/Context;II)Ljava/lang/CharSequence;
    .locals 3

    .prologue
    const v2, 0x7f0b048e

    const v1, 0x7f0b048d

    const/4 v0, 0x0

    .line 364
    if-nez p0, :cond_0

    .line 365
    const-string/jumbo v0, ""

    return-object v0

    .line 369
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 754
    :cond_1
    :goto_0
    :pswitch_0
    if-nez v0, :cond_9

    const-string/jumbo v0, ""

    :goto_1
    return-object v0

    .line 374
    :pswitch_1
    sget v1, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 375
    sget v1, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationCode:I

    .line 376
    const/16 v2, 0xa

    .line 375
    if-ne v1, v2, :cond_1

    .line 377
    const v0, 0x7f0b0384

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 387
    :pswitch_2
    sget v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationType:I

    if-nez v0, :cond_2

    .line 388
    sget v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationCode:I

    .line 389
    const/4 v1, 0x6

    .line 388
    if-ne v0, v1, :cond_2

    .line 390
    const v0, 0x7f0b0383

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 392
    :cond_2
    const v0, 0x7f0b023b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 398
    :pswitch_3
    const v0, 0x7f0b04f1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 402
    :pswitch_4
    const v0, 0x7f0b0232

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 406
    :pswitch_5
    const v0, 0x7f0b023c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 410
    :pswitch_6
    const v0, 0x7f0b023d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 414
    :pswitch_7
    const v0, 0x7f0b023e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 418
    :pswitch_8
    const v0, 0x7f0b0233

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 422
    :pswitch_9
    const v0, 0x7f0b0234

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 426
    :pswitch_a
    const v0, 0x7f0b0235

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 430
    :pswitch_b
    const v0, 0x7f0b0236

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 434
    :pswitch_c
    const v0, 0x7f0b0237

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 438
    :pswitch_d
    const v0, 0x7f0b0238

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 442
    :pswitch_e
    const v0, 0x7f0b0239

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 446
    :pswitch_f
    const v0, 0x7f0b023a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 454
    :pswitch_10
    const v0, 0x7f0b0483

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 463
    :pswitch_11
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->shouldPromoteWfc(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 464
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 465
    :cond_3
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->isWfcModeWifiOnly(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 466
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 467
    :cond_4
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 468
    const v0, 0x7f0b047d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 470
    :cond_5
    const v0, 0x7f0b047c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 475
    :pswitch_12
    const v0, 0x7f0b04f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 479
    :pswitch_13
    const v0, 0x7f0b04f7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 484
    :pswitch_14
    const v0, 0x7f0b047e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 490
    :pswitch_15
    const v0, 0x7f0b047f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 495
    :pswitch_16
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->shouldPromoteWfc(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 496
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 497
    :cond_6
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->isWfcModeWifiOnly(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 498
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 499
    :cond_7
    invoke-static {p0, p2}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 500
    const v0, 0x7f0b0481

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 502
    :cond_8
    const v0, 0x7f0b0480

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 510
    :pswitch_17
    const v0, 0x7f0b0482

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 516
    :pswitch_18
    const v0, 0x7f0b0240

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 520
    :pswitch_19
    const v0, 0x7f0b0241

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 524
    :pswitch_1a
    const v0, 0x7f0b0242

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 528
    :pswitch_1b
    const v0, 0x7f0b0245

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 531
    :pswitch_1c
    const v0, 0x7f0b0225

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 535
    :pswitch_1d
    const v0, 0x7f0b01e3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 539
    :pswitch_1e
    const v0, 0x7f0b01f3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 543
    :pswitch_1f
    const v0, 0x7f0b01f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 547
    :pswitch_20
    const v0, 0x7f0b01f6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 551
    :pswitch_21
    const v0, 0x7f0b01f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 555
    :pswitch_22
    const v0, 0x7f0b01fc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 559
    :pswitch_23
    const v0, 0x7f0b022e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 562
    :pswitch_24
    const v0, 0x7f0b01ef

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 566
    :pswitch_25
    const v0, 0x7f0b023f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 570
    :pswitch_26
    const v0, 0x7f0b01e5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 574
    :pswitch_27
    const v0, 0x7f0b01e9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 578
    :pswitch_28
    const v0, 0x7f0b01ea

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 582
    :pswitch_29
    const v0, 0x7f0b01ee

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 586
    :pswitch_2a
    const v0, 0x7f0b01fb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 590
    :pswitch_2b
    const v0, 0x7f0b01e6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 594
    :pswitch_2c
    const v0, 0x7f0b01e7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 598
    :pswitch_2d
    const v0, 0x7f0b01eb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 602
    :pswitch_2e
    const v0, 0x7f0b01ec

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 606
    :pswitch_2f
    const v0, 0x7f0b01ed

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 610
    :pswitch_30
    const v0, 0x7f0b01f0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 614
    :pswitch_31
    const v0, 0x7f0b01f1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 618
    :pswitch_32
    const v0, 0x7f0b01f2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 622
    :pswitch_33
    const v0, 0x7f0b01e4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 626
    :pswitch_34
    const v0, 0x7f0b01f5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 630
    :pswitch_35
    const v0, 0x7f0b01f7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 634
    :pswitch_36
    const v0, 0x7f0b01f9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 638
    :pswitch_37
    const v0, 0x7f0b01fa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 642
    :pswitch_38
    const v0, 0x7f0b01fd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 646
    :pswitch_39
    const v0, 0x7f0b01fe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 650
    :pswitch_3a
    const v0, 0x7f0b01ff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 654
    :pswitch_3b
    const v0, 0x7f0b0200

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 658
    :pswitch_3c
    const v0, 0x7f0b0201

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 662
    :pswitch_3d
    const v0, 0x7f0b0202

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 666
    :pswitch_3e
    const v0, 0x7f0b0203

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 670
    :pswitch_3f
    const v0, 0x7f0b0204

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 674
    :pswitch_40
    const v0, 0x7f0b0205

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 678
    :pswitch_41
    const v0, 0x7f0b0206

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 682
    :pswitch_42
    const v0, 0x7f0b0207

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 686
    :pswitch_43
    const v0, 0x7f0b0208

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 690
    :pswitch_44
    const v0, 0x7f0b0209

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 694
    :pswitch_45
    const v0, 0x7f0b020a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 698
    :pswitch_46
    const v0, 0x7f0b020b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 702
    :pswitch_47
    const v0, 0x7f0b020c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 706
    :pswitch_48
    const v0, 0x7f0b020d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 710
    :pswitch_49
    const v0, 0x7f0b020e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 714
    :pswitch_4a
    const v0, 0x7f0b020f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 718
    :pswitch_4b
    const v0, 0x7f0b01e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 722
    :pswitch_4c
    const v0, 0x7f0b0210

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 733
    :pswitch_4d
    const v0, 0x7f0b0246

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 737
    :pswitch_4e
    const v0, 0x7f0b0247

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 740
    :pswitch_4f
    const v0, 0x1040391

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 744
    :pswitch_50
    const v0, 0x7f0b04f5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 748
    :pswitch_51
    const v0, 0x7f0b04f6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 754
    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 369
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_4b
        :pswitch_0
        :pswitch_1c
        :pswitch_0
        :pswitch_0
        :pswitch_24
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_23
        :pswitch_0
        :pswitch_11
        :pswitch_16
        :pswitch_0
        :pswitch_2
        :pswitch_4
        :pswitch_5
        :pswitch_7
        :pswitch_6
        :pswitch_25
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_14
        :pswitch_0
        :pswitch_0
        :pswitch_15
        :pswitch_17
        :pswitch_0
        :pswitch_18
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_3
        :pswitch_19
        :pswitch_1a
        :pswitch_0
        :pswitch_1b
        :pswitch_4d
        :pswitch_4e
        :pswitch_0
        :pswitch_4f
        :pswitch_50
        :pswitch_51
        :pswitch_2e
        :pswitch_2f
        :pswitch_30
        :pswitch_31
        :pswitch_32
        :pswitch_33
        :pswitch_1e
        :pswitch_1f
        :pswitch_34
        :pswitch_20
        :pswitch_35
        :pswitch_21
        :pswitch_36
        :pswitch_37
        :pswitch_22
        :pswitch_38
        :pswitch_39
        :pswitch_3a
        :pswitch_3b
        :pswitch_3c
        :pswitch_3d
        :pswitch_3e
        :pswitch_3f
        :pswitch_40
        :pswitch_41
        :pswitch_42
        :pswitch_43
        :pswitch_44
        :pswitch_45
        :pswitch_46
        :pswitch_47
        :pswitch_48
        :pswitch_49
        :pswitch_4a
        :pswitch_0
        :pswitch_12
        :pswitch_1d
        :pswitch_26
        :pswitch_2c
        :pswitch_27
        :pswitch_28
        :pswitch_29
        :pswitch_2a
        :pswitch_2b
        :pswitch_2d
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4c
        :pswitch_0
        :pswitch_13
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_f
    .end packed-switch
.end method

.method private static toTelecomDisconnectCauseLabel(Landroid/content/Context;I)Ljava/lang/CharSequence;
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 264
    if-nez p0, :cond_0

    .line 265
    const-string/jumbo v0, ""

    return-object v0

    .line 269
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 356
    :goto_0
    if-nez v0, :cond_1

    const-string/jumbo v0, ""

    :goto_1
    return-object v0

    .line 272
    :sswitch_0
    const v0, 0x7f0b0225

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 276
    :sswitch_1
    const v0, 0x7f0b0226

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 280
    :sswitch_2
    const v0, 0x7f0b0227

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 284
    :sswitch_3
    const v0, 0x7f0b0228

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 288
    :sswitch_4
    const v0, 0x7f0b0229

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 292
    :sswitch_5
    const v0, 0x7f0b022a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 296
    :sswitch_6
    const v0, 0x7f0b022c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 300
    :sswitch_7
    const v0, 0x7f0b022b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 305
    :sswitch_8
    const v0, 0x7f0b022d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 309
    :sswitch_9
    const v0, 0x7f0b022e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 313
    :sswitch_a
    const v0, 0x7f0b022f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 317
    :sswitch_b
    const v0, 0x7f0b04f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 321
    :sswitch_c
    const v0, 0x7f0b04f7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 325
    :sswitch_d
    const v0, 0x7f0b0230

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 329
    :sswitch_e
    const v0, 0x7f0b0231

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 334
    :sswitch_f
    const v0, 0x7f0b023f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 338
    :sswitch_10
    const v0, 0x7f0b0242

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 342
    :sswitch_11
    const v0, 0x7f0b0245

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 346
    :sswitch_12
    const v0, 0x7f0b0246

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 350
    :sswitch_13
    const v0, 0x7f0b0248

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_0

    .line 356
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 269
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x5 -> :sswitch_1
        0x7 -> :sswitch_f
        0x8 -> :sswitch_4
        0x9 -> :sswitch_3
        0xa -> :sswitch_5
        0xb -> :sswitch_7
        0xc -> :sswitch_6
        0xd -> :sswitch_2
        0xe -> :sswitch_8
        0xf -> :sswitch_9
        0x11 -> :sswitch_a
        0x12 -> :sswitch_e
        0x13 -> :sswitch_d
        0x19 -> :sswitch_f
        0x1b -> :sswitch_8
        0x33 -> :sswitch_10
        0x35 -> :sswitch_11
        0x36 -> :sswitch_12
        0x37 -> :sswitch_13
        0x5f -> :sswitch_b
        0x6e -> :sswitch_c
        0x74 -> :sswitch_0
    .end sparse-switch
.end method

.method private static toTelecomDisconnectCauseTone(I)I
    .locals 1

    .prologue
    .line 801
    sparse-switch p0, :sswitch_data_0

    .line 840
    const/4 v0, -0x1

    return v0

    .line 803
    :sswitch_0
    const/16 v0, 0x11

    return v0

    .line 806
    :sswitch_1
    const/16 v0, 0x28

    return v0

    .line 809
    :sswitch_2
    const/16 v0, 0x12

    return v0

    .line 812
    :sswitch_3
    const/16 v0, 0x26

    return v0

    .line 815
    :sswitch_4
    const/16 v0, 0x25

    return v0

    .line 819
    :sswitch_5
    const/16 v0, 0x5f

    return v0

    .line 829
    :sswitch_6
    const/16 v0, 0x15

    return v0

    .line 835
    :sswitch_7
    const/16 v0, 0x1b

    return v0

    .line 801
    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_7
        0x3 -> :sswitch_7
        0x4 -> :sswitch_0
        0x5 -> :sswitch_2
        0x12 -> :sswitch_5
        0x19 -> :sswitch_6
        0x1b -> :sswitch_5
        0x1c -> :sswitch_4
        0x1d -> :sswitch_3
        0x24 -> :sswitch_7
        0x32 -> :sswitch_7
        0x3c -> :sswitch_6
        0x51 -> :sswitch_6
        0x61 -> :sswitch_6
        0x62 -> :sswitch_6
        0x63 -> :sswitch_6
        0x65 -> :sswitch_6
        0x66 -> :sswitch_6
        0x74 -> :sswitch_1
    .end sparse-switch
.end method

.method private static toTelecomDisconnectReason(Landroid/content/Context;ILjava/lang/String;I)Ljava/lang/String;
    .locals 3

    .prologue
    .line 770
    if-nez p0, :cond_0

    .line 771
    const-string/jumbo v0, ""

    return-object v0

    .line 774
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 789
    :cond_1
    invoke-static {p1}, Landroid/telephony/DisconnectCause;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 790
    if-nez p2, :cond_2

    .line 791
    return-object v0

    .line 780
    :sswitch_0
    invoke-static {p0, p3}, Lcom/android/phone/ImsUtil;->shouldPromoteWfc(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 781
    const-string/jumbo v0, "REASON_WIFI_ON_BUT_WFC_OFF"

    return-object v0

    .line 785
    :sswitch_1
    const-string/jumbo v0, "REASON_IMS_ACCESS_BLOCKED"

    return-object v0

    .line 793
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 774
    nop

    :sswitch_data_0
    .sparse-switch
        0x11 -> :sswitch_0
        0x12 -> :sswitch_0
        0x6d -> :sswitch_1
    .end sparse-switch
.end method
