.class public Lcom/android/phone/EmergencyDialerActivity;
.super Lcom/android/phone/EmergencyDialer;
.source "EmergencyDialerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/EmergencyDialerActivity$1;,
        Lcom/android/phone/EmergencyDialerActivity$2;,
        Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;,
        Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;,
        Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;
    }
.end annotation


# static fields
.field private static EMERGENCY_NUMBERS_SIZE:I

.field private static final TAG:Ljava/lang/String;

.field private static mPrevSeqLength:I


# instance fields
.field private final CALL_TYPE_RTT:I

.field private final CALL_TYPE_VOICE:I

.field private final CANCEL_CALL:I

.field private mDialog:Landroid/app/AlertDialog;

.field private mEmergencyInfoHint:Landroid/widget/TextView;

.field private mEmergencyNumberListItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;",
            ">;"
        }
    .end annotation
.end field

.field mFilteredNumbers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;",
            ">;"
        }
    .end annotation
.end field

.field private mHandler:Landroid/os/Handler;

.field private mIsEmergencyInfoAvailable:Z

.field private mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

.field private mNumberList:Landroid/widget/ListView;

.field private mService:Lcom/android/emergency/IEmergencyContactsProviderService;

.field private mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method static synthetic -get0(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyInfoHint:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/EmergencyDialerActivity;)Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberList:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/phone/EmergencyDialerActivity;)Lcom/android/emergency/IEmergencyContactsProviderService;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mService:Lcom/android/emergency/IEmergencyContactsProviderService;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/phone/EmergencyDialerActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0

    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/phone/EmergencyDialerActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/phone/EmergencyDialerActivity;->mIsEmergencyInfoAvailable:Z

    return p1
.end method

.method static synthetic -set2(Lcom/android/phone/EmergencyDialerActivity;Lcom/android/emergency/IEmergencyContactsProviderService;)Lcom/android/emergency/IEmergencyContactsProviderService;
    .locals 0

    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity;->mService:Lcom/android/emergency/IEmergencyContactsProviderService;

    return-object p1
.end method

