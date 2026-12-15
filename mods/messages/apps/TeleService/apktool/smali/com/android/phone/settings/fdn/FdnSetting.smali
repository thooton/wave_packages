.class public Lcom/android/phone/settings/fdn/FdnSetting;
.super Landroid/preference/PreferenceActivity;
.source "FdnSetting.java"

# interfaces
.implements Lcom/android/phone/settings/fdn/EditPinPreference$OnPinEnteredListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/FdnSetting$1;
    }
.end annotation


# instance fields
.field private mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

.field private mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

.field private final mFDNHandler:Landroid/os/Handler;

.field private mIsPuk2Locked:Z

.field private mNewPin:Ljava/lang/String;

.field private mOldPin:Ljava/lang/String;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mPinChangeState:I

.field private mPuk2:Ljava/lang/String;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/fdn/FdnSetting;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    return v0
.end method

.method static synthetic -get1(Lcom/android/phone/settings/fdn/FdnSetting;)I
    .locals 1

    iget v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    return v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/fdn/FdnSetting;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->displayMessage(I)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/fdn/FdnSetting;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayMessage(II)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/settings/fdn/FdnSetting;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/phone/settings/fdn/FdnSetting;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/phone/settings/fdn/FdnSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeStateForPUK2()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/phone/settings/fdn/FdnSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeState()V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/phone/settings/fdn/FdnSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->updateEnableFDN()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 44
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 241
    new-instance v0, Lcom/android/phone/settings/fdn/FdnSetting$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/FdnSetting$1;-><init>(Lcom/android/phone/settings/fdn/FdnSetting;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mFDNHandler:Landroid/os/Handler;

    .line 44
    return-void
.end method

.method private final displayMessage(I)V
    .locals 1

    .prologue
    .line 371
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayMessage(II)V

    .line 372
    return-void
.end method

.method private final displayMessage(II)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 357
    invoke-virtual {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 358
    const v1, 0x7f0b044a

    if-eq p1, v1, :cond_0

    const v1, 0x7f0b0449

    if-ne p1, v1, :cond_2

    .line 360
    :cond_0
    :goto_0
    if-ltz p2, :cond_3

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    const v2, 0x7f0b0453

    invoke-virtual {p0, v2, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 366
    :cond_1
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "displayMessage: attemptsRemaining="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " s="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->log(Ljava/lang/String;)V

    .line 367
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 368
    return-void

    .line 359
    :cond_2
    const v1, 0x7f0b042c

    if-ne p1, v1, :cond_1

    goto :goto_0

    .line 363
    :cond_3
    invoke-virtual {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method private final displayPinChangeDialog()V
    .locals 2

    .prologue
    .line 378
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    .line 379
    return-void
.end method

.method private final displayPinChangeDialog(IZ)V
    .locals 3

    .prologue
    .line 383
    iget v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    packed-switch v0, :pswitch_data_0

    .line 397
    :pswitch_0
    const v0, 0x7f0b044f

    .line 402
    :goto_0
    if-eqz p1, :cond_1

    .line 403
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnSetting;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/android/phone/settings/fdn/FdnSetting;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->setDialogMessage(Ljava/lang/CharSequence;)V

    .line 409
    :goto_1
    if-eqz p2, :cond_0

    .line 410
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->showPinDialog()V

    .line 412
    :cond_0
    return-void

    .line 385
    :pswitch_1
    const v0, 0x7f0b0446

    .line 386
    goto :goto_0

    .line 389
    :pswitch_2
    const v0, 0x7f0b0447

    .line 390
    goto :goto_0

    .line 393
    :pswitch_3
    const v0, 0x7f0b0448

    .line 394
    goto :goto_0

    .line 405
    :cond_1
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v1, v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->setDialogMessage(I)V

    goto :goto_1

    .line 383
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private log(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 563
    const-string/jumbo v0, "PhoneGlobals"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "FdnSetting: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    return-void
.end method

.method private final resetPinChangeState()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 419
    iput v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 420
    invoke-direct {p0, v1, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    .line 421
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    .line 422
    iput-boolean v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    .line 423
    return-void
.end method

.method private final resetPinChangeStateForPUK2()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 430
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 431
    invoke-direct {p0, v1, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    .line 432
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPuk2:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    .line 433
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    .line 434
    return-void
.end method

.method private toggleFDNEnable(Z)V
    .locals 4

    .prologue
    .line 108
    if-nez p1, :cond_0

    .line 109
    return-void

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v0

    .line 114
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->validatePin(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 116
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/internal/telephony/IccCard;->getIccFdnEnabled()Z

    move-result v1

    .line 117
    iget-object v2, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mFDNHandler:Landroid/os/Handler;

    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 120
    iget-object v3, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    xor-int/lit8 v1, v1, 0x1

    invoke-interface {v3, v1, v0, v2}, Lcom/android/internal/telephony/IccCard;->setIccFdnEnabled(ZLjava/lang/String;Landroid/os/Message;)V

    .line 126
    :goto_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 127
    return-void

    .line 123
    :cond_1
    const v0, 0x7f0b044c

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayMessage(I)V

    goto :goto_0
.end method

.method private updateChangePIN2()V
    .locals 1

    .prologue
    .line 475
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPin2Blocked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 479
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeStateForPUK2()V

    .line 483
    :goto_0
    return-void

    .line 481
    :cond_0
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeState()V

    goto :goto_0
.end method

.method private updateEnableFDN()V
    .locals 2

    .prologue
    .line 460
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccFdnEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 461
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b040f

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setTitle(I)V

    .line 462
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b040a

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setSummary(I)V

    .line 463
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b040d

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setDialogTitle(I)V

    .line 469
    :goto_0
    return-void

    .line 465
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b0410

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setTitle(I)V

    .line 466
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b040b

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setSummary(I)V

    .line 467
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    const v1, 0x7f0b040c

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setDialogTitle(I)V

    goto :goto_0
.end method

.method private updatePINChangeState(Z)V
    .locals 7

    .prologue
    const/16 v6, 0xc8

    const/4 v5, 0x4

    const v4, 0x7f0b044c

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 137
    if-nez p1, :cond_1

    .line 139
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    if-nez v0, :cond_0

    .line 140
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeState()V

    .line 144
    :goto_0
    return-void

    .line 142
    :cond_0
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeStateForPUK2()V

    goto :goto_0

    .line 156
    :cond_1
    iget v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    packed-switch v0, :pswitch_data_0

    .line 236
    :goto_1
    return-void

    .line 158
    :pswitch_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    .line 159
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/android/phone/settings/fdn/FdnSetting;->validatePin(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 162
    iput v2, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 163
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog()V

    goto :goto_1

    .line 165
    :cond_2
    invoke-direct {p0, v4, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto :goto_1

    .line 169
    :pswitch_1
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    .line 170
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/android/phone/settings/fdn/FdnSetting;->validatePin(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 173
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 174
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog()V

    goto :goto_1

    .line 176
    :cond_3
    invoke-direct {p0, v4, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto :goto_1

    .line 181
    :pswitch_2
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 182
    iput v2, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 183
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 184
    const v0, 0x7f0b044b

    invoke-direct {p0, v0, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto :goto_1

    .line 187
    :cond_4
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mFDNHandler:Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 190
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    .line 191
    iget-object v2, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    .line 190
    invoke-interface {v1, v2, v3, v0}, Lcom/android/internal/telephony/IccCard;->changeIccFdnPassword(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_1

    .line 196
    :pswitch_3
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPuk2:Ljava/lang/String;

    .line 197
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPuk2:Ljava/lang/String;

    invoke-direct {p0, v0, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->validatePin(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 201
    iput v5, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 202
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog()V

    goto/16 :goto_1

    .line 204
    :cond_5
    const v0, 0x7f0b044d

    invoke-direct {p0, v0, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto/16 :goto_1

    .line 209
    :pswitch_4
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/android/phone/settings/fdn/FdnSetting;->validatePin(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 214
    const/4 v0, 0x5

    iput v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 215
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog()V

    goto/16 :goto_1

    .line 217
    :cond_6
    invoke-direct {p0, v4, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto/16 :goto_1

    .line 223
    :pswitch_5
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 224
    iput v5, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 225
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 226
    const v0, 0x7f0b044b

    invoke-direct {p0, v0, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    goto/16 :goto_1

    .line 229
    :cond_7
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mFDNHandler:Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 232
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    iget-object v2, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPuk2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    invoke-interface {v1, v2, v3, v0}, Lcom/android/internal/telephony/IccCard;->supplyPuk2(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_1

    .line 156
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private validatePin(Ljava/lang/String;Z)Z
    .locals 3

    .prologue
    const/16 v1, 0x8

    .line 446
    if-eqz p2, :cond_1

    move v0, v1

    .line 449
    :goto_0
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v0, :cond_2

    .line 450
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 446
    :cond_1
    const/4 v0, 0x4

    goto :goto_0

    .line 449
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v1, :cond_0

    .line 452
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .prologue
    .line 349
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeStateForPUK2()V

    .line 350
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/phone/settings/fdn/FdnSetting;->displayPinChangeDialog(IZ)V

    .line 351
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    .line 487
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 489
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 490
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 492
    const v0, 0x7f060007

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnSetting;->addPreferencesFromResource(I)V

    .line 495
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    .line 496
    const-string/jumbo v0, "button_fdn_enable_key"

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/settings/fdn/EditPinPreference;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    .line 497
    const-string/jumbo v0, "button_change_pin2_key"

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/settings/fdn/EditPinPreference;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    .line 500
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/settings/fdn/EditPinPreference;->setOnPinEnteredListener(Lcom/android/phone/settings/fdn/EditPinPreference$OnPinEnteredListener;)V

    .line 501
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->updateEnableFDN()V

    .line 503
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/settings/fdn/EditPinPreference;->setOnPinEnteredListener(Lcom/android/phone/settings/fdn/EditPinPreference$OnPinEnteredListener;)V

    .line 506
    const-string/jumbo v0, "fdn_list_pref_screen_key"

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceScreen;

    .line 507
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v2, Lcom/android/phone/settings/fdn/FdnList;

    invoke-virtual {v1, v2}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->setIntent(Landroid/content/Intent;)V

    .line 510
    if-nez p1, :cond_1

    .line 511
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->resetPinChangeState()V

    .line 521
    :goto_0
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 522
    if-eqz v0, :cond_0

    .line 524
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 525
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 526
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b0406

    .line 525
    invoke-virtual {v1, v0, v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 528
    :cond_0
    return-void

    .line 513
    :cond_1
    const-string/jumbo v0, "skip_old_pin_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    .line 514
    const-string/jumbo v0, "pin_change_state_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    .line 515
    const-string/jumbo v0, "old_pin_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    .line 516
    const-string/jumbo v0, "new_pin_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    .line 517
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, "dialog_message_key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setDialogMessage(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    const-string/jumbo v1, "dialog_pin_entry_key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->setText(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 554
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 555
    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 556
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {p0, v0}, Lcom/android/phone/CallFeaturesSetting;->goUpToTopLevelSetting(Landroid/app/Activity;Lcom/android/phone/SubscriptionInfoHelper;)V

    .line 557
    const/4 v0, 0x1

    return v0

    .line 559
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPinEntered(Lcom/android/phone/settings/fdn/EditPinPreference;Z)V
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonEnableFDN:Lcom/android/phone/settings/fdn/EditPinPreference;

    if-ne p1, v0, :cond_1

    .line 98
    invoke-direct {p0, p2}, Lcom/android/phone/settings/fdn/FdnSetting;->toggleFDNEnable(Z)V

    .line 102
    :cond_0
    :goto_0
    return-void

    .line 99
    :cond_1
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    if-ne p1, v0, :cond_0

    .line 100
    invoke-direct {p0, p2}, Lcom/android/phone/settings/fdn/FdnSetting;->updatePINChangeState(Z)V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 532
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 533
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 534
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->updateEnableFDN()V

    .line 535
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnSetting;->updateChangePIN2()V

    .line 536
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 543
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 544
    const-string/jumbo v0, "skip_old_pin_key"

    iget-boolean v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mIsPuk2Locked:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 545
    const-string/jumbo v0, "pin_change_state_key"

    iget v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mPinChangeState:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 546
    const-string/jumbo v0, "old_pin_key"

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mOldPin:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    const-string/jumbo v0, "new_pin_key"

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mNewPin:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    const-string/jumbo v0, "dialog_message_key"

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->getDialogMessage()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    const-string/jumbo v0, "dialog_pin_entry_key"

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnSetting;->mButtonChangePin2:Lcom/android/phone/settings/fdn/EditPinPreference;

    invoke-virtual {v1}, Lcom/android/phone/settings/fdn/EditPinPreference;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    return-void
.end method
