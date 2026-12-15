.class public Lcom/android/phone/NetworkSelectListPreference;
.super Landroid/preference/ListPreference;
.source "NetworkSelectListPreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/NetworkSelectListPreference$1;,
        Lcom/android/phone/NetworkSelectListPreference$2;,
        Lcom/android/phone/NetworkSelectListPreference$SavedState;
    }
.end annotation


# instance fields
.field private final mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

.field private final mHandler:Landroid/os/Handler;

.field private mNetworkOperators:Lcom/android/phone/NetworkOperators;

.field mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

.field private mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

.field private mOperatorInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneId:I

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field private mSubId:I


# direct methods
.method static synthetic -get0(Lcom/android/phone/NetworkSelectListPreference;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/phone/NetworkOperators;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkOperators:Lcom/android/phone/NetworkOperators;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/internal/telephony/OperatorInfo;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/NetworkSelectListPreference;Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/NetworkSelectListPreference;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->dismissProgressBar()V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/NetworkSelectListPreference;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 75
    invoke-direct {p0, p1, p2}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 66
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mPhoneId:I

    .line 88
    new-instance v0, Lcom/android/phone/NetworkSelectListPreference$1;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkSelectListPreference$1;-><init>(Lcom/android/phone/NetworkSelectListPreference;)V

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mHandler:Landroid/os/Handler;

    .line 124
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    .line 129
    new-instance v0, Lcom/android/phone/NetworkSelectListPreference$2;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkSelectListPreference$2;-><init>(Lcom/android/phone/NetworkSelectListPreference;)V

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    .line 76
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .prologue
    .line 80
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 66
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mPhoneId:I

    .line 88
    new-instance v0, Lcom/android/phone/NetworkSelectListPreference$1;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkSelectListPreference$1;-><init>(Lcom/android/phone/NetworkSelectListPreference;)V

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mHandler:Landroid/os/Handler;

    .line 124
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    .line 129
    new-instance v0, Lcom/android/phone/NetworkSelectListPreference$2;

    invoke-direct {v0, p0}, Lcom/android/phone/NetworkSelectListPreference$2;-><init>(Lcom/android/phone/NetworkSelectListPreference;)V

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    .line 81
    return-void
.end method

.method private clearList()V
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 373
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 375
    :cond_0
    return-void
.end method

.method private destroy()V
    .locals 3

    .prologue
    .line 213
    :try_start_0
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->dismissProgressBar()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 219
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    invoke-interface {v0, v1}, Lcom/android/phone/INetworkQueryService;->unregisterCallback(Lcom/android/phone/INetworkQueryServiceCallback;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 226
    :cond_0
    :goto_1
    return-void

    .line 214
    :catch_0
    move-exception v0

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onDestroy: exception from dismissProgressBar "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_0

    .line 223
    :catch_1
    move-exception v0

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onDestroy: exception from unregisterCallback "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private dismissProgressBar()V
    .locals 1

    .prologue
    .line 378
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 379
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 381
    :cond_0
    return-void
.end method

.method private displayEmptyNetworkList()V
    .locals 3

    .prologue
    .line 229
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0365

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 231
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    .line 232
    iget-object v1, v1, Lcom/android/phone/PhoneGlobals;->notificationMgr:Lcom/android/phone/NotificationMgr;

    .line 233
    const/4 v2, 0x2

    .line 232
    invoke-virtual {v1, v2, v0}, Lcom/android/phone/NotificationMgr;->postTransientNotification(ILjava/lang/CharSequence;)V

    .line 234
    return-void
.end method

.method private displayNetworkQueryFailed(I)V
    .locals 3

    .prologue
    .line 241
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0366

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 244
    :try_start_0
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->dismissProgressBar()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 249
    :goto_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    .line 250
    iget-object v1, v1, Lcom/android/phone/PhoneGlobals;->notificationMgr:Lcom/android/phone/NotificationMgr;

    .line 251
    const/4 v2, 0x2

    .line 250
    invoke-virtual {v1, v2, v0}, Lcom/android/phone/NotificationMgr;->postTransientNotification(ILjava/lang/CharSequence;)V

    .line 252
    return-void

    .line 245
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private displayNetworkSelectionInProgress()V
    .locals 1

    .prologue
    .line 237
    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->showProgressBar(I)V

    .line 238
    return-void
.end method

.method private getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 361
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 362
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 363
    :cond_0
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaShort()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 364
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaShort()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 366
    :cond_1
    invoke-static {}, Landroid/text/BidiFormatter;->getInstance()Landroid/text/BidiFormatter;

    move-result-object v0

    .line 367
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    invoke-virtual {v0, v1, v2}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;Landroid/text/TextDirectionHeuristic;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private loadNetworksList()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 255
    const-string/jumbo v0, "load networks list..."

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    .line 257
    const/16 v0, 0xc8

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->showProgressBar(I)V

    .line 261
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    if-eqz v0, :cond_0

    .line 262
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    iget v2, p0, Lcom/android/phone/NetworkSelectListPreference;->mPhoneId:I

    invoke-interface {v0, v1, v2}, Lcom/android/phone/INetworkQueryService;->startNetworkQuery(Lcom/android/phone/INetworkQueryServiceCallback;I)V

    .line 270
    :goto_0
    return-void

    .line 264
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->displayNetworkQueryFailed(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 266
    :catch_0
    move-exception v0

    .line 267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "loadNetworksList: exception from startNetworkQuery "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    .line 268
    invoke-direct {p0, v3}, Lcom/android/phone/NetworkSelectListPreference;->displayNetworkQueryFailed(I)V

    goto :goto_0
.end method

.method private logd(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 523
    const-string/jumbo v0, "networkSelect"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "[NetworksList] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 527
    const-string/jumbo v0, "networkSelect"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "[NetworksList] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    return-void
.end method

.method private showProgressBar(I)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 384
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_2

    .line 385
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 391
    :goto_0
    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_1

    .line 392
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 412
    :goto_1
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 414
    :cond_1
    return-void

    .line 388
    :cond_2
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->dismissProgressBar()V

    goto :goto_0

    .line 394
    :sswitch_0
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    .line 396
    iget-object v2, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    invoke-direct {p0, v2}, Lcom/android/phone/NetworkSelectListPreference;->getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    .line 395
    const v2, 0x7f0b0367

    .line 394
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 397
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 398
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 399
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 400
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    goto :goto_1

    .line 403
    :sswitch_1
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 404
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0364

    invoke-virtual {p0, v2}, Lcom/android/phone/NetworkSelectListPreference;->getStringId(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 403
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 406
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 407
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 408
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    goto :goto_1

    .line 392
    nop

    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_0
        0xc8 -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method protected getStringId(I)I
    .locals 0

    .prologue
    .line 349
    return p1
.end method

.method protected initialize(ILcom/android/phone/INetworkQueryService;Lcom/android/phone/NetworkOperators;Landroid/app/ProgressDialog;)V
    .locals 2

    .prologue
    .line 187
    iput p1, p0, Lcom/android/phone/NetworkSelectListPreference;->mSubId:I

    .line 188
    iput-object p2, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    .line 189
    iput-object p3, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkOperators:Lcom/android/phone/NetworkOperators;

    .line 191
    iput-object p4, p0, Lcom/android/phone/NetworkSelectListPreference;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 193
    iget v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mSubId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    iget v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mSubId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    iput v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mPhoneId:I

    .line 198
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 197
    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 200
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 202
    invoke-virtual {p0, p0}, Lcom/android/phone/NetworkSelectListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 203
    return-void
.end method

.method protected networksListLoaded(Ljava/util/List;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;I)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 280
    const-string/jumbo v0, "networks list loaded"

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    if-eqz v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    iget-object v3, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    invoke-interface {v0, v3}, Lcom/android/phone/INetworkQueryService;->unregisterCallback(Lcom/android/phone/INetworkQueryServiceCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    :cond_0
    :goto_0
    const-string/jumbo v0, "hideProgressPanel"

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    .line 297
    :try_start_1
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->dismissProgressBar()V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 305
    :goto_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->setEnabled(Z)V

    .line 306
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->clearList()V

    .line 308
    if-eqz p2, :cond_2

    .line 309
    const-string/jumbo v0, "error while querying available networks"

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    .line 310
    invoke-direct {p0, p2}, Lcom/android/phone/NetworkSelectListPreference;->displayNetworkQueryFailed(I)V

    .line 346
    :cond_1
    :goto_2
    return-void

    .line 287
    :catch_0
    move-exception v0

    .line 288
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "networksListLoaded: exception from unregisterCallback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_0

    .line 298
    :catch_1
    move-exception v0

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Fail to dismiss network load list dialog "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_1

    .line 312
    :cond_2
    if-eqz p1, :cond_6

    .line 316
    iput-object p1, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    .line 317
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v3, v0, [Ljava/lang/CharSequence;

    .line 318
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v4, v0, [Ljava/lang/CharSequence;

    .line 319
    :goto_3
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 320
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/OperatorInfo;

    invoke-virtual {v0}, Lcom/android/internal/telephony/OperatorInfo;->getState()Lcom/android/internal/telephony/OperatorInfo$State;

    move-result-object v0

    sget-object v5, Lcom/android/internal/telephony/OperatorInfo$State;->FORBIDDEN:Lcom/android/internal/telephony/OperatorInfo$State;

    if-ne v0, v5, :cond_3

    .line 321
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/OperatorInfo;

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 322
    const-string/jumbo v5, " "

    .line 321
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 323
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0b0371

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 321
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    .line 327
    :goto_4
    add-int/lit8 v0, v1, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v1

    .line 319
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 325
    :cond_3
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/OperatorInfo;

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    goto :goto_4

    .line 329
    :cond_4
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-eqz v0, :cond_5

    .line 330
    invoke-static {v3, p1}, Lcom/android/phone/CustomNetworkSelectPreference;->appendRATString([Ljava/lang/CharSequence;Ljava/util/List;)V

    .line 332
    :cond_5
    invoke-virtual {p0, v3}, Lcom/android/phone/NetworkSelectListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 333
    invoke-virtual {p0, v4}, Lcom/android/phone/NetworkSelectListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 336
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    .line 337
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 339
    :goto_5
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 340
    invoke-super {p0}, Landroid/preference/ListPreference;->onClick()V

    goto/16 :goto_2

    .line 343
    :cond_6
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->displayEmptyNetworkList()V

    goto/16 :goto_2

    :cond_7
    move-object v0, v2

    goto :goto_5
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 3

    .prologue
    .line 145
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mCallback:Lcom/android/phone/INetworkQueryServiceCallback;

    invoke-interface {v0, v1}, Lcom/android/phone/INetworkQueryService;->stopNetworkQuery(Lcom/android/phone/INetworkQueryServiceCallback;)V

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkOperators:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->getNetworkSelectionMode()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    :goto_0
    return-void

    .line 150
    :catch_0
    move-exception v0

    .line 151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onCancel: exception from stopNetworkQuery "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onClick()V
    .locals 0

    .prologue
    .line 85
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->loadNetworksList()V

    .line 86
    return-void
.end method

.method protected onDialogClosed(Z)V
    .locals 1

    .prologue
    .line 157
    invoke-super {p0, p1}, Landroid/preference/ListPreference;->onDialogClosed(Z)V

    .line 160
    if-nez p1, :cond_0

    .line 161
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkOperators:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->getNetworkSelectionMode()V

    .line 163
    :cond_0
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 424
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/android/phone/NetworkSelectListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    .line 425
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/OperatorInfo;

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "selected network: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    invoke-direct {p0, v1}, Lcom/android/phone/NetworkSelectListPreference;->getNetworkTitle(Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->logd(Ljava/lang/String;)V

    .line 429
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 430
    iget v1, p0, Lcom/android/phone/NetworkSelectListPreference;->mPhoneId:I

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 431
    if-eqz v1, :cond_0

    .line 432
    iget-object v2, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfo:Lcom/android/internal/telephony/OperatorInfo;

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V

    .line 433
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->displayNetworkSelectionInProgress()V

    .line 438
    :goto_0
    return v3

    .line 435
    :cond_0
    const-string/jumbo v0, "Error selecting network. phone is null."

    invoke-direct {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->loge(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onPrepareForRemoval()V
    .locals 0

    .prologue
    .line 207
    invoke-direct {p0}, Lcom/android/phone/NetworkSelectListPreference;->destroy()V

    .line 208
    invoke-super {p0}, Landroid/preference/ListPreference;->onPrepareForRemoval()V

    .line 209
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .prologue
    .line 458
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/android/phone/NetworkSelectListPreference$SavedState;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 460
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/ListPreference;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 461
    return-void

    .line 464
    :cond_1
    check-cast p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;

    .line 466
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntries:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    .line 467
    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntries:[Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 469
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntryValues:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 470
    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntryValues:[Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/phone/NetworkSelectListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 472
    :cond_3
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    if-nez v0, :cond_4

    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    if-eqz v0, :cond_4

    .line 473
    iget-object v0, p1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    .line 476
    :cond_4
    invoke-virtual {p1}, Lcom/android/phone/NetworkSelectListPreference$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/preference/ListPreference;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 477
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .prologue
    .line 443
    invoke-super {p0}, Landroid/preference/ListPreference;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 444
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->isPersistent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 446
    return-object v0

    .line 449
    :cond_0
    new-instance v1, Lcom/android/phone/NetworkSelectListPreference$SavedState;

    invoke-direct {v1, v0}, Lcom/android/phone/NetworkSelectListPreference$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 450
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntries:[Ljava/lang/CharSequence;

    .line 451
    invoke-virtual {p0}, Lcom/android/phone/NetworkSelectListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntryValues:[Ljava/lang/CharSequence;

    .line 452
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference;->mOperatorInfoList:Ljava/util/List;

    iput-object v0, v1, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    .line 453
    return-object v1
.end method

.method public setNetworkQueryService(Lcom/android/phone/INetworkQueryService;)V
    .locals 0

    .prologue
    .line 181
    iput-object p1, p0, Lcom/android/phone/NetworkSelectListPreference;->mNetworkQueryService:Lcom/android/phone/INetworkQueryService;

    .line 182
    return-void
.end method
