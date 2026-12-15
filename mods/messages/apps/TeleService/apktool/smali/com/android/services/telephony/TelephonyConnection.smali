.class abstract Lcom/android/services/telephony/TelephonyConnection;
.super Landroid/telecom/Connection;
.source "TelephonyConnection.java"

# interfaces
.implements Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/TelephonyConnection$1;,
        Lcom/android/services/telephony/TelephonyConnection$2;,
        Lcom/android/services/telephony/TelephonyConnection$3;,
        Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;
    }
.end annotation


# static fields
.field private static final synthetic -com-android-internal-telephony-Call$StateSwitchesValues:[I

.field private static final mLock:Ljava/lang/Object;

.field private static final sExtrasMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mConnectionOverriddenState:Lcom/android/internal/telephony/Call$State;

.field private mConnectionState:Lcom/android/internal/telephony/Call$State;

.field private mDisplayName:Ljava/lang/String;

.field private final mHandler:Landroid/os/Handler;

.field private mHasHighDefAudio:Z

.field private mIsCarrierVideoConferencingSupported:Z

.field private mIsCdmaVoicePrivacyEnabled:Z

.field private mIsConferenceSupported:Z

.field private mIsEmergencyNumber:Z

.field private mIsMultiParty:Z

.field protected final mIsOutgoing:Z

.field private mIsStateOverridden:Z

.field private mIsUsingAssistedDialing:Z

.field private mIsVideoPauseSupported:Z

.field private mIsWifi:Z

.field protected mOriginalConnection:Lcom/android/internal/telephony/Connection;

.field private mOriginalConnectionCapabilities:I

.field private mOriginalConnectionExtras:Landroid/os/Bundle;

.field private final mOriginalConnectionListener:Lcom/android/internal/telephony/Connection$Listener;

.field private mOriginalConnectionState:Lcom/android/internal/telephony/Call$State;

.field private final mPostDialListener:Lcom/android/internal/telephony/Connection$PostDialListener;

.field private mRttTextStream:Landroid/telecom/Connection$RttTextStream;

.field private mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

.field private mSubName:[Ljava/lang/String;

.field private final mTelephonyListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;",
            ">;"
        }
    .end annotation
.end field

.field private mTreatAsEmergencyCall:Z

.field private mWasImsConnection:Z


# direct methods
.method static synthetic -get0(Lcom/android/services/telephony/TelephonyConnection;)Lcom/android/internal/telephony/Call$State;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/services/telephony/TelephonyConnection;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/services/telephony/TelephonyConnection;)Lcom/android/internal/telephony/gsm/SuppServiceNotification;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/services/telephony/TelephonyConnection;)[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mSubName:[Ljava/lang/String;

    return-object v0
.end method

.method private static synthetic -getcom-android-internal-telephony-Call$StateSwitchesValues()[I
    .locals 3

    sget-object v0, Lcom/android/services/telephony/TelephonyConnection;->-com-android-internal-telephony-Call$StateSwitchesValues:[I

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/services/telephony/TelephonyConnection;->-com-android-internal-telephony-Call$StateSwitchesValues:[I

    return-object v0

    :cond_0
    invoke-static {}, Lcom/android/internal/telephony/Call$State;->values()[Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_8

    :goto_0
    :try_start_1
    sget-object v1, Lcom/android/internal/telephony/Call$State;->ALERTING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_7

    :goto_1
    :try_start_2
    sget-object v1, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_6

    :goto_2
    :try_start_3
    sget-object v1, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_5

    :goto_3
    :try_start_4
    sget-object v1, Lcom/android/internal/telephony/Call$State;->DISCONNECTING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :goto_4
    :try_start_5
    sget-object v1, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_3

    :goto_5
    :try_start_6
    sget-object v1, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_2

    :goto_6
    :try_start_7
    sget-object v1, Lcom/android/internal/telephony/Call$State;->INCOMING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_1

    :goto_7
    :try_start_8
    sget-object v1, Lcom/android/internal/telephony/Call$State;->WAITING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_0

    :goto_8
    sput-object v0, Lcom/android/services/telephony/TelephonyConnection;->-com-android-internal-telephony-Call$StateSwitchesValues:[I

    return-object v0

    :catch_0
    move-exception v1

    goto :goto_8

    :catch_1
    move-exception v1

    goto :goto_7

    :catch_2
    move-exception v1

    goto :goto_6

    :catch_3
    move-exception v1

    goto :goto_5

    :catch_4
    move-exception v1

    goto :goto_4

    :catch_5
    move-exception v1

    goto :goto_3

    :catch_6
    move-exception v1

    goto :goto_2

    :catch_7
    move-exception v1

    goto :goto_1

    :catch_8
    move-exception v1

    goto :goto_0
.end method

.method static synthetic -set0(Lcom/android/services/telephony/TelephonyConnection;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mDisplayName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/services/telephony/TelephonyConnection;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    return p1
.end method

.method static synthetic -set2(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/gsm/SuppServiceNotification;)Lcom/android/internal/telephony/gsm/SuppServiceNotification;
    .locals 0

    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    return-object p1
.end method

.method static synthetic -set3(Lcom/android/services/telephony/TelephonyConnection;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mWasImsConnection:Z

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/services/telephony/TelephonyConnection;)Lcom/android/internal/telephony/Connection;
    .locals 1

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->getForegroundConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/gsm/SuppServiceNotification;I)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/TelephonyConnection;->getSuppSvcNotificationText(Lcom/android/internal/telephony/gsm/SuppServiceNotification;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap10(Lcom/android/services/telephony/TelephonyConnection;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnection;->setCdmaVoicePrivacy(Z)V

    return-void
.end method

.method static synthetic -wrap11(Lcom/android/services/telephony/TelephonyConnection;Ljava/util/List;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/android/services/telephony/TelephonyConnection;->updateConferenceParticipants(Ljava/util/List;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->handleConferenceMergeFailed()V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/services/telephony/TelephonyConnection;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnection;->handleMultipartyStateChange(Z)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->notifyConferenceMergeFailed()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->notifyConferenceStarted()V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->refreshConferenceSupported()V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->refreshDisableAddCall()V

    return-void
.end method

.method static synthetic -wrap8(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->refreshHoldSupported()V

    return-void
.end method

.method static synthetic -wrap9(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->setActiveInternal()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 93
    invoke-static {}, Lcom/android/services/telephony/TelephonyConnection;->createExtrasMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/services/telephony/TelephonyConnection;->sExtrasMap:Ljava/util/Map;

    .line 109
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/services/telephony/TelephonyConnection;->mLock:Ljava/lang/Object;

    .line 79
    return-void
.end method

.method protected constructor <init>(Lcom/android/internal/telephony/Connection;Ljava/lang/String;Z)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 765
    invoke-direct {p0}, Landroid/telecom/Connection;-><init>()V

    .line 106
    iput-object v4, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    .line 107
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string/jumbo v1, "SIM1"

    aput-object v1, v0, v3

    const-string/jumbo v1, "SIM2"

    aput-object v1, v0, v5

    const-string/jumbo v1, "SIM3"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mSubName:[Ljava/lang/String;

    .line 110
    iput-boolean v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsEmergencyNumber:Z

    .line 112
    new-instance v0, Lcom/android/services/telephony/TelephonyConnection$1;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnection$1;-><init>(Lcom/android/services/telephony/TelephonyConnection;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    .line 496
    new-instance v0, Lcom/android/services/telephony/TelephonyConnection$2;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnection$2;-><init>(Lcom/android/services/telephony/TelephonyConnection;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mPostDialListener:Lcom/android/internal/telephony/Connection$PostDialListener;

    .line 518
    new-instance v0, Lcom/android/services/telephony/TelephonyConnection$3;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnection$3;-><init>(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 517
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionListener:Lcom/android/internal/telephony/Connection$Listener;

    .line 685
    sget-object v0, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    .line 686
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    .line 687
    iput-boolean v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsStateOverridden:Z

    .line 688
    sget-object v0, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionState:Lcom/android/internal/telephony/Call$State;

    .line 689
    sget-object v0, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionOverriddenState:Lcom/android/internal/telephony/Call$State;

    .line 690
    iput-object v4, p0, Lcom/android/services/telephony/TelephonyConnection;->mRttTextStream:Landroid/telecom/Connection$RttTextStream;

    .line 697
    iput-boolean v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    .line 763
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x8

    const v2, 0x3f666666    # 0.9f

    invoke-direct {v0, v1, v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    .line 762
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    .line 767
    iput-boolean p3, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsOutgoing:Z

    .line 768
    invoke-virtual {p0, p2}, Lcom/android/services/telephony/TelephonyConnection;->setTelecomCallId(Ljava/lang/String;)V

    .line 769
    if-eqz p1, :cond_0

    .line 770
    invoke-virtual {p0, p1}, Lcom/android/services/telephony/TelephonyConnection;->setOriginalConnection(Lcom/android/internal/telephony/Connection;)V

    .line 772
    :cond_0
    return-void
.end method

.method private applyAddParticipantCapabilities(I)I
    .locals 2

    .prologue
    const/high16 v1, 0x2000000

    .line 1923
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isAddParticipantCapable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1925
    const/4 v0, 0x1

    .line 1924
    invoke-direct {p0, p1, v1, v0}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1931
    :goto_0
    return v0

    .line 1928
    :cond_0
    const/4 v0, 0x0

    .line 1927
    invoke-direct {p0, p1, v1, v0}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    goto :goto_0
.end method

.method private applyConferenceTerminationCapabilities(I)I
    .locals 1

    .prologue
    .line 1907
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mWasImsConnection:Z

    if-nez v0, :cond_0

    .line 1908
    or-int/lit16 v0, p1, 0x2000

    .line 1909
    or-int/lit16 p1, v0, 0x1000

    .line 1912
    :cond_0
    return p1
.end method

.method private static areBundlesEqual(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1621
    if-eqz p0, :cond_0

    if-nez p1, :cond_2

    .line 1622
    :cond_0
    if-ne p0, p1, :cond_1

    move v0, v1

    :goto_0
    return v0

    :cond_1
    move v0, v2

    goto :goto_0

    .line 1625
    :cond_2
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v3

    if-eq v0, v3, :cond_3

    .line 1626
    return v2

    .line 1629
    :cond_3
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1630
    if-eqz v0, :cond_4

    .line 1631
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1632
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1633
    invoke-static {v4, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1634
    return v2

    .line 1638
    :cond_5
    return v1
.end method

.method private canHoldImsCalls()Z
    .locals 2

    .prologue
    .line 1387
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1389
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->doesDeviceRespectHoldCarrierConfig()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_2

    .line 1391
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->shouldAllowHoldingVideoCall()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1392
    :cond_1
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoState()I

    move-result v0

    invoke-static {v0}, Landroid/telecom/VideoProfile;->isVideo(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1389
    :goto_0
    return v0

    .line 1390
    :cond_2
    const-string/jumbo v1, "allow_hold_in_ims_call"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1389
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1391
    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private changeBitmask(IIZ)I
    .locals 1

    .prologue
    .line 2134
    if-eqz p3, :cond_0

    .line 2135
    or-int v0, p1, p2

    return v0

    .line 2137
    :cond_0
    not-int v0, p2

    and-int/2addr v0, p1

    return v0
.end method

.method private static createExtrasMap()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2305
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2306
    const-string/jumbo v1, "ChildNum"

    .line 2307
    const-string/jumbo v2, "android.telecom.extra.CHILD_ADDRESS"

    .line 2306
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2308
    const-string/jumbo v1, "DisplayText"

    .line 2309
    const-string/jumbo v2, "android.telecom.extra.CALL_SUBJECT"

    .line 2308
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2310
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private doesDeviceRespectHoldCarrierConfig()Z
    .locals 2

    .prologue
    .line 1412
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1413
    if-nez v0, :cond_0

    .line 1414
    const/4 v0, 0x1

    return v0

    .line 1416
    :cond_0
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1417
    const v1, 0x112003a

    .line 1416
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0
.end method

.method private filterCnapName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 1260
    if-nez p1, :cond_0

    .line 1261
    return-object v0

    .line 1263
    :cond_0
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 1265
    if-eqz v1, :cond_1

    .line 1267
    const-string/jumbo v0, "filtered_cnap_names_string_array"

    .line 1266
    invoke-virtual {v1, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1269
    :cond_1
    if-eqz v0, :cond_2

    .line 1270
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 1272
    new-instance v1, Lcom/android/services/telephony/-$Lambda$ZgzB1HZ6OPvL3dFy4NqHgn3You4;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, Lcom/android/services/telephony/-$Lambda$ZgzB1HZ6OPvL3dFy4NqHgn3You4;-><init>(BLjava/lang/Object;)V

    .line 1270
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    .line 1274
    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 1275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "filterCnapName: Filtered CNAP Name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1276
    const-string/jumbo v0, ""

    return-object v0

    .line 1279
    :cond_2
    return-object p1
.end method

.method private final fireOnOriginalConnectionConfigured()V
    .locals 2

    .prologue
    .line 2204
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    .line 2205
    invoke-virtual {v0, p0}, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;->onOriginalConnectionConfigured(Lcom/android/services/telephony/TelephonyConnection;)V

    goto :goto_0

    .line 2207
    :cond_0
    return-void
.end method

.method private final fireOnOriginalConnectionRetryDial(Z)V
    .locals 2

    .prologue
    .line 2210
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    .line 2211
    invoke-virtual {v0, p0, p1}, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;->onOriginalConnectionRetry(Lcom/android/services/telephony/TelephonyConnection;Z)V

    goto :goto_0

    .line 2213
    :cond_0
    return-void
.end method

.method private final fireResetDisconnectCause()V
    .locals 2

    .prologue
    .line 2216
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    .line 2217
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;->onCallDisconnectResetDisconnectCause()V

    goto :goto_0

    .line 2219
    :cond_0
    return-void
.end method

.method private static getAddressFromNumber(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 2119
    if-nez p0, :cond_0

    .line 2120
    const-string/jumbo p0, ""

    .line 2122
    :cond_0
    const-string/jumbo v0, "tel"

    invoke-static {v0, p0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method private getCarrierConfig()Landroid/os/PersistableBundle;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1396
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1397
    if-nez v0, :cond_0

    .line 1398
    return-object v1

    .line 1400
    :cond_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method private getForegroundConnection()Lcom/android/internal/telephony/Connection;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1528
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1529
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getEarliestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    return-object v0

    .line 1531
    :cond_0
    return-object v1
.end method

.method private getMoSsNotificationText(II)Ljava/lang/String;
    .locals 3

    .prologue
    .line 415
    const-string/jumbo v0, ""

    .line 416
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 417
    packed-switch p1, :pswitch_data_0

    .line 471
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Received unsupported MO SS Notification :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 472
    const-string/jumbo v2, " "

    .line 471
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 475
    :goto_0
    return-object v0

    .line 421
    :pswitch_0
    const v0, 0x7f0b0463

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 427
    :pswitch_1
    const v0, 0x7f0b0464

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 433
    :pswitch_2
    const v0, 0x7f0b0465

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 439
    :pswitch_3
    const v0, 0x7f0b0466

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 445
    :pswitch_4
    const v0, 0x7f0b0467

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 450
    :pswitch_5
    const v0, 0x7f0b0468

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 456
    :pswitch_6
    const v0, 0x7f0b0469

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 461
    :pswitch_7
    const v0, 0x7f0b046a

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 467
    :pswitch_8
    const v0, 0x7f0b046b

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 417
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method private getMtSsNotificationText(II)Ljava/lang/String;
    .locals 3

    .prologue
    .line 337
    const-string/jumbo v0, ""

    .line 338
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 339
    packed-switch p1, :pswitch_data_0

    .line 407
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Received unsupported MT SS Notification :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 408
    const-string/jumbo v2, " "

    .line 407
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 411
    :goto_0
    return-object v0

    .line 343
    :pswitch_0
    const v0, 0x7f0b046d

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 349
    :pswitch_1
    const v0, 0x7f0b0467

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 355
    :pswitch_2
    const v0, 0x7f0b046e

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 361
    :pswitch_3
    const v0, 0x7f0b046f

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 367
    :pswitch_4
    const v0, 0x7f0b0470

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 373
    :pswitch_5
    const v0, 0x7f0b0471

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 379
    :pswitch_6
    const v0, 0x7f0b0472

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 385
    :pswitch_7
    const v0, 0x7f0b0473

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 391
    :pswitch_8
    const v0, 0x7f0b0474

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 397
    :pswitch_9
    const v0, 0x7f0b0475

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 403
    :pswitch_a
    const v0, 0x7f0b046c

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 339
    :pswitch_data_0
    .packed-switch 0x0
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

.method private getSuppSvcNotificationText(Lcom/android/internal/telephony/gsm/SuppServiceNotification;I)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 314
    const-string/jumbo v0, ""

    .line 315
    if-eqz p1, :cond_0

    .line 316
    iget v1, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->notificationType:I

    packed-switch v1, :pswitch_data_0

    .line 328
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Received invalid Notification Type :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 329
    iget v2, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->notificationType:I

    .line 328
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 333
    :cond_0
    :goto_0
    return-object v0

    .line 319
    :pswitch_0
    iget v0, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->code:I

    invoke-direct {p0, v0, p2}, Lcom/android/services/telephony/TelephonyConnection;->getMoSsNotificationText(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 324
    :pswitch_1
    iget v0, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->code:I

    invoke-direct {p0, v0, p2}, Lcom/android/services/telephony/TelephonyConnection;->getMtSsNotificationText(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 316
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private handleConferenceMergeFailed()V
    .locals 2

    .prologue
    .line 1772
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1773
    return-void
.end method

.method private handleMultipartyStateChange(Z)V
    .locals 4

    .prologue
    .line 1789
    const-string/jumbo v1, "Update multiparty state to %s"

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    if-eqz p1, :cond_0

    const-string/jumbo v0, "Y"

    :goto_0
    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1790
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1791
    return-void

    .line 1789
    :cond_0
    const-string/jumbo v0, "N"

    goto :goto_0
.end method

.method private hasHighDefAudioProperty()Z
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 1357
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHasHighDefAudio:Z

    if-nez v0, :cond_0

    .line 1358
    return v1

    .line 1361
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoState()I

    move-result v0

    invoke-static {v0}, Landroid/telecom/VideoProfile;->isVideo(I)Z

    move-result v4

    .line 1363
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v5

    .line 1365
    if-eqz v5, :cond_1

    const-string/jumbo v0, "wifi_calls_can_be_hd_audio"

    invoke-virtual {v5, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    move v3, v0

    .line 1367
    :goto_0
    if-eqz v5, :cond_2

    const-string/jumbo v0, "video_calls_can_be_hd_audio"

    invoke-virtual {v5, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    move v2, v0

    .line 1369
    :goto_1
    if-eqz v5, :cond_3

    const-string/jumbo v0, "display_hd_audio_property_bool"

    invoke-virtual {v5, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1371
    :goto_2
    if-nez v0, :cond_4

    .line 1372
    return v1

    :cond_1
    move v3, v1

    .line 1365
    goto :goto_0

    :cond_2
    move v2, v1

    .line 1367
    goto :goto_1

    :cond_3
    move v0, v1

    .line 1369
    goto :goto_2

    .line 1375
    :cond_4
    if-eqz v4, :cond_5

    xor-int/lit8 v0, v2, 0x1

    if-eqz v0, :cond_5

    .line 1376
    return v1

    .line 1379
    :cond_5
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    if-eqz v0, :cond_6

    xor-int/lit8 v0, v3, 0x1

    if-eqz v0, :cond_6

    .line 1380
    return v1

    .line 1383
    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method private hasMultipleTopLevelCalls()Z
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 1512
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 1513
    if-eqz v3, :cond_4

    .line 1514
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->isIdle()Z

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    .line 1517
    :goto_0
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Call;->isIdle()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1518
    add-int/lit8 v0, v0, 0x1

    .line 1520
    :cond_0
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Call;->isIdle()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1521
    add-int/lit8 v0, v0, 0x1

    .line 1524
    :cond_1
    :goto_1
    if-le v0, v1, :cond_2

    :goto_2
    return v1

    :cond_2
    move v1, v2

    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_1
.end method

.method private isAddParticipantCapable()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1935
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1936
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_3

    .line 1937
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsEmergencyNumber:Z

    xor-int/lit8 v0, v0, 0x1

    .line 1935
    if-eqz v0, :cond_3

    .line 1937
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    sget-object v3, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-eq v0, v3, :cond_1

    .line 1938
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    sget-object v3, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v3, :cond_2

    move v0, v1

    .line 1944
    :goto_0
    if-eqz v0, :cond_0

    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v3, :cond_0

    iget-boolean v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_0

    .line 1945
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    .line 1946
    const-string/jumbo v3, "ConfSupportInd"

    .line 1945
    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1948
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "isAddParticipantCapable: isCapable = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1949
    return v0

    :cond_1
    move v0, v1

    .line 1937
    goto :goto_0

    :cond_2
    move v0, v2

    .line 1938
    goto :goto_0

    :cond_3
    move v0, v2

    .line 1935
    goto :goto_0
.end method

.method private isExternalConnection()Z
    .locals 2

    .prologue
    const/16 v1, 0x10

    .line 1847
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1848
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    .line 1847
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isPullable()Z
    .locals 2

    .prologue
    .line 1871
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1872
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    .line 1871
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isRtt()Z
    .locals 2

    .prologue
    .line 1856
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_0

    .line 1857
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 1858
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    instance-of v0, v0, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 1856
    if-eqz v0, :cond_0

    .line 1859
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isRttEnabledForCall()Z

    move-result v0

    .line 1856
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isValidRingingCall()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1552
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1553
    const-string/jumbo v0, "isValidRingingCall, phone is null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1554
    return v2

    .line 1557
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 1558
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1559
    const-string/jumbo v0, "isValidRingingCall, ringing call is not in ringing state"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1560
    return v2

    .line 1563
    :cond_1
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getEarliestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eq v0, v1, :cond_2

    .line 1564
    const-string/jumbo v0, "isValidRingingCall, ringing call connection does not match"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1565
    return v2

    .line 1568
    :cond_2
    const-string/jumbo v0, "isValidRingingCall, returning true"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1569
    const/4 v0, 0x1

    return v0
.end method

.method private isVideoCapable()Z
    .locals 2

    .prologue
    .line 1833
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1834
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    .line 1835
    const/16 v1, 0x8

    .line 1834
    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    .line 1833
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic lambda$-com_android_services_telephony_TelephonyConnection_54489(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 1272
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private refreshConferenceSupported()V
    .locals 13

    .prologue
    const/4 v12, 0x5

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 2237
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoState()I

    move-result v0

    invoke-static {v0}, Landroid/telecom/VideoProfile;->isVideo(I)Z

    move-result v6

    .line 2238
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 2239
    if-nez v1, :cond_1

    .line 2240
    const-string/jumbo v0, "refreshConferenceSupported = false; phone is null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2241
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isConferenceSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2242
    invoke-virtual {p0, v2}, Lcom/android/services/telephony/TelephonyConnection;->setConferenceSupported(Z)V

    .line 2243
    invoke-virtual {p0, v2}, Lcom/android/services/telephony/TelephonyConnection;->notifyConferenceSupportedChanged(Z)V

    .line 2245
    :cond_0
    return-void

    .line 2248
    :cond_1
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v12, :cond_3

    move v5, v3

    .line 2250
    :goto_0
    if-eqz v5, :cond_a

    move-object v0, v1

    .line 2251
    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 2252
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    invoke-static {v0, v4}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v0

    move v4, v0

    .line 2254
    :goto_1
    if-eqz v5, :cond_4

    .line 2255
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 2254
    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 2258
    :goto_2
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 2257
    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->getInstance(Landroid/content/Context;)Lcom/android/services/telephony/TelecomAccountRegistry;

    move-result-object v1

    .line 2259
    invoke-virtual {v1, v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->isMergeCallSupported(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v7

    .line 2261
    invoke-virtual {v1, v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->isMergeImsCallSupported(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v8

    .line 2263
    invoke-virtual {v1, v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->isVideoConferencingSupported(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCarrierVideoConferencingSupported:Z

    .line 2265
    invoke-virtual {v1, v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->isMergeOfWifiCallsAllowedWhenVoWifiOff(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v0

    .line 2268
    const-string/jumbo v1, "refreshConferenceSupported : isConfSupp=%b, isImsConfSupp=%b, isVidConfSupp=%b, isMergeOfWifiAllowed=%b, isWifi=%b, isVoWifiEnabled=%b"

    const/4 v9, 0x6

    new-array v9, v9, [Ljava/lang/Object;

    .line 2271
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v9, v2

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v9, v3

    .line 2272
    iget-boolean v10, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCarrierVideoConferencingSupported:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v9, v11

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v11, 0x3

    aput-object v10, v9, v11

    .line 2273
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isWifi()Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v11, 0x4

    aput-object v10, v9, v11

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v9, v12

    .line 2268
    invoke-static {p0, v1, v9}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2275
    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mTreatAsEmergencyCall:Z

    if-eqz v1, :cond_5

    .line 2277
    const-string/jumbo v0, "refreshConferenceSupported = false; emergency call"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v2

    .line 2292
    :goto_3
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isConferenceSupported()Z

    move-result v1

    if-eq v0, v1, :cond_2

    .line 2293
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setConferenceSupported(Z)V

    .line 2294
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->notifyConferenceSupportedChanged(Z)V

    .line 2296
    :cond_2
    return-void

    :cond_3
    move v5, v2

    .line 2248
    goto/16 :goto_0

    .line 2256
    :cond_4
    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    goto :goto_2

    .line 2278
    :cond_5
    if-eqz v7, :cond_6

    if-eqz v5, :cond_7

    xor-int/lit8 v1, v8, 0x1

    if-eqz v1, :cond_7

    .line 2280
    :cond_6
    const-string/jumbo v0, "refreshConferenceSupported = false; carrier doesn\'t support conf."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v2

    goto :goto_3

    .line 2281
    :cond_7
    if-eqz v6, :cond_8

    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCarrierVideoConferencingSupported:Z

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_8

    .line 2283
    const-string/jumbo v0, "refreshConferenceSupported = false; video conf not supported."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v2

    goto :goto_3

    .line 2284
    :cond_8
    if-nez v0, :cond_9

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isWifi()Z

    move-result v0

    if-eqz v0, :cond_9

    xor-int/lit8 v0, v4, 0x1

    if-eqz v0, :cond_9

    .line 2287
    const-string/jumbo v0, "refreshConferenceSupported = false; can\'t merge wifi calls when voWifi off."

    .line 2286
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v2

    goto :goto_3

    .line 2289
    :cond_9
    const-string/jumbo v0, "refreshConferenceSupported = true."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v3

    goto :goto_3

    :cond_a
    move v4, v2

    goto/16 :goto_1
.end method

.method private refreshDisableAddCall()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 1304
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->shouldSetDisableAddCallExtra()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1305
    const-string/jumbo v0, "android.telecom.extra.DISABLE_ADD_CALL"

    invoke-virtual {p0, v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->putExtra(Ljava/lang/String;Z)V

    .line 1309
    :goto_0
    return-void

    .line 1307
    :cond_0
    new-array v0, v1, [Ljava/lang/String;

    const-string/jumbo v1, "android.telecom.extra.DISABLE_ADD_CALL"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->removeExtras([Ljava/lang/String;)V

    goto :goto_0
.end method

.method private refreshHoldSupported()V
    .locals 3

    .prologue
    .line 1292
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1293
    const-string/jumbo v0, "refreshHoldSupported org conn is null"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1294
    return-void

    .line 1297
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->shouldAllowHoldingVideoCall()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->canHoldImsCalls()Z

    move-result v0

    .line 1298
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v1

    .line 1297
    if-eq v0, v1, :cond_1

    .line 1299
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionCapabilities()V

    .line 1301
    :cond_1
    return-void
.end method

.method private setActiveInternal()V
    .locals 4

    .prologue
    const/4 v3, 0x4

    .line 1794
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 1795
    const-string/jumbo v0, "Should not be called if this is already ACTIVE"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1796
    return-void

    .line 1805
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionService()Landroid/telecom/ConnectionService;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1806
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionService()Landroid/telecom/ConnectionService;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/ConnectionService;->getAllConnections()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 1807
    if-eq v0, p0, :cond_1

    instance-of v2, v0, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v2, :cond_1

    .line 1808
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 1809
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v2

    if-ne v2, v3, :cond_1

    .line 1810
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->updateState()V

    goto :goto_0

    .line 1815
    :cond_2
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->setActive()V

    .line 1816
    return-void
.end method

.method private setCdmaVoicePrivacy(Z)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1879
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCdmaVoicePrivacyEnabled:Z

    if-eq v0, p1, :cond_1

    .line 1880
    sget-boolean v0, Landroid/os/Build;->IS_SPRINT:Z

    if-eqz v0, :cond_0

    .line 1881
    if-eqz p1, :cond_2

    .line 1882
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1883
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0525

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1882
    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1890
    :cond_0
    :goto_0
    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCdmaVoicePrivacyEnabled:Z

    .line 1891
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 1893
    :cond_1
    return-void

    .line 1886
    :cond_2
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1887
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0526

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1886
    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private setTechnologyTypeExtra()V
    .locals 2

    .prologue
    .line 1286
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1287
    const-string/jumbo v0, "android.telecom.extra.CALL_TECHNOLOGY_TYPE"

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->putExtra(Ljava/lang/String;I)V

    .line 1289
    :cond_0
    return-void
.end method

.method private shouldSetDisableAddCallExtra()Z
    .locals 7

    .prologue
    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1312
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1313
    return v2

    .line 1316
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->shouldAllowAddCallDuringVideoCall()Z

    move-result v0

    .line 1317
    if-eqz v0, :cond_1

    .line 1318
    return v2

    .line 1320
    :cond_1
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 1321
    if-nez v1, :cond_2

    .line 1322
    return v2

    .line 1327
    :cond_2
    instance-of v0, v1, Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v0, :cond_9

    move-object v0, v1

    .line 1328
    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1330
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 1331
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 1332
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getForegroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    .line 1340
    :goto_0
    if-eqz v0, :cond_8

    .line 1341
    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->isVideoCall()Z

    move-result v3

    .line 1342
    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->wasVideoCall()Z

    move-result v0

    .line 1345
    :goto_1
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v4, v1}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v1

    move v6, v1

    move v1, v0

    move v0, v6

    .line 1348
    :goto_2
    if-eqz v3, :cond_6

    .line 1349
    return v5

    .line 1333
    :cond_3
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1334
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1335
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getBackgroundCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    goto :goto_0

    .line 1336
    :cond_4
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getRingingCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 1337
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getRingingCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 1338
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getRingingCall()Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    goto :goto_0

    :cond_5
    move-object v0, v3

    .line 1337
    goto :goto_0

    .line 1350
    :cond_6
    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    if-eqz v1, :cond_7

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_7

    .line 1351
    return v5

    .line 1353
    :cond_7
    return v2

    :cond_8
    move v0, v2

    move v3, v2

    goto :goto_1

    :cond_9
    move v0, v2

    move v1, v2

    move v3, v2

    goto :goto_2
.end method

.method private updateMultiparty()V
    .locals 2

    .prologue
    .line 1753
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1754
    return-void

    .line 1757
    :cond_0
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v1

    if-eq v0, v1, :cond_1

    .line 1758
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    .line 1760
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    if-eqz v0, :cond_1

    .line 1761
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->notifyConferenceStarted()V

    .line 1764
    :cond_1
    return-void
.end method

.method private updateStatusHints()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 2142
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isValidRingingCall()Z

    move-result v0

    .line 2143
    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    if-eqz v1, :cond_3

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_3

    .line 2144
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 2145
    if-eqz v0, :cond_2

    .line 2146
    const v0, 0x7f0b04e9

    .line 2148
    :goto_0
    const-string/jumbo v1, ""

    .line 2149
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    .line 2150
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 2151
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v2

    .line 2153
    if-eqz v2, :cond_1

    .line 2154
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2159
    :cond_1
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2160
    new-instance v3, Landroid/telecom/StatusHints;

    .line 2161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2163
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 2164
    const v2, 0x7f020083

    .line 2162
    invoke-static {v1, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    .line 2160
    invoke-direct {v3, v0, v1, v5}, Landroid/telecom/StatusHints;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Landroid/os/Bundle;)V

    invoke-virtual {p0, v3}, Lcom/android/services/telephony/TelephonyConnection;->setStatusHints(Landroid/telecom/StatusHints;)V

    .line 2169
    :goto_1
    return-void

    .line 2147
    :cond_2
    const v0, 0x7f0b04ea

    goto :goto_0

    .line 2167
    :cond_3
    invoke-virtual {p0, v5}, Lcom/android/services/telephony/TelephonyConnection;->setStatusHints(Landroid/telecom/StatusHints;)V

    goto :goto_1
.end method


# virtual methods
.method public final addTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;
    .locals 1

    .prologue
    .line 2177
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2180
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_0

    .line 2181
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->fireOnOriginalConnectionConfigured()V

    .line 2183
    :cond_0
    return-object p0
.end method

.method public applyOriginalConnectionCapabilities(I)I
    .locals 3

    .prologue
    .line 1977
    iget v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    .line 1978
    const/4 v1, 0x3

    .line 1977
    invoke-static {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v0

    .line 1981
    xor-int/lit8 v0, v0, 0x1

    const/high16 v1, 0x800000

    .line 1980
    invoke-direct {p0, p1, v1, v0}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1984
    iget v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v1

    .line 1983
    const/16 v2, 0xc00

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1987
    iget v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v1

    .line 1986
    const/16 v2, 0x300

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1990
    iget v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    const/16 v2, 0x40

    invoke-static {v1, v2}, Lcom/android/services/telephony/TelephonyConnection;->can(II)Z

    move-result v1

    .line 1989
    const/high16 v2, 0x4000000

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1992
    return v0
.end method

.method protected buildConnectionCapabilities()I
    .locals 3

    .prologue
    .line 1044
    const/4 v0, 0x0

    .line 1045
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isIncoming()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1046
    const/high16 v0, 0x40000

    .line 1048
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->shouldTreatAsEmergencyCall()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->canHoldImsCalls()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1049
    or-int/lit8 v0, v0, 0x2

    .line 1050
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2

    .line 1051
    :cond_1
    or-int/lit8 v0, v0, 0x1

    .line 1055
    :cond_2
    return v0
.end method

.method protected buildConnectionProperties()I
    .locals 2

    .prologue
    .line 1075
    const/4 v0, 0x0

    .line 1079
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 1080
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1081
    const/4 v0, 0x1

    .line 1084
    :cond_0
    return v0
.end method

.method clearOriginalConnection()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1433
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_1

    .line 1434
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1435
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForPreciseCallStateChanged(Landroid/os/Handler;)V

    .line 1436
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForRingbackTone(Landroid/os/Handler;)V

    .line 1437
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForHandoverStateChanged(Landroid/os/Handler;)V

    .line 1438
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForDisconnect(Landroid/os/Handler;)V

    .line 1439
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForSuppServiceNotification(Landroid/os/Handler;)V

    .line 1440
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForOnHoldTone(Landroid/os/Handler;)V

    .line 1441
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForInCallVoicePrivacyOn(Landroid/os/Handler;)V

    .line 1442
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForInCallVoicePrivacyOff(Landroid/os/Handler;)V

    .line 1444
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mPostDialListener:Lcom/android/internal/telephony/Connection$PostDialListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Connection;->removePostDialListener(Lcom/android/internal/telephony/Connection$PostDialListener;)V

    .line 1445
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionListener:Lcom/android/internal/telephony/Connection$Listener;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Connection;->removeListener(Lcom/android/internal/telephony/Connection$Listener;)V

    .line 1446
    iput-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    .line 1448
    :cond_1
    return-void
.end method

.method public abstract cloneConnection()Lcom/android/services/telephony/TelephonyConnection;
.end method

.method protected close()V
    .locals 2

    .prologue
    .line 1819
    const-string/jumbo v0, "close"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1820
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1821
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->destroy()V

    .line 1822
    return-void
.end method

.method protected getCall()Lcom/android/internal/telephony/Call;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1496
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_0

    .line 1497
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    return-object v0

    .line 1499
    :cond_0
    return-object v1
.end method

.method public getConferenceParticipants()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Landroid/telecom/ConferenceParticipant;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 1539
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1540
    const-string/jumbo v0, "Null mOriginalConnection, cannot get conf participants."

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1541
    return-object v2

    .line 1543
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getConferenceParticipants()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method getOriginalConnection()Lcom/android/internal/telephony/Connection;
    .locals 1

    .prologue
    .line 1492
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    return-object v0
.end method

.method getPhone()Lcom/android/internal/telephony/Phone;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1503
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 1504
    if-eqz v0, :cond_0

    .line 1505
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0

    .line 1507
    :cond_0
    return-object v1
.end method

.method public getRttTextStream()Landroid/telecom/Connection$RttTextStream;
    .locals 1

    .prologue
    .line 2051
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mRttTextStream:Landroid/telecom/Connection$RttTextStream;

    return-object v0
.end method

.method public getVideoPauseSupported()Z
    .locals 1

    .prologue
    .line 2069
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsVideoPauseSupported:Z

    return v0
.end method

.method protected handleExitedEcmMode()V
    .locals 0

    .prologue
    .line 2225
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 2226
    return-void
.end method

.method public handleRttUpgradeResponse(Landroid/telecom/Connection$RttTextStream;)V
    .locals 2

    .prologue
    .line 936
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v0

    if-nez v0, :cond_0

    .line 937
    const-string/jumbo v0, "handleRttUpgradeResponse - not in IMS, so RTT cannot be enabled."

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 938
    return-void

    .line 940
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 941
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->sendRttModifyResponse(Landroid/telecom/Connection$RttTextStream;)V

    .line 942
    return-void
.end method

.method protected hangup(I)V
    .locals 4

    .prologue
    .line 1451
    sget-object v1, Lcom/android/services/telephony/TelephonyConnection;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1452
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 1457
    :try_start_1
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isValidRingingCall()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1458
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 1459
    if-eqz v0, :cond_0

    .line 1460
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hangup()V
    :try_end_1
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit v1

    .line 1489
    return-void

    .line 1462
    :cond_0
    :try_start_2
    const-string/jumbo v0, "Attempting to hangup a connection without backing call."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1471
    :catch_0
    move-exception v0

    .line 1472
    :try_start_3
    const-string/jumbo v2, "Call to Connection.hangup failed with exception"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v3}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 1451
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 1469
    :cond_1
    :try_start_4
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->hangup()V
    :try_end_4
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 1475
    :cond_2
    :try_start_5
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_3

    .line 1476
    const-string/jumbo v0, "hangup called on an already disconnected call!"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1477
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->close()V

    goto :goto_0

    .line 1484
    :cond_3
    const-string/jumbo v0, "Local Disconnect before connection established."

    .line 1483
    const/4 v2, 0x3

    .line 1482
    invoke-static {v2, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1485
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0
.end method

.method public isCarrierVideoConferencingSupported()Z
    .locals 1

    .prologue
    .line 482
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCarrierVideoConferencingSupported:Z

    return v0
.end method

.method public isConferenceSupported()Z
    .locals 1

    .prologue
    .line 2085
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsConferenceSupported:Z

    return v0
.end method

.method protected isImsConnection()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 2094
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    .line 2095
    if-eqz v1, :cond_0

    .line 2096
    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    .line 2095
    :cond_0
    return v0
.end method

.method isOutgoingCall()Z
    .locals 1

    .prologue
    .line 2017
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsOutgoing:Z

    return v0
.end method

.method isWifi()Z
    .locals 1

    .prologue
    .line 2010
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    return v0
.end method

.method public onAbort()V
    .locals 2

    .prologue
    .line 833
    const-string/jumbo v0, "onAbort"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 834
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->hangup(I)V

    .line 835
    return-void
.end method

.method public onAnswer(I)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 849
    const-string/jumbo v0, "onAnswer"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 850
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isValidRingingCall()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 852
    :try_start_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Phone;->acceptCall(I)V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 857
    :cond_0
    :goto_0
    return-void

    .line 853
    :catch_0
    move-exception v0

    .line 854
    const-string/jumbo v1, "Failed to accept call."

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onAnswerWithRtt()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 861
    const-string/jumbo v0, "onAnswerWithRtt"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 862
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isValidRingingCall()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 864
    :try_start_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->acceptCallWithRtt()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 869
    :cond_0
    :goto_0
    return-void

    .line 865
    :catch_0
    move-exception v0

    .line 866
    const-string/jumbo v1, "Failed to accept call."

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onCallAudioStateChanged(Landroid/telecom/CallAudioState;)V
    .locals 1

    .prologue
    .line 784
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 785
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->setEchoSuppressionEnabled()V

    .line 787
    :cond_0
    return-void
.end method

.method public onConnectionRemoved(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 2

    .prologue
    .line 910
    if-eq p1, p0, :cond_0

    .line 911
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 913
    :cond_0
    return-void
.end method

.method public onDisconnect()V
    .locals 2

    .prologue
    .line 797
    const-string/jumbo v0, "onDisconnect"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 798
    invoke-static {}, Landroid/telephony/PhoneNumberUtils;->resetCountryDetectorInfo()V

    .line 799
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->hangup(I)V

    .line 800
    return-void
.end method

.method public onDisconnectConferenceParticipant(Landroid/net/Uri;)V
    .locals 3

    .prologue
    .line 810
    const-string/jumbo v0, "onDisconnectConferenceParticipant %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 812
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 813
    return-void

    .line 816
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Connection;->onDisconnectConferenceParticipant(Landroid/net/Uri;)V

    .line 817
    return-void
.end method

.method public onHold()V
    .locals 0

    .prologue
    .line 839
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->performHold()V

    .line 840
    return-void
.end method

.method public onPostDialContinue(Z)V
    .locals 2

    .prologue
    .line 882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onPostDialContinue, proceed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 883
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_0

    .line 884
    if-eqz p1, :cond_1

    .line 885
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->proceedAfterWaitChar()V

    .line 890
    :cond_0
    :goto_0
    return-void

    .line 887
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->cancelPostDial()V

    goto :goto_0
.end method

.method public onPullExternalCall()V
    .locals 2

    .prologue
    .line 897
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionProperties()I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    .line 898
    const/16 v1, 0x10

    .line 897
    if-eq v0, v1, :cond_0

    .line 899
    const-string/jumbo v0, "onPullExternalCall - cannot pull non-external call"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 900
    return-void

    .line 903
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_1

    .line 904
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->pullExternalCall()V

    .line 906
    :cond_1
    return-void
.end method

.method public onReject()V
    .locals 2

    .prologue
    .line 873
    const-string/jumbo v0, "onReject"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 874
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isValidRingingCall()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 875
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->hangup(I)V

    .line 877
    :cond_0
    invoke-super {p0}, Landroid/telecom/Connection;->onReject()V

    .line 878
    return-void
.end method

.method public onSeparate()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 821
    const-string/jumbo v0, "onSeparate"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 822
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_0

    .line 824
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->separate()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 829
    :cond_0
    :goto_0
    return-void

    .line 825
    :catch_0
    move-exception v0

    .line 826
    const-string/jumbo v1, "Call to Connection.separate failed with exception"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onStartRtt(Landroid/telecom/Connection$RttTextStream;)V
    .locals 2

    .prologue
    .line 917
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 918
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 919
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isRttEnabledForCall()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 920
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setCurrentRttTextStream(Landroid/telecom/Connection$RttTextStream;)V

    .line 927
    :goto_0
    return-void

    .line 922
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->sendRttModifyRequest(Landroid/telecom/Connection$RttTextStream;)V

    goto :goto_0

    .line 925
    :cond_1
    const-string/jumbo v0, "onStartRtt - not in IMS, so RTT cannot be enabled."

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onStateChanged(I)V
    .locals 2

    .prologue
    .line 791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onStateChanged, state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/telecom/Connection;->stateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 792
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStatusHints()V

    .line 793
    return-void
.end method

.method public onStopRtt()V
    .locals 2

    .prologue
    .line 931
    const-string/jumbo v0, "Stopping RTT currently not supported. Doing nothing."

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 932
    return-void
.end method

.method public onUnhold()V
    .locals 0

    .prologue
    .line 844
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->performUnhold()V

    .line 845
    return-void
.end method

.method public performAddParticipant(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1026
    const-string/jumbo v0, "performAddParticipant - %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1027
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1032
    :try_start_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Phone;->addParticipant(Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1037
    :cond_0
    :goto_0
    return-void

    .line 1033
    :catch_0
    move-exception v0

    .line 1034
    const-string/jumbo v1, "Failed to performAddParticipant."

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public performConference(Landroid/telecom/Connection;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1010
    const-string/jumbo v0, "performConference - %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1011
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1018
    :try_start_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->conference()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1023
    :cond_0
    :goto_0
    return-void

    .line 1019
    :catch_0
    move-exception v0

    .line 1020
    const-string/jumbo v1, "Failed to conference call."

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public performHold()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 945
    const-string/jumbo v0, "performHold"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 948
    sget-object v0, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_1

    .line 949
    const-string/jumbo v0, "Holding active call"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 951
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 952
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v1

    .line 964
    invoke-virtual {v1}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/Call$State;->WAITING:Lcom/android/internal/telephony/Call$State;

    if-eq v1, v2, :cond_0

    .line 965
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->switchHoldingAndActive()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 975
    :cond_0
    :goto_0
    return-void

    .line 969
    :catch_0
    move-exception v0

    .line 970
    const-string/jumbo v1, "Exception occurred while trying to put call on hold."

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 973
    :cond_1
    const-string/jumbo v0, "Cannot put a call that is not currently active on hold."

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public performUnhold()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 978
    const-string/jumbo v0, "performUnhold"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 979
    sget-object v0, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_1

    .line 996
    :try_start_0
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->hasMultipleTopLevelCalls()Z

    move-result v0

    if-nez v0, :cond_0

    .line 997
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->switchHoldingAndActive()V

    .line 1007
    :goto_0
    return-void

    .line 999
    :cond_0
    const-string/jumbo v0, "Skipping unhold command for %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1001
    :catch_0
    move-exception v0

    .line 1002
    const-string/jumbo v1, "Exception occurred while trying to release call from hold."

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1005
    :cond_1
    const-string/jumbo v0, "Cannot release a call that is not already on hold from hold."

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public final removeTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;
    .locals 1

    .prologue
    .line 2193
    if-eqz p1, :cond_0

    .line 2194
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTelephonyListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2196
    :cond_0
    return-object p0
.end method

.method resetStateForConference()V
    .locals 2

    .prologue
    .line 2033
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 2034
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->resetStateOverride()V

    .line 2036
    :cond_0
    return-void
.end method

.method resetStateOverride()V
    .locals 1

    .prologue
    .line 1650
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsStateOverridden:Z

    .line 1651
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStateInternal()V

    .line 1652
    return-void
.end method

.method public setAudioQuality(I)V
    .locals 1

    .prologue
    .line 2028
    const/4 v0, 0x2

    .line 2027
    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mHasHighDefAudio:Z

    .line 2029
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 2030
    return-void

    .line 2027
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setConferenceSupported(Z)V
    .locals 0

    .prologue
    .line 2078
    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsConferenceSupported:Z

    .line 2079
    return-void
.end method

.method setHoldingForConference()Z
    .locals 2

    .prologue
    .line 2039
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 2040
    sget-object v0, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setStateOverride(Lcom/android/internal/telephony/Call$State;)V

    .line 2041
    const/4 v0, 0x1

    return v0

    .line 2043
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method setIsUsingAssistedDialing(Ljava/lang/Boolean;)V
    .locals 1

    .prologue
    .line 2113
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsUsingAssistedDialing:Z

    .line 2114
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 2115
    return-void
.end method

.method setOriginalConnection(Lcom/android/internal/telephony/Connection;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v0, 0x0

    .line 1166
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "new TelephonyConnection, originalConnection: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1167
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1168
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->clear()V

    .line 1169
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    .line 1170
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getTelecomCallId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Connection;->setTelecomCallId(Ljava/lang/String;)V

    .line 1172
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1173
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v4, v0}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1175
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    .line 1176
    const/4 v3, 0x3

    .line 1175
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForHandoverStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1177
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForRingbackTone(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1179
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForDisconnect(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1180
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    .line 1181
    const/4 v3, 0x7

    .line 1180
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForSuppServiceNotification(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1182
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    const/16 v3, 0xe

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForOnHoldTone(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1183
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    .line 1184
    const/16 v3, 0xf

    .line 1183
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForInCallVoicePrivacyOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1185
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    .line 1186
    const/16 v3, 0x10

    .line 1185
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/internal/telephony/Phone;->registerForInCallVoicePrivacyOff(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1189
    :cond_0
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mPostDialListener:Lcom/android/internal/telephony/Connection$PostDialListener;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Connection;->addPostDialListener(Lcom/android/internal/telephony/Connection$PostDialListener;)V

    .line 1190
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionListener:Lcom/android/internal/telephony/Connection$Listener;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Connection;->addListener(Lcom/android/internal/telephony/Connection$Listener;)V

    .line 1192
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1193
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/PhoneNumberUtils;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsEmergencyNumber:Z

    .line 1197
    :cond_1
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateAddress()V

    .line 1200
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getVideoState()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setVideoState(I)V

    .line 1201
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getConnectionCapabilities()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setOriginalConnectionCapabilities(I)V

    .line 1202
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isWifi()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setWifi(Z)V

    .line 1203
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getAudioModeIsVoip()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setAudioModeIsVoip(Z)V

    .line 1204
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getVideoProvider()Landroid/telecom/Connection$VideoProvider;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setVideoProvider(Landroid/telecom/Connection$VideoProvider;)V

    .line 1205
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getAudioQuality()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setAudioQuality(I)V

    .line 1206
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->setTechnologyTypeExtra()V

    .line 1211
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getConnectionExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 1212
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_4

    :goto_0
    const/16 v1, 0xc

    invoke-virtual {v2, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1215
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1216
    iput-boolean v4, p0, Lcom/android/services/telephony/TelephonyConnection;->mTreatAsEmergencyCall:Z

    .line 1219
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1220
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1222
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1223
    iput-boolean v4, p0, Lcom/android/services/telephony/TelephonyConnection;->mWasImsConnection:Z

    .line 1228
    :goto_1
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsMultiParty:Z

    .line 1230
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->isActiveCallDisconnectedOnAnswer()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1231
    const-string/jumbo v2, "android.telecom.extra.ANSWERING_DROPS_FG_CALL"

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1236
    :goto_2
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->shouldSetDisableAddCallExtra()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1237
    const-string/jumbo v2, "android.telecom.extra.DISABLE_ADD_CALL"

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1241
    :goto_3
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->putExtras(Landroid/os/Bundle;)V

    .line 1242
    invoke-virtual {p0, v1}, Lcom/android/services/telephony/TelephonyConnection;->removeExtras(Ljava/util/List;)V

    .line 1246
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateState()V

    .line 1247
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_3

    .line 1248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "original Connection was nulled out as part of setOriginalConnection. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1252
    :cond_3
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->fireOnOriginalConnectionConfigured()V

    .line 1253
    return-void

    .line 1213
    :cond_4
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_0

    .line 1225
    :cond_5
    const-string/jumbo v2, "phoneId"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1233
    :cond_6
    const-string/jumbo v2, "android.telecom.extra.ANSWERING_DROPS_FG_CALL"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1239
    :cond_7
    const-string/jumbo v2, "android.telecom.extra.DISABLE_ADD_CALL"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3
.end method

.method public setOriginalConnectionCapabilities(I)V
    .locals 0

    .prologue
    .line 1959
    iput p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionCapabilities:I

    .line 1960
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionCapabilities()V

    .line 1961
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 1962
    return-void
.end method

.method public setRttTextStream(Landroid/telecom/Connection$RttTextStream;)V
    .locals 0

    .prologue
    .line 2047
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mRttTextStream:Landroid/telecom/Connection$RttTextStream;

    .line 2048
    return-void
.end method

.method setStateOverride(Lcom/android/internal/telephony/Call$State;)V
    .locals 1

    .prologue
    .line 1642
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsStateOverridden:Z

    .line 1643
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionOverriddenState:Lcom/android/internal/telephony/Call$State;

    .line 1645
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionState:Lcom/android/internal/telephony/Call$State;

    .line 1646
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStateInternal()V

    .line 1647
    return-void
.end method

.method public setVideoPauseSupported(Z)V
    .locals 0

    .prologue
    .line 2061
    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsVideoPauseSupported:Z

    .line 2062
    return-void
.end method

.method public setWifi(Z)V
    .locals 0

    .prologue
    .line 2000
    iput-boolean p1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    .line 2001
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 2002
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStatusHints()V

    .line 2003
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->refreshDisableAddCall()V

    .line 2004
    return-void
.end method

.method protected shouldTreatAsEmergencyCall()Z
    .locals 1

    .prologue
    .line 1426
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTreatAsEmergencyCall:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 2321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 2322
    const-string/jumbo v0, "[TelephonyConnection objId:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2323
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2324
    const-string/jumbo v0, " telecomCallID:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2325
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getTelecomCallId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2326
    const-string/jumbo v0, " type:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2327
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2328
    const-string/jumbo v0, "ims"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2334
    :cond_0
    :goto_0
    const-string/jumbo v0, " state:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2335
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    invoke-static {v0}, Landroid/telecom/Connection;->stateToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2336
    const-string/jumbo v0, " capabilities:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2337
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v0

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->capabilitiesToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2338
    const-string/jumbo v0, " properties:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2339
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionProperties()I

    move-result v0

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->propertiesToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2340
    const-string/jumbo v0, " address:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2341
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getAddress()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2342
    const-string/jumbo v0, " originalConnection:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2343
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2344
    const-string/jumbo v0, " partOfConf:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2345
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConference()Landroid/telecom/Conference;

    move-result-object v0

    if-nez v0, :cond_3

    .line 2346
    const-string/jumbo v0, "N"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2350
    :goto_1
    const-string/jumbo v0, " confSupported:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2351
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsConferenceSupported:Z

    if-eqz v0, :cond_4

    const-string/jumbo v0, "Y"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2352
    const-string/jumbo v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2353
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2329
    :cond_1
    instance-of v0, p0, Lcom/android/services/telephony/GsmConnection;

    if-eqz v0, :cond_2

    .line 2330
    const-string/jumbo v0, "gsm"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 2331
    :cond_2
    instance-of v0, p0, Lcom/android/services/telephony/CdmaConnection;

    if-eqz v0, :cond_0

    .line 2332
    const-string/jumbo v0, "cdma"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 2348
    :cond_3
    const-string/jumbo v0, "Y"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2351
    :cond_4
    const-string/jumbo v0, "N"

    goto :goto_2
.end method

.method protected final updateAddress()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1110
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionCapabilities()V

    .line 1111
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 1112
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_6

    .line 1115
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 1116
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_7

    .line 1117
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->isIncoming()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1116
    if-eqz v0, :cond_9

    .line 1118
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1119
    const-string/jumbo v4, "carrier_config"

    .line 1118
    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 1120
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1121
    if-eqz v0, :cond_9

    .line 1122
    const-string/jumbo v3, "config_show_orig_dial_string_for_cdma"

    invoke-virtual {v0, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1123
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "showOrigDialString: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {p0, v3, v4}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1126
    :goto_0
    if-eqz v0, :cond_8

    .line 1128
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getOrigDialString()Ljava/lang/String;

    move-result-object v0

    .line 1127
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->extractNetworkPortionAlt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1129
    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->getAddressFromNumber(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1133
    :goto_1
    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Connection;->getNumberPresentation()I

    move-result v3

    .line 1134
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getAddress()Landroid/net/Uri;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1135
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getAddressPresentation()I

    move-result v4

    if-eq v3, v4, :cond_2

    .line 1136
    :cond_0
    const-string/jumbo v4, "updateAddress, address changed"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {p0, v4, v5}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1137
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionProperties()I

    move-result v4

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_1

    move-object v0, v1

    .line 1140
    :cond_1
    invoke-virtual {p0, v0, v3}, Lcom/android/services/telephony/TelephonyConnection;->setAddress(Landroid/net/Uri;I)V

    .line 1143
    :cond_2
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getCnapName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->filterCnapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1144
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getCnapNamePresentation()I

    move-result v1

    .line 1145
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCallerDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1146
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getCallerDisplayNamePresentation()I

    move-result v3

    if-eq v1, v3, :cond_4

    .line 1147
    :cond_3
    const-string/jumbo v3, "updateAddress, caller display name changed"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v3, v2}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1148
    invoke-virtual {p0, v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setCallerDisplayName(Ljava/lang/String;I)V

    .line 1151
    :cond_4
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1152
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mTreatAsEmergencyCall:Z

    .line 1157
    :cond_5
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->refreshConferenceSupported()V

    .line 1159
    :cond_6
    return-void

    :cond_7
    move v0, v2

    .line 1117
    goto :goto_0

    .line 1131
    :cond_8
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->getAddressFromNumber(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_1

    :cond_9
    move v0, v2

    goto/16 :goto_0
.end method

.method protected final updateConnectionCapabilities()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 1059
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->buildConnectionCapabilities()I

    move-result v0

    .line 1061
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->applyOriginalConnectionCapabilities(I)I

    move-result v2

    .line 1063
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsVideoPauseSupported:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isVideoCapable()Z

    move-result v0

    .line 1062
    :goto_0
    const/high16 v3, 0x100000

    invoke-direct {p0, v2, v3, v0}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1065
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isExternalConnection()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isPullable()Z

    move-result v1

    .line 1064
    :cond_0
    const/high16 v2, 0x1000000

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1066
    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->applyConferenceTerminationCapabilities(I)I

    move-result v0

    .line 1067
    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->applyAddParticipantCapabilities(I)I

    move-result v0

    .line 1069
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v1

    if-eq v1, v0, :cond_1

    .line 1070
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setConnectionCapabilities(I)V

    .line 1072
    :cond_1
    return-void

    :cond_2
    move v0, v1

    .line 1063
    goto :goto_0
.end method

.method protected final updateConnectionProperties()V
    .locals 3

    .prologue
    .line 1091
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->buildConnectionProperties()I

    move-result v0

    .line 1094
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->hasHighDefAudioProperty()Z

    move-result v1

    .line 1093
    const/4 v2, 0x4

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1095
    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsWifi:Z

    const/16 v2, 0x8

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1097
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isExternalConnection()Z

    move-result v1

    .line 1096
    const/16 v2, 0x10

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1099
    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsCdmaVoicePrivacyEnabled:Z

    .line 1098
    const/16 v2, 0x20

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1101
    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsUsingAssistedDialing:Z

    .line 1100
    const/16 v2, 0x200

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1102
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->isRtt()Z

    move-result v1

    const/16 v2, 0x100

    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/TelephonyConnection;->changeBitmask(IIZ)I

    move-result v0

    .line 1104
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionProperties()I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 1105
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setConnectionProperties(I)V

    .line 1107
    :cond_0
    return-void
.end method

.method protected updateExtras(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 1576
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_4

    .line 1577
    if-eqz p1, :cond_6

    .line 1579
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-static {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->areBundlesEqual(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1580
    sget-boolean v0, Lcom/android/services/telephony/Log;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 1581
    const-string/jumbo v0, "Updating extras:"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1582
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1583
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1584
    instance-of v3, v1, Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 1585
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateExtras Key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1586
    const-string/jumbo v3, " value="

    .line 1585
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object v0, v1

    .line 1586
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1585
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1590
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {v0}, Landroid/os/Bundle;->clear()V

    .line 1592
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 1595
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1596
    sget-object v1, Lcom/android/services/telephony/TelephonyConnection;->sExtrasMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1597
    sget-object v1, Lcom/android/services/telephony/TelephonyConnection;->sExtrasMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1598
    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1599
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    goto :goto_1

    .line 1604
    :cond_3
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->putExtras(Landroid/os/Bundle;)V

    .line 1607
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionExtras:Landroid/os/Bundle;

    .line 1608
    const-string/jumbo v1, "ConfSupportInd"

    .line 1607
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1609
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionCapabilities()V

    .line 1618
    :cond_4
    :goto_2
    return-void

    .line 1612
    :cond_5
    const-string/jumbo v0, "Extras update not required"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 1615
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateExtras extras: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2
.end method

.method updateState()V
    .locals 1

    .prologue
    .line 1737
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1738
    return-void

    .line 1741
    :cond_0
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStateInternal()V

    .line 1742
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateStatusHints()V

    .line 1743
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionCapabilities()V

    .line 1744
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 1745
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateAddress()V

    .line 1746
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->updateMultiparty()V

    .line 1747
    return-void
.end method

.method updateStateInternal()V
    .locals 9

    .prologue
    const/16 v8, 0x6a

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 1655
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-nez v0, :cond_0

    .line 1656
    return-void

    .line 1661
    :cond_0
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mIsStateOverridden:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnectionState:Lcom/android/internal/telephony/Call$State;

    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Connection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v3

    if-ne v0, v3, :cond_2

    .line 1662
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionOverriddenState:Lcom/android/internal/telephony/Call$State;

    .line 1666
    :goto_0
    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v3

    .line 1668
    iget-object v4, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v4

    .line 1667
    invoke-static {v4}, Landroid/telephony/PhoneNumberUtils;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v4

    .line 1669
    const-string/jumbo v5, "Update state from %s to %s for %s"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    aput-object v7, v6, v2

    aput-object v0, v6, v1

    const/4 v7, 0x2

    aput-object p0, v6, v7

    invoke-static {p0, v5, v6}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1671
    iget-object v5, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v0, :cond_1

    .line 1672
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mConnectionState:Lcom/android/internal/telephony/Call$State;

    .line 1673
    invoke-static {}, Lcom/android/services/telephony/TelephonyConnection;->-getcom-android-internal-telephony-Call$StateSwitchesValues()[I

    move-result-object v5

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call$State;->ordinal()I

    move-result v0

    aget v0, v5, v0

    packed-switch v0, :pswitch_data_0

    .line 1734
    :cond_1
    :goto_1
    :pswitch_0
    return-void

    .line 1664
    :cond_2
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    goto :goto_0

    .line 1677
    :pswitch_1
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->setActiveInternal()V

    goto :goto_1

    .line 1680
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->setOnHold()V

    goto :goto_1

    .line 1684
    :pswitch_3
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->isPulledCall()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1685
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->setPulling()V

    goto :goto_1

    .line 1687
    :cond_3
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->setDialing()V

    goto :goto_1

    .line 1692
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->setRinging()V

    goto :goto_1

    .line 1695
    :pswitch_5
    sget-object v5, Lcom/android/services/telephony/TelephonyConnection;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1696
    if-eqz v4, :cond_6

    :try_start_0
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-le v0, v1, :cond_6

    .line 1698
    const/16 v0, 0x69

    .line 1697
    if-eq v3, v0, :cond_4

    .line 1699
    if-ne v3, v8, :cond_6

    .line 1706
    :cond_4
    if-ne v3, v8, :cond_5

    move v0, v1

    :goto_2
    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->fireOnOriginalConnectionRetryDial(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    monitor-exit v5

    goto :goto_1

    :cond_5
    move v0, v2

    goto :goto_2

    .line 1709
    :cond_6
    :try_start_1
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    if-eqz v0, :cond_7

    .line 1711
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v0

    .line 1712
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getVendorDisconnectCause()Ljava/lang/String;

    move-result-object v1

    .line 1713
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    iget v2, v2, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->notificationType:I

    .line 1714
    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    iget v3, v3, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->code:I

    .line 1715
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    .line 1710
    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;III)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1716
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mSsNotification:Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    .line 1717
    const/16 v0, 0xff

    sput v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationCode:I

    .line 1718
    const/16 v0, 0xff

    sput v0, Lcom/android/services/telephony/DisconnectCauseUtil;->mNotificationType:I

    .line 1725
    :goto_4
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnection;->fireResetDisconnectCause()V

    .line 1726
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 1695
    :catchall_0
    move-exception v0

    monitor-exit v5

    throw v0

    .line 1721
    :cond_7
    :try_start_2
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v0

    .line 1722
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnection;->mOriginalConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getVendorDisconnectCause()Ljava/lang/String;

    move-result-object v1

    .line 1723
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 1720
    invoke-static {v0, v1, v2}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 1673
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_3
        :pswitch_3
        :pswitch_5
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method public wasImsConnection()Z
    .locals 1

    .prologue
    .line 2105
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnection;->mWasImsConnection:Z

    return v0
.end method