.method static synthetic -wrap0(Lcom/android/phone/EmergencyDialerActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/phone/EmergencyDialerActivity;->placeCall(IZ)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/phone/EmergencyDialerActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/EmergencyDialerActivity;->showPlaceCallDialog(Z)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/EmergencyDialerActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/EmergencyDialerActivity;->updateEmergencyContacts()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 84
    const-class v0, Lcom/android/phone/EmergencyDialerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/EmergencyDialerActivity;->TAG:Ljava/lang/String;

    .line 93
    sput v1, Lcom/android/phone/EmergencyDialerActivity;->EMERGENCY_NUMBERS_SIZE:I

    .line 102
    sput v1, Lcom/android/phone/EmergencyDialerActivity;->mPrevSeqLength:I

    .line 82
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 82
    invoke-direct {p0}, Lcom/android/phone/EmergencyDialer;-><init>()V

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mFilteredNumbers:Ljava/util/ArrayList;

    .line 98
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/EmergencyDialerActivity;->CANCEL_CALL:I

    .line 99
    iput v1, p0, Lcom/android/phone/EmergencyDialerActivity;->CALL_TYPE_VOICE:I

    .line 100
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/phone/EmergencyDialerActivity;->CALL_TYPE_RTT:I

    .line 101
    iput-boolean v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mIsEmergencyInfoAvailable:Z

    .line 298
    new-instance v0, Lcom/android/phone/EmergencyDialerActivity$1;

    invoke-direct {v0, p0}, Lcom/android/phone/EmergencyDialerActivity$1;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 334
    new-instance v0, Lcom/android/phone/EmergencyDialerActivity$2;

    invoke-direct {v0, p0}, Lcom/android/phone/EmergencyDialerActivity$2;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mHandler:Landroid/os/Handler;

    .line 82
    return-void
.end method

.method private bindEmergencyContactsProviderService()V
    .locals 3

    .prologue
    .line 291
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 292
    const-string/jumbo v1, "com.android.emergency.IEmergencyContactsProviderService"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 293
    const-string/jumbo v1, "com.android.emergency"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 294
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/phone/EmergencyDialerActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 295
    return-void
.end method

.method private getEmergencyNumbers()Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    const/4 v1, 0x0

    .line 572
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 573
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getFirstHeader()Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 574
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 575
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultVoiceSubscriptionId()I

    move-result v3

    .line 576
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v4

    .line 577
    if-gtz v4, :cond_3

    const-string/jumbo v0, "ril.ecclist"

    .line 578
    :goto_0
    const-string/jumbo v5, ""

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 579
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 581
    const-string/jumbo v0, "ro.ril.ecclist"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 583
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 584
    if-gez v4, :cond_4

    const-string/jumbo v0, "112,911,000,08,110,118,119,999"

    .line 586
    :cond_1
    :goto_1
    const-string/jumbo v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_2
    if-ge v0, v5, :cond_5

    aget-object v1, v4, v0

    .line 587
    invoke-static {v3, v1}, Landroid/telephony/PhoneNumberUtils;->isEmergencyNumber(ILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 588
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 586
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 577
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "ril.ecclist"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 584
    :cond_4
    const-string/jumbo v0, "112,911"

    goto :goto_1

    .line 592
    :cond_5
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 593
    iget-object v3, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    sget-object v5, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->NUMBER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    invoke-direct {v4, v7, v0, v5, v7}, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;Landroid/view/View;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 595
    :cond_6
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sput v0, Lcom/android/phone/EmergencyDialerActivity;->EMERGENCY_NUMBERS_SIZE:I

    .line 596
    return-object v2
.end method

.method private placeCall(IZ)V
    .locals 1

    .prologue
    .line 600
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 601
    return-void

    .line 603
    :cond_0
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 606
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/telephony/PhoneNumberUtils;->convertToEmergencyNumber(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setLastNumber(Ljava/lang/String;)V

    .line 611
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/android/phone/EmergencyDialerActivity;->startCallAction(IZ)V

    .line 612
    return-void

    .line 609
    :cond_1
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setLastNumber(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private showPlaceCallDialog(Z)V
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 667
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 668
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 669
    iput-object v2, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    .line 673
    :cond_0
    invoke-static {p0}, Lorg/borqs/internal/TelephonyExtManager;->getInstance(Landroid/content/Context;)Lorg/borqs/internal/TelephonyExtManager;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 674
    invoke-static {p0}, Lorg/borqs/internal/TelephonyExtManager;->getInstance(Landroid/content/Context;)Lorg/borqs/internal/TelephonyExtManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/borqs/internal/TelephonyExtManager;->getRilVoiceRadioTechnology()I

    move-result v0

    .line 676
    :goto_0
    invoke-static {}, Lcom/android/phone/EmergencyDialerActivity;->getLogTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "showPlaceCallDialog radioTechnology = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 678
    const-string/jumbo v3, "rtt_calling_mode"

    .line 677
    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_3

    .line 678
    sget-boolean v2, Landroid/os/Build;->IS_VZW:Z

    if-nez v2, :cond_1

    .line 679
    const/16 v2, 0xe

    if-eq v0, v2, :cond_1

    .line 680
    const/16 v2, 0x13

    if-ne v0, v2, :cond_2

    .line 682
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/phone/EmergencyDialerActivity;->showRttCallSelectionDialog(Z)V

    .line 683
    return-void

    .line 681
    :cond_2
    const/16 v2, 0x12

    if-eq v0, v2, :cond_1

    .line 685
    :cond_3
    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5

    .line 686
    :cond_4
    invoke-direct {p0, v1, p1}, Lcom/android/phone/EmergencyDialerActivity;->placeCall(IZ)V

    .line 687
    return-void

    .line 690
    :cond_5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 691
    const v1, 0x7f0b0521

    .line 690
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 692
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$4;

    invoke-direct {v1, p0, p1}, Lcom/android/phone/EmergencyDialerActivity$4;-><init>(Lcom/android/phone/EmergencyDialerActivity;Z)V

    const v2, 0x7f0b0520

    .line 690
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 699
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$5;

    invoke-direct {v1, p0}, Lcom/android/phone/EmergencyDialerActivity$5;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    const v2, 0x7f0b02d7

    .line 690
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 705
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$6;

    invoke-direct {v1, p0}, Lcom/android/phone/EmergencyDialerActivity$6;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    .line 690
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    .line 713
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 714
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 715
    return-void

    :cond_6
    move v0, v1

    goto/16 :goto_0
.end method

.method private showRttCallSelectionDialog(Z)V
    .locals 3

    .prologue
    .line 718
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07004c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 719
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;

    const v2, 0x7f04001d

    invoke-direct {v1, p0, p0, v2, v0}, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;-><init>(Lcom/android/phone/EmergencyDialerActivity;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 720
    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 721
    const v0, 0x7f04001c

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setContentView(I)V

    .line 722
    const v0, 0x7f0d0068

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 723
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 724
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$7;

    invoke-direct {v1, p0, p1, v2}, Lcom/android/phone/EmergencyDialerActivity$7;-><init>(Lcom/android/phone/EmergencyDialerActivity;ZLandroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 740
    new-instance v0, Lcom/android/phone/EmergencyDialerActivity$8;

    invoke-direct {v0, p0}, Lcom/android/phone/EmergencyDialerActivity$8;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 746
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 747
    return-void
.end method

.method private startCallAction(IZ)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 618
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v0

    .line 620
    sget-boolean v1, Landroid/os/Build;->IS_VZW:Z

    if-eqz v1, :cond_8

    .line 621
    if-eqz v0, :cond_2

    const-string/jumbo v1, "*272"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 622
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 626
    :goto_0
    if-nez p2, :cond_0

    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->isLocalEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 629
    :cond_0
    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->isLocalEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 630
    const-string/jumbo v0, "android.intent.action.CALL_EMERGENCY"

    .line 636
    :goto_1
    if-eqz v1, :cond_1

    invoke-static {v1}, Landroid/text/TextUtils;->isGraphic(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_4

    .line 638
    :cond_1
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->playTone(I)V

    .line 639
    return-void

    :cond_2
    move-object v1, v0

    .line 621
    goto :goto_0

    .line 632
    :cond_3
    const-string/jumbo v0, "android.intent.action.CALL"

    goto :goto_1

    .line 641
    :cond_4
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 642
    const-string/jumbo v0, "tel"

    invoke-static {v0, v1, v4}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 643
    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 644
    const-string/jumbo v0, "android.telecom.extra.INCOMING_CALL_EXTRAS"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 645
    if-nez v0, :cond_5

    .line 646
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 648
    :cond_5
    if-ne p1, v5, :cond_6

    .line 649
    const-string/jumbo v1, "android.telecom.extra.START_CALL_WITH_RTT"

    invoke-virtual {v0, v1, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 653
    :goto_2
    const-string/jumbo v1, "android.telecom.extra.INCOMING_CALL_EXTRAS"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 654
    invoke-virtual {p0, v2}, Lcom/android/phone/EmergencyDialerActivity;->startActivity(Landroid/content/Intent;)V

    .line 655
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-interface {v0, v3, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 659
    :goto_3
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-interface {v0, v3, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 660
    return-void

    .line 651
    :cond_6
    const-string/jumbo v1, "android.telecom.extra.START_CALL_WITH_RTT"

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_2

    .line 657
    :cond_7
    invoke-virtual {p0, v3}, Lcom/android/phone/EmergencyDialerActivity;->showDialog(I)V

    goto :goto_3

    :cond_8
    move-object v1, v0

    goto/16 :goto_0
.end method

.method private updateEmergencyContacts()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v2, 0x0

    .line 317
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mService:Lcom/android/emergency/IEmergencyContactsProviderService;

    invoke-interface {v0}, Lcom/android/emergency/IEmergencyContactsProviderService;->getEmergencyContacts()Ljava/util/List;

    move-result-object v3

    .line 318
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v2

    .line 319
    :goto_0
    sget v0, Lcom/android/phone/EmergencyDialerActivity;->EMERGENCY_NUMBERS_SIZE:I

    if-ge v1, v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 319
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 322
    :cond_0
    if-eqz v3, :cond_1

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 323
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getSecondHeader()Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v1, v2

    .line 324
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 325
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v5, v0, v2

    .line 326
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x1

    aget-object v0, v0, v6

    .line 327
    new-instance v6, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    sget-object v7, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->CONTACT:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    invoke-direct {v6, v5, v0, v7, v8}, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;Landroid/view/View;)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 324
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 330
    :cond_1
    iput-object v4, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    .line 331
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    const-string/jumbo v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->setNumbers(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 332
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 198
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    if-eqz v1, :cond_3

    .line 199
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    .line 200
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mFilteredNumbers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    move v1, v0

    .line 201
    :goto_0
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 202
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 203
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 202
    if-eqz v0, :cond_1

    .line 204
    iget-object v3, p0, Lcom/android/phone/EmergencyDialerActivity;->mFilteredNumbers:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 205
    :cond_1
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    sget-object v3, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->HEADER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    if-ne v0, v3, :cond_0

    .line 206
    iget-object v3, p0, Lcom/android/phone/EmergencyDialerActivity;->mFilteredNumbers:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 209
    :cond_2
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mFilteredNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->setNumbers(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 214
    :goto_2
    invoke-super {p0, p1}, Lcom/android/phone/EmergencyDialer;->afterTextChanged(Landroid/text/Editable;)V

    .line 215
    return-void

    .line 211
    :cond_3
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    const-string/jumbo v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->setNumbers(Ljava/util/ArrayList;Ljava/lang/String;)V

    goto :goto_2
.end method

.method public getFirstHeader()Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 445
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f04002e

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 446
    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 447
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(Z)V

    .line 448
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 449
    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 450
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    sget-object v2, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->HEADER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    invoke-direct {v1, v3, v3, v2, v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;Landroid/view/View;)V

    return-object v1
.end method

.method public getSecondHeader()Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 454
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f04002d

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 455
    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 456
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(Z)V

    .line 457
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 458
    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 459
    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    sget-object v2, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->HEADER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    invoke-direct {v1, v3, v3, v2, v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;Landroid/view/View;)V

    return-object v1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .prologue
    .line 220
    sget-boolean v0, Landroid/os/Build;->IS_SPRINT:Z

    if-eqz v0, :cond_0

    .line 221
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 222
    const-string/jumbo v1, "android.intent.action.ActionStartEmergencyCall"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 223
    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 225
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/phone/EmergencyDialerActivity;->callOnCreate(Landroid/os/Bundle;)V

    .line 226
    invoke-direct {p0}, Lcom/android/phone/EmergencyDialerActivity;->bindEmergencyContactsProviderService()V

    .line 229
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 230
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x80000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 232
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 233
    const v0, 0x7f04002b

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setContentView(I)V

    .line 234
    const v0, 0x7f0d009e

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberList:Landroid/widget/ListView;

    .line 235
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberList:Landroid/widget/ListView;

    new-instance v1, Lcom/android/phone/EmergencyDialerActivity$3;

    invoke-direct {v1, p0}, Lcom/android/phone/EmergencyDialerActivity$3;-><init>(Lcom/android/phone/EmergencyDialerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 249
    invoke-direct {p0}, Lcom/android/phone/EmergencyDialerActivity;->getEmergencyNumbers()Ljava/util/ArrayList;

    .line 250
    new-instance v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyNumberListItems:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;-><init>(Lcom/android/phone/EmergencyDialerActivity;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    .line 251
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberList:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 252
    const v0, 0x7f0d008e

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    .line 253
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberList:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setFilterSearch(Landroid/widget/EditText;)V

    .line 254
    if-eqz p1, :cond_1

    .line 255
    invoke-super {p0, p1}, Lcom/android/phone/EmergencyDialer;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 257
    :cond_1
    const v0, 0x7f0d009f

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyInfoHint:Landroid/widget/TextView;

    .line 259
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_2

    const-string/jumbo v1, "tel"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 261
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/telephony/PhoneNumberUtils;->getNumberFromIntent(Landroid/content/Intent;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 262
    if-eqz v0, :cond_2

    .line 263
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 269
    :cond_2
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGeneratorLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 270
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGenerator()Landroid/media/ToneGenerator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    if-nez v0, :cond_3

    .line 272
    :try_start_1
    new-instance v0, Landroid/media/ToneGenerator;

    const/16 v2, 0x8

    const/16 v3, 0x50

    invoke-direct {v0, v2, v3}, Landroid/media/ToneGenerator;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setToneGenerator(Landroid/media/ToneGenerator;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :goto_0
    monitor-exit v1

    .line 280
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 281
    const-string/jumbo v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 282
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getBroadcastReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/EmergencyDialerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 283
    return-void

    .line 273
    :catch_0
    move-exception v0

    .line 274
    :try_start_2
    invoke-static {}, Lcom/android/phone/EmergencyDialerActivity;->getLogTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Exception caught while creating local tone generator: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setToneGenerator(Landroid/media/ToneGenerator;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 269
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 395
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 396
    const/high16 v1, 0x7f110000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 397
    invoke-super {p0, p1}, Lcom/android/phone/EmergencyDialer;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 367
    invoke-super {p0}, Lcom/android/phone/EmergencyDialer;->onDestroy()V

    .line 368
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 369
    sget-boolean v0, Landroid/os/Build;->IS_SPRINT:Z

    if-eqz v0, :cond_0

    .line 370
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 371
    const-string/jumbo v1, "android.intent.action.ActionStartEmergencyCallEnd"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 372
    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 374
    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 378
    packed-switch p1, :pswitch_data_0

    .line 390
    invoke-virtual {p0, p1, p2}, Lcom/android/phone/EmergencyDialerActivity;->callOnKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 381
    :pswitch_0
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 385
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->showPlaceCallDialog(Z)V

    .line 387
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 378
    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 409
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f0d00ef

    if-ne v0, v1, :cond_0

    .line 410
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.telephony.action.EMERGENCY_ASSISTANCE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 411
    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->startActivity(Landroid/content/Intent;)V

    .line 414
    :cond_0
    invoke-super {p0, p1}, Lcom/android/phone/EmergencyDialer;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 402
    const v0, 0x7f0d00ef

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mIsEmergencyInfoAvailable:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 403
    invoke-super {p0, p1}, Lcom/android/phone/EmergencyDialer;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onResume()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 346
    sput v3, Lcom/android/phone/EmergencyDialerActivity;->mPrevSeqLength:I

    .line 347
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mService:Lcom/android/emergency/IEmergencyContactsProviderService;

    if-eqz v0, :cond_0

    .line 349
    :try_start_0
    invoke-direct {p0}, Lcom/android/phone/EmergencyDialerActivity;->updateEmergencyContacts()V

    .line 350
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mService:Lcom/android/emergency/IEmergencyContactsProviderService;

    invoke-interface {v0}, Lcom/android/emergency/IEmergencyContactsProviderService;->isEmergencyInfoAvailable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mIsEmergencyInfoAvailable:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :goto_0
    invoke-super {p0}, Lcom/android/phone/EmergencyDialer;->onResume()V

    .line 358
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mEmergencyInfoHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 359
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTranslationY(F)V

    .line 360
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mHandler:Landroid/os/Handler;

    .line 361
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x7d0

    invoke-virtual {v1, v3, v2, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    .line 362
    const-wide/16 v2, 0x7d0

    .line 360
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 363
    return-void

    .line 351
    :catch_0
    move-exception v0

    .line 352
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_0

    .line 355
    :cond_0
    invoke-direct {p0}, Lcom/android/phone/EmergencyDialerActivity;->bindEmergencyContactsProviderService()V

    goto :goto_0
.end method

.method protected onStart()V
    .locals 0

    .prologue
    .line 287
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->callOnStart()V

    .line 288
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 107
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget v1, Lcom/android/phone/EmergencyDialerActivity;->mPrevSeqLength:I

    if-ge v0, v1, :cond_0

    .line 108
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sput v0, Lcom/android/phone/EmergencyDialerActivity;->mPrevSeqLength:I

    .line 109
    return-void

    .line 111
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sput v0, Lcom/android/phone/EmergencyDialerActivity;->mPrevSeqLength:I

    .line 113
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getDTMFToneEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 114
    return-void

    .line 117
    :cond_1
    const-string/jumbo v0, "audio"

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 118
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    .line 119
    if-eqz v0, :cond_2

    .line 120
    if-ne v0, v4, :cond_3

    .line 121
    :cond_2
    return-void

    .line 124
    :cond_3
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    .line 125
    if-lez v0, :cond_4

    .line 126
    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 127
    packed-switch v0, :pswitch_data_0

    .line 165
    :pswitch_0
    invoke-virtual {p0, v3, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    .line 169
    :cond_4
    :goto_0
    return-void

    .line 129
    :pswitch_1
    invoke-virtual {p0, v3, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 132
    :pswitch_2
    invoke-virtual {p0, v4, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 135
    :pswitch_3
    const/4 v0, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 138
    :pswitch_4
    const/4 v0, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 141
    :pswitch_5
    const/4 v0, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 144
    :pswitch_6
    const/4 v0, 0x5

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 147
    :pswitch_7
    const/4 v0, 0x6

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 150
    :pswitch_8
    const/4 v0, 0x7

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 153
    :pswitch_9
    const/16 v0, 0x8

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 156
    :pswitch_a
    const/16 v0, 0x9

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 159
    :pswitch_b
    const/16 v0, 0xa

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 162
    :pswitch_c
    const/16 v0, 0xb

    invoke-virtual {p0, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->playLocalTone(II)V

    goto :goto_0

    .line 127
    :pswitch_data_0
    .packed-switch 0x23
        :pswitch_c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
    .end packed-switch
.end method

.method protected placeCall()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 419
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    .line 422
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mNumberAdapter:Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/telephony/PhoneNumberUtils;->convertToEmergencyNumber(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->setLastNumber(Ljava/lang/String;)V

    .line 424
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->isLocalEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 425
    const-string/jumbo v0, "android.intent.action.CALL_EMERGENCY"

    .line 426
    :goto_0
    invoke-static {}, Lcom/android/phone/EmergencyDialerActivity;->isDBG()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/android/phone/EmergencyDialerActivity;->getLogTag()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "placing call to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isGraphic(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_3

    .line 431
    :cond_1
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/android/phone/EmergencyDialerActivity;->playTone(I)V

    .line 432
    return-void

    .line 425
    :cond_2
    const-string/jumbo v0, "android.intent.action.CALL"

    goto :goto_0

    .line 434
    :cond_3
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 435
    const-string/jumbo v0, "tel"

    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getLastNumber()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v4}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 436
    const/high16 v0, 0x10000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 437
    invoke-virtual {p0, v1}, Lcom/android/phone/EmergencyDialerActivity;->startActivity(Landroid/content/Intent;)V

    .line 438
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 442
    :goto_1
    return-void

    .line 440
    :cond_4
    invoke-super {p0}, Lcom/android/phone/EmergencyDialer;->placeCall()V

    goto :goto_1
.end method

.method playLocalTone(II)V
    .locals 4

    .prologue
    .line 172
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGeneratorLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 173
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGenerator()Landroid/media/ToneGenerator;

    move-result-object v0

    if-nez v0, :cond_0

    .line 174
    sget-object v0, Lcom/android/phone/EmergencyDialerActivity;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "playTone: mToneGenerator == null, tone: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 175
    return-void

    .line 179
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGenerator()Landroid/media/ToneGenerator;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0, p1, v2}, Landroid/media/ToneGenerator;->startTone(II)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    .line 181
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->stopLocalTone()V

    .line 182
    return-void

    .line 172
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public stopLocalTone()V
    .locals 3

    .prologue
    .line 185
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGeneratorLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 186
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGenerator()Landroid/media/ToneGenerator;

    move-result-object v0

    if-nez v0, :cond_0

    .line 187
    sget-object v0, Lcom/android/phone/EmergencyDialerActivity;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "playTone: mToneGenerator == null"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 188
    return-void

    .line 191
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity;->getToneGenerator()Landroid/media/ToneGenerator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->stopTone()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    .line 194
    return-void

    .line 185
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
