.class public Lcom/android/phone/settings/fdn/EditFdnContactScreen;
.super Landroid/app/Activity;
.source "EditFdnContactScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;,
        Lcom/android/phone/settings/fdn/EditFdnContactScreen$2;,
        Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;
    }
.end annotation


# static fields
.field private static final CONTACT_IMPORT_INTENT:Landroid/content/Intent;

.field private static final NUM_PROJECTION:[Ljava/lang/String;


# instance fields
.field private mAddContact:Z

.field private mButton:Landroid/widget/Button;

.field private final mClicked:Landroid/view/View$OnClickListener;

.field private mDataBusy:Z

.field private mFdnNameErrorMsg:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mName:Ljava/lang/String;

.field private mNameField:Landroid/widget/EditText;

.field private mNumber:Ljava/lang/String;

.field private mNumberField:Landroid/widget/EditText;

.field private final mOnFocusChangeHandler:Landroid/view/View$OnFocusChangeListener;

.field private mPin2:Ljava/lang/String;

.field private mPinFieldContainer:Landroid/widget/LinearLayout;

.field private mQueryHandler:Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/Button;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mButton:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mDataBusy:Z

    return v0
.end method

.method static synthetic -get2(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mPinFieldContainer:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Ljava/lang/String;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->isValidNumber(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getNumberFromTextField()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap2(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->authenticatePin2()V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->displayProgress(Z)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->handleResult(ZZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 93
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string/jumbo v1, "display_name"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 94
    const-string/jumbo v1, "data1"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 93
    sput-object v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->NUM_PROJECTION:[Ljava/lang/String;

    .line 98
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.PICK"

    sget-object v2, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    sput-object v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->CONTACT_IMPORT_INTENT:Landroid/content/Intent;

    .line 59
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 59
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 85
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mHandler:Landroid/os/Handler;

    .line 419
    new-instance v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;-><init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mClicked:Landroid/view/View$OnClickListener;

    .line 447
    new-instance v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$2;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$2;-><init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V

    .line 446
    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mOnFocusChangeHandler:Landroid/view/View$OnFocusChangeListener;

    .line 59
    return-void
.end method

.method private addContact()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 293
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getNameFromTextField()Ljava/lang/String;

    move-result-object v0

    .line 294
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getNumberFromTextField()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/PhoneNumberUtils;->convertAndStrip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 295
    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->isValidName(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 296
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mFdnNameErrorMsg:Ljava/lang/String;

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 297
    return-void

    .line 299
    :cond_0
    invoke-direct {p0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->isValidNumber(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 300
    invoke-direct {p0, v5, v6}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->handleResult(ZZ)V

    .line 301
    return-void

    .line 304
    :cond_1
    iget-object v2, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v2}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v2

    .line 306
    new-instance v3, Landroid/content/ContentValues;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/content/ContentValues;-><init>(I)V

    .line 307
    const-string/jumbo v4, "tag"

    invoke-virtual {v3, v4, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string/jumbo v0, "number"

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    const-string/jumbo v0, "pin2"

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mPin2:Ljava/lang/String;

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    new-instance v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;-><init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    .line 312
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v5, v1, v2, v3}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->startInsert(ILjava/lang/Object;Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 313
    invoke-direct {p0, v6}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->displayProgress(Z)V

    .line 314
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0424

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    .line 315
    return-void
.end method

.method private authenticatePin2()V
    .locals 2

    .prologue
    .line 360
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 361
    const-class v1, Lcom/android/phone/settings/fdn/GetPin2Screen;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 362
    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 363
    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->startActivityForResult(Landroid/content/Intent;I)V

    .line 364
    return-void
.end method

.method private deleteSelected()V
    .locals 3

    .prologue
    .line 350
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-nez v0, :cond_0

    .line 351
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v1, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;

    invoke-virtual {v0, v1}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    .line 352
    const-string/jumbo v1, "name"

    iget-object v2, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 353
    const-string/jumbo v1, "number"

    iget-object v2, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 354
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->startActivity(Landroid/content/Intent;)V

    .line 356
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->finish()V

    .line 357
    return-void
.end method

.method private displayProgress(Z)V
    .locals 3

    .prologue
    .line 368
    iput-boolean p1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mDataBusy:Z

    .line 369
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 371
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mDataBusy:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    .line 370
    :goto_0
    const/4 v2, 0x5

    .line 369
    invoke-virtual {v1, v2, v0}, Landroid/view/Window;->setFeatureInt(II)V

    .line 374
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mButton:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mDataBusy:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setClickable(Z)V

    .line 375
    return-void

    .line 371
    :cond_0
    const/4 v0, -0x2

    goto :goto_0
.end method

.method private getNameFromTextField()Ljava/lang/String;
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getNumberFromTextField()Ljava/lang/String;
    .locals 1

    .prologue
    .line 277
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleResult(ZZ)V
    .locals 4

    .prologue
    .line 389
    if-eqz p1, :cond_1

    .line 391
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-eqz v0, :cond_0

    .line 392
    const v0, 0x7f0b0425

    .line 391
    :goto_0
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    .line 410
    :goto_1
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/phone/settings/fdn/EditFdnContactScreen$3;

    invoke-direct {v1, p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$3;-><init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V

    .line 415
    const-wide/16 v2, 0x7d0

    .line 410
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 417
    return-void

    .line 392
    :cond_0
    const v0, 0x7f0b0428

    goto :goto_0

    .line 395
    :cond_1
    if-eqz p2, :cond_2

    .line 396
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b042d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 398
    :cond_2
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPin2Blocked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 399
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0450

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 400
    :cond_3
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPuk2Blocked()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 401
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0452

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 405
    :cond_4
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b042e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method

.method private isValidName(Ljava/lang/String;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xe

    if-gt v1, v2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private isValidNumber(Ljava/lang/String;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 287
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x14

    if-gt v1, v2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private resolveIntent()V
    .locals 2

    .prologue
    .line 223
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 225
    new-instance v1, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-direct {v1, p0, v0}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 227
    const-string/jumbo v1, "name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mName:Ljava/lang/String;

    .line 228
    const-string/jumbo v1, "number"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumber:Ljava/lang/String;

    .line 230
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    .line 231
    return-void
.end method

.method private setupView()V
    .locals 2

    .prologue
    .line 240
    const v0, 0x7f0d0091

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    .line 241
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mOnFocusChangeHandler:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 243
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mClicked:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    :cond_0
    const v0, 0x7f0d0092

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    .line 247
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 249
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/DialerKeyListener;->getInstance()Landroid/text/method/DialerKeyListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 250
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mOnFocusChangeHandler:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 251
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mClicked:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    :cond_1
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-nez v0, :cond_3

    .line 255
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 256
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 258
    :cond_2
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    .line 259
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 263
    :cond_3
    const v0, 0x7f0d0071

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mButton:Landroid/widget/Button;

    .line 264
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mButton:Landroid/widget/Button;

    if-eqz v0, :cond_4

    .line 265
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mClicked:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    :cond_4
    const v0, 0x7f0d0090

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mPinFieldContainer:Landroid/widget/LinearLayout;

    .line 270
    return-void
.end method

.method private showStatus(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 382
    if-eqz p1, :cond_0

    .line 383
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 386
    :cond_0
    return-void
.end method

.method private updateContact()V
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 320
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getNameFromTextField()Ljava/lang/String;

    move-result-object v0

    .line 321
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getNumberFromTextField()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/telephony/PhoneNumberUtils;->convertAndStrip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 322
    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->isValidName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 323
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mFdnNameErrorMsg:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 324
    return-void

    .line 326
    :cond_0
    invoke-direct {p0, v5}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->isValidNumber(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 327
    invoke-direct {p0, v1, v8}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->handleResult(ZZ)V

    .line 328
    return-void

    .line 330
    :cond_1
    iget-object v3, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v3}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v3

    .line 332
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 333
    const-string/jumbo v6, "tag"

    iget-object v7, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mName:Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string/jumbo v6, "number"

    iget-object v7, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    const-string/jumbo v6, "newTag"

    invoke-virtual {v4, v6, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string/jumbo v0, "newNumber"

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const-string/jumbo v0, "pin2"

    iget-object v5, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mPin2:Ljava/lang/String;

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    new-instance v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-direct {v0, p0, v5}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;-><init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    .line 340
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;

    move-object v5, v2

    move-object v6, v2

    invoke-virtual/range {v0 .. v6}, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->startUpdate(ILjava/lang/Object;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V

    .line 341
    invoke-direct {p0, v8}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->displayProgress(Z)V

    .line 342
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0427

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    .line 343
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    .prologue
    const/4 v0, -0x1

    const/4 v6, 0x0

    .line 130
    sparse-switch p1, :sswitch_data_0

    .line 171
    :cond_0
    :goto_0
    return-void

    .line 132
    :sswitch_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    .line 133
    :cond_1
    if-eqz v6, :cond_3

    .line 134
    const-string/jumbo v0, "pin2"

    invoke-virtual {v6, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mPin2:Ljava/lang/String;

    .line 135
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-eqz v0, :cond_2

    .line 136
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->addContact()V

    goto :goto_0

    .line 138
    :cond_2
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->updateContact()V

    goto :goto_0

    .line 140
    :cond_3
    if-eq p2, v0, :cond_0

    .line 143
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->finish()V

    goto :goto_0

    .line 150
    :sswitch_1
    if-eq p2, v0, :cond_4

    .line 152
    return-void

    .line 156
    :cond_4
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 157
    sget-object v2, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->NUM_PROJECTION:[Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 156
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 158
    if-eqz v1, :cond_5

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_7

    .line 159
    :cond_5
    const-string/jumbo v0, "PhoneGlobals"

    const-string/jumbo v2, "onActivityResult: bad contact data, no results found."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 165
    if-eqz v1, :cond_6

    .line 166
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 160
    :cond_6
    return-void

    .line 162
    :cond_7
    :try_start_2
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNameField:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mNumberField:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 165
    if-eqz v1, :cond_0

    .line 166
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    .line 164
    :catchall_0
    move-exception v0

    move-object v1, v6

    .line 165
    :goto_1
    if-eqz v1, :cond_8

    .line 166
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 164
    :cond_8
    throw v0

    :catchall_1
    move-exception v0

    goto :goto_1

    .line 130
    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_0
        0xc8 -> :sswitch_1
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 106
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 108
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->resolveIntent()V

    .line 110
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 111
    const v0, 0x7f040029

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->setContentView(I)V

    .line 112
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->setupView()V

    .line 113
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0b0423

    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->setTitle(I)V

    .line 115
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->displayProgress(Z)V

    .line 116
    const v0, 0x7f0b0524

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mFdnNameErrorMsg:Ljava/lang/String;

    .line 117
    return-void

    .line 113
    :cond_0
    const v0, 0x7f0b0426

    goto :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 178
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    .line 180
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 183
    const v0, 0x7f0b04a4

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v3, v4, v3, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    .line 184
    const v2, 0x7f020079

    .line 183
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 186
    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mAddContact:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0b0527

    :goto_0
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 185
    const/4 v1, 0x2

    invoke-interface {p1, v3, v1, v3, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    .line 187
    const v1, 0x108003c

    .line 185
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 188
    return v4

    .line 186
    :cond_0
    const v0, 0x7f0b041d

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 205
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 219
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 207
    :sswitch_0
    sget-object v0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->CONTACT_IMPORT_INTENT:Landroid/content/Intent;

    const/16 v1, 0xc8

    invoke-virtual {p0, v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->startActivityForResult(Landroid/content/Intent;I)V

    .line 208
    return v2

    .line 211
    :sswitch_1
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->deleteSelected()V

    .line 212
    return v2

    .line 215
    :sswitch_2
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->onBackPressed()V

    .line 216
    return v2

    .line 205
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x102002c -> :sswitch_2
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 196
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    .line 197
    iget-boolean v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->mDataBusy:Z

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method
