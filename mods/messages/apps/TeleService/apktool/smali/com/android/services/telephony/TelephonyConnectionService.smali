.class public Lcom/android/services/telephony/TelephonyConnectionService;
.super Landroid/telecom/ConnectionService;
.source "TelephonyConnectionService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/TelephonyConnectionService$1;,
        Lcom/android/services/telephony/TelephonyConnectionService$2;,
        Lcom/android/services/telephony/TelephonyConnectionService$3;,
        Lcom/android/services/telephony/TelephonyConnectionService$4;,
        Lcom/android/services/telephony/TelephonyConnectionService$5;,
        Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;,
        Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;,
        Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;,
        Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;,
        Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;
    }
.end annotation


# static fields
.field private static final CDMA_ACTIVATION_CODE_REGEX_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final mCdmaConferenceController:Lcom/android/services/telephony/CdmaConferenceController;

.field private mConnectionRemovedListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mEmergencyCallHelper:Lcom/android/services/telephony/EmergencyCallHelper;

.field private mEmergencyRetryCache:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/android/services/telephony/TelephonyConnection;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/Phone;",
            ">;>;"
        }
    .end annotation
.end field

.field private mEmergencyTonePlayer:Lcom/android/services/telephony/EmergencyTonePlayer;

.field private mExpectedComponentName:Landroid/content/ComponentName;

.field private final mImsConferenceController:Lcom/android/services/telephony/ImsConferenceController;

.field private mIsPermDiscCauseReceived:[Z

.field private mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

.field private mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

.field private final mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

.field private final mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

.field private final mTelephonyConnectionServiceProxy:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

.field private mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;


# direct methods
.method static synthetic -wrap0(Lcom/android/services/telephony/TelephonyConnectionService;Landroid/telecom/ConnectionRequest;Ljava/lang/String;ZLandroid/net/Uri;Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;
    .locals 1

    invoke-direct/range {p0 .. p5}, Lcom/android/services/telephony/TelephonyConnectionService;->getTelephonyConnection(Landroid/telecom/ConnectionRequest;Ljava/lang/String;ZLandroid/net/Uri;Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/services/telephony/TelephonyConnectionService;Landroid/telecom/PhoneAccountHandle;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->isValidPhoneAccountHandle(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap2(Lcom/android/services/telephony/TelephonyConnectionService;Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap3(Lcom/android/services/telephony/TelephonyConnectionService;Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;Landroid/telecom/ConnectionRequest;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/services/telephony/TelephonyConnectionService;->placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;Landroid/telecom/ConnectionRequest;)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/services/telephony/TelephonyConnectionService;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->resetDisconnectCause()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/services/telephony/TelephonyConnectionService;Lcom/android/services/telephony/TelephonyConnection;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->retryOutgoingOriginalConnection(Lcom/android/services/telephony/TelephonyConnection;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 79
    const-string/jumbo v0, "\\*228[0-9]{0,2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 78
    sput-object v0, Lcom/android/services/telephony/TelephonyConnectionService;->CDMA_ACTIVATION_CODE_REGEX_PATTERN:Ljava/util/regex/Pattern;

    .line 75
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    .line 75
    invoke-direct {p0}, Landroid/telecom/ConnectionService;-><init>()V

    .line 83
    new-instance v0, Lcom/android/services/telephony/TelephonyConnectionService$1;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnectionService$1;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    .line 82
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionServiceProxy:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    .line 119
    new-instance v0, Lcom/android/services/telephony/TelephonyConferenceController;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionServiceProxy:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-direct {v0, v1}, Lcom/android/services/telephony/TelephonyConferenceController;-><init>(Lcom/android/services/telephony/TelephonyConnectionServiceProxy;)V

    .line 118
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    .line 121
    new-instance v0, Lcom/android/services/telephony/CdmaConferenceController;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/CdmaConferenceController;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    .line 120
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mCdmaConferenceController:Lcom/android/services/telephony/CdmaConferenceController;

    .line 123
    new-instance v0, Lcom/android/services/telephony/ImsConferenceController;

    invoke-static {p0}, Lcom/android/services/telephony/TelecomAccountRegistry;->getInstance(Landroid/content/Context;)Lcom/android/services/telephony/TelecomAccountRegistry;

    move-result-object v1

    .line 124
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionServiceProxy:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    .line 123
    invoke-direct {v0, v1, v2}, Lcom/android/services/telephony/ImsConferenceController;-><init>(Lcom/android/services/telephony/TelecomAccountRegistry;Lcom/android/services/telephony/TelephonyConnectionServiceProxy;)V

    .line 122
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mImsConferenceController:Lcom/android/services/telephony/ImsConferenceController;

    .line 126
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mExpectedComponentName:Landroid/content/ComponentName;

    .line 131
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    .line 130
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mIsPermDiscCauseReceived:[Z

    .line 163
    new-instance v0, Lcom/android/services/telephony/TelephonyConnectionService$2;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnectionService$2;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

    .line 186
    new-instance v0, Lcom/android/services/telephony/TelephonyConnectionService$3;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnectionService$3;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    .line 207
    new-instance v0, Lcom/android/services/telephony/TelephonyConnectionService$4;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnectionService$4;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    .line 243
    new-instance v0, Lcom/android/services/telephony/TelephonyConnectionService$5;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConnectionService$5;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;)V

    .line 242
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    .line 261
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 260
    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mConnectionRemovedListeners:Ljava/util/List;

    .line 75
    return-void
.end method

.method private addConnectionRemovedListener(Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;)V
    .locals 1

    .prologue
    .line 1359
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mConnectionRemovedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1360
    return-void
.end method

.method private allowsMute(Lcom/android/internal/telephony/Phone;)Z
    .locals 2

    .prologue
    .line 1299
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1300
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1301
    const/4 v0, 0x0

    return v0

    .line 1305
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private blockCallForwardingNumberWhileRoaming(Lcom/android/internal/telephony/Phone;Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 901
    if-eqz p1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 902
    :cond_0
    return v1

    .line 906
    :cond_1
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v3, "carrier_config"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 905
    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 907
    if-eqz v0, :cond_2

    .line 908
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 909
    const-string/jumbo v2, "call_forwarding_blocks_while_roaming_string_array"

    .line 908
    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 912
    :cond_2
    if-eqz v2, :cond_4

    .line 913
    array-length v3, v2

    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_4

    aget-object v4, v2, v0

    .line 914
    invoke-virtual {p2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 915
    const/4 v0, 0x1

    return v0

    .line 913
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 919
    :cond_4
    return v1
.end method

.method private canAddCall()Z
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 508
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getAllConnections()Ljava/util/Collection;

    move-result-object v0

    .line 509
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 510
    invoke-virtual {v0}, Landroid/telecom/Connection;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 511
    invoke-virtual {v0}, Landroid/telecom/Connection;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v2, "android.telecom.extra.DISABLE_ADD_CALL"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 510
    if-eqz v0, :cond_0

    .line 512
    return v3

    .line 515
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private checkAdditionalOutgoingCallLimits(Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1383
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1386
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getAllConferences()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Conference;

    .line 1387
    instance-of v2, v0, Lcom/android/services/telephony/CdmaConference;

    if-eqz v2, :cond_0

    .line 1388
    check-cast v0, Lcom/android/services/telephony/CdmaConference;

    .line 1392
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/android/services/telephony/CdmaConference;->can(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1393
    new-instance v0, Landroid/telecom/DisconnectCause;

    .line 1396
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b04f2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1397
    const-string/jumbo v2, "merge-capable call exists, prevent flash command."

    .line 1394
    const/16 v3, 0x8

    .line 1393
    invoke-direct {v0, v3, v4, v1, v2}, Landroid/telecom/DisconnectCause;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 1403
    :cond_1
    return-object v4
.end method

.method private createConnectionFor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Connection;ZLandroid/telecom/PhoneAccountHandle;Ljava/lang/String;Landroid/net/Uri;I)Lcom/android/services/telephony/TelephonyConnection;
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 1106
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    .line 1107
    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 1108
    new-instance v0, Lcom/android/services/telephony/GsmConnection;

    invoke-direct {v0, p2, p5, p3}, Lcom/android/services/telephony/GsmConnection;-><init>(Lcom/android/internal/telephony/Connection;Ljava/lang/String;Z)V

    .line 1114
    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 1116
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->addTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;

    .line 1118
    invoke-static {p0}, Lcom/android/services/telephony/TelecomAccountRegistry;->getInstance(Landroid/content/Context;)Lcom/android/services/telephony/TelecomAccountRegistry;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/android/services/telephony/TelecomAccountRegistry;->isVideoPauseSupported(Landroid/telecom/PhoneAccountHandle;)Z

    move-result v1

    .line 1117
    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setVideoPauseSupported(Z)V

    .line 1120
    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnectionService;->addConnectionRemovedListener(Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;)V

    .line 1122
    :cond_1
    return-object v0

    .line 1109
    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 1110
    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->allowsMute(Lcom/android/internal/telephony/Phone;)Z

    move-result v3

    .line 1111
    new-instance v0, Lcom/android/services/telephony/CdmaConnection;

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyTonePlayer:Lcom/android/services/telephony/EmergencyTonePlayer;

    move-object v1, p2

    move v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/services/telephony/CdmaConnection;-><init>(Lcom/android/internal/telephony/Connection;Lcom/android/services/telephony/EmergencyTonePlayer;ZZLjava/lang/String;)V

    goto :goto_0
.end method

.method private fireOnConnectionRemoved(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 2

    .prologue
    .line 1369
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mConnectionRemovedListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;

    .line 1370
    invoke-interface {v0, p1}, Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;->onConnectionRemoved(Lcom/android/services/telephony/TelephonyConnection;)V

    goto :goto_0

    .line 1372
    :cond_0
    return-void
.end method

.method private getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;
    .locals 6

    .prologue
    .line 1139
    const/4 v0, 0x0

    .line 1140
    if-eqz p2, :cond_0

    .line 1141
    invoke-static {}, Lcom/android/phone/PhoneUtils;->getPhoneIdForECall()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0

    .line 1143
    :cond_0
    invoke-static {p1}, Lcom/android/phone/PhoneUtils;->getSubIdForPhoneAccountHandle(Landroid/telecom/PhoneAccountHandle;)I

    move-result v1

    .line 1144
    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 1145
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

    invoke-interface {v0, v1}, Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;->getPhoneId(I)I

    move-result v0

    .line 1146
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1, v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1155
    :cond_1
    return-object v0

    .line 1148
    :cond_2
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v2

    const/4 v1, 0x0

    array-length v3, v2

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    .line 1149
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    .line 1150
    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1151
    return-object v4

    .line 1148
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private getPhoneForRedial(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/Phone;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 969
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyRetryCache:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 970
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyRetryCache:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    .line 971
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 972
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Phone;

    .line 978
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "getPhoneForRedial, removing Phone["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 980
    const-string/jumbo v2, "] from the available Phone cache."

    .line 979
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 981
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 986
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyRetryCache:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_2
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyRetryCache:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Phone;

    goto :goto_0
.end method

.method private getTelephonyConnection(Landroid/telecom/ConnectionRequest;Ljava/lang/String;ZLandroid/net/Uri;Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;
    .locals 9

    .prologue
    const/16 v8, 0x2b

    const/16 v6, 0x12

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 521
    if-nez p5, :cond_3

    .line 522
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 523
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0e0021

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 526
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 527
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v2

    .line 528
    sget-object v0, Lcom/android/internal/telephony/IccCardConstants$State;->UNKNOWN:Lcom/android/internal/telephony/IccCardConstants$State;

    .line 529
    if-eqz v2, :cond_0

    .line 530
    invoke-interface {v2}, Lcom/android/internal/telephony/IccCard;->getState()Lcom/android/internal/telephony/IccCardConstants$State;

    move-result-object v0

    .line 532
    :cond_0
    sget-object v2, Lcom/android/internal/telephony/IccCardConstants$State;->PIN_REQUIRED:Lcom/android/internal/telephony/IccCardConstants$State;

    if-ne v0, v2, :cond_2

    .line 533
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 534
    const v2, 0x7f0b0250

    .line 533
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 535
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 536
    const v3, 0x7f0b0251

    .line 535
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 537
    if-eqz v0, :cond_1

    if-eqz v2, :cond_1

    .line 538
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 540
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 542
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 550
    :cond_1
    :goto_0
    const-string/jumbo v0, "SIM_STATE_PIN_REQUIRED"

    .line 548
    invoke-static {v6, v0, v5}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 547
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 543
    :catch_0
    move-exception v0

    .line 544
    const-string/jumbo v1, "Unable to find SIM unlock UI activity."

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 555
    :cond_2
    const-string/jumbo v0, "onCreateOutgoingConnection, phone is null"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 558
    const-string/jumbo v0, "Phone is null"

    .line 557
    invoke-static {v6, v0, v5}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 556
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 564
    :cond_3
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    .line 565
    if-ne v0, v3, :cond_e

    .line 566
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v1

    .line 567
    const/16 v4, 0xd

    if-eq v1, v4, :cond_4

    .line 568
    const/16 v4, 0x13

    if-ne v1, v4, :cond_5

    .line 569
    :cond_4
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    move v1, v0

    .line 575
    :goto_1
    if-nez p3, :cond_6

    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 578
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v4, "carrier_config"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 577
    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 579
    if-eqz v0, :cond_d

    .line 580
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 581
    const-string/jumbo v4, "allow_non_emergency_calls_in_ecm_bool"

    .line 580
    invoke-virtual {v0, v4}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 584
    :goto_2
    if-nez v0, :cond_6

    .line 588
    const-string/jumbo v0, "Cannot make non-emergency call in ECM mode."

    .line 589
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 587
    const/16 v2, 0x22

    .line 586
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 585
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    :cond_5
    move v1, v0

    .line 568
    goto :goto_1

    .line 593
    :cond_6
    if-nez p3, :cond_7

    .line 594
    packed-switch v1, :pswitch_data_0

    .line 616
    const-string/jumbo v0, "onCreateOutgoingConnection, unknown service state: %d"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unknown service state "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 621
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 618
    invoke-static {v8, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 617
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 599
    :pswitch_0
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string/jumbo v0, "#"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 600
    const-string/jumbo v0, "onCreateOutgoingConnection dial for UT"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 625
    :cond_7
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 626
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getVideoState()I

    move-result v1

    invoke-static {v1}, Landroid/telecom/VideoProfile;->isVideo(I)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnectionService;->isTtyModeEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 627
    xor-int/lit8 v0, p3, 0x1

    .line 626
    if-eqz v0, :cond_9

    .line 630
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 629
    const/16 v1, 0x32

    .line 628
    invoke-static {v1, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(II)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 606
    :cond_8
    const-string/jumbo v0, "ServiceState.STATE_OUT_OF_SERVICE"

    .line 607
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 604
    invoke-static {v6, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 603
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 613
    :pswitch_2
    const-string/jumbo v0, "ServiceState.STATE_POWER_OFF"

    .line 614
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 612
    const/16 v2, 0x11

    .line 611
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 610
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 634
    :cond_9
    invoke-direct {p0, p5}, Lcom/android/services/telephony/TelephonyConnectionService;->checkAdditionalOutgoingCallLimits(Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;

    move-result-object v0

    .line 635
    if-eqz v0, :cond_a

    .line 636
    return-object v0

    .line 640
    :cond_a
    invoke-direct {p0, p5, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->blockCallForwardingNumberWhileRoaming(Lcom/android/internal/telephony/Phone;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 644
    const-string/jumbo v0, "Call forwarding while roaming"

    .line 645
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 643
    const/16 v2, 0x39

    .line 642
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 641
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 650
    :cond_b
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v4

    .line 651
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getTelecomCallId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getVideoState()I

    move-result v7

    move-object v0, p0

    move-object v1, p5

    .line 650
    invoke-direct/range {v0 .. v7}, Lcom/android/services/telephony/TelephonyConnectionService;->createConnectionFor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Connection;ZLandroid/telecom/PhoneAccountHandle;Ljava/lang/String;Landroid/net/Uri;I)Lcom/android/services/telephony/TelephonyConnection;

    move-result-object v0

    .line 652
    if-nez v0, :cond_c

    .line 656
    const-string/jumbo v0, "Invalid phone type"

    .line 657
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 654
    invoke-static {v8, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 653
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 659
    :cond_c
    invoke-virtual {v0, p4, v3}, Lcom/android/services/telephony/TelephonyConnection;->setAddress(Landroid/net/Uri;I)V

    .line 660
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->setInitializing()V

    .line 661
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getVideoState()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setVideoState(I)V

    .line 662
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getRttTextStream()Landroid/telecom/Connection$RttTextStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setRttTextStream(Landroid/telecom/Connection$RttTextStream;)V

    .line 664
    return-object v0

    :cond_d
    move v0, v3

    goto/16 :goto_2

    :cond_e
    move v1, v0

    goto/16 :goto_1

    .line 594
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private handleIncomingRtt(Landroid/telecom/ConnectionRequest;Lcom/android/internal/telephony/Connection;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 721
    if-eqz p2, :cond_0

    .line 722
    invoke-virtual {p2}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    .line 723
    :cond_0
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->isRequestingRtt()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 724
    const-string/jumbo v0, "Requesting RTT on non-IMS call, ignoring"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 726
    :cond_1
    return-void

    .line 729
    :cond_2
    check-cast p2, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 730
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->isRequestingRtt()Z

    move-result v0

    if-nez v0, :cond_4

    .line 731
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isRttEnabledForCall()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 732
    const-string/jumbo v0, "Incoming call requested RTT but we did not get a RttTextStream"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 734
    :cond_3
    return-void

    .line 737
    :cond_4
    const-string/jumbo v0, "Setting RTT stream on ImsPhoneConnection in case we need it later"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 738
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->getRttTextStream()Landroid/telecom/Connection$RttTextStream;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setCurrentRttTextStream(Landroid/telecom/Connection$RttTextStream;)V

    .line 740
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isRttEnabledForCall()Z

    move-result v0

    if-nez v0, :cond_6

    .line 741
    invoke-virtual {p1}, Landroid/telecom/ConnectionRequest;->isRequestingRtt()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 742
    const-string/jumbo v0, "Incoming call processed as RTT but did not come in as one. Ignoring"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 744
    :cond_5
    return-void

    .line 747
    :cond_6
    const-string/jumbo v0, "Setting the call to be answered with RTT on."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 748
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->setAnswerWithRtt()V

    .line 749
    return-void
.end method

.method private isAvailableForEmergencyCalls(Lcom/android/internal/telephony/Phone;)Z
    .locals 1

    .prologue
    .line 1286
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1287
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->isEmergencyOnly()Z

    move-result v0

    .line 1286
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private isOriginalConnectionKnown(Lcom/android/internal/telephony/Connection;)Z
    .locals 3

    .prologue
    .line 1127
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getAllConnections()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 1128
    instance-of v2, v0, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v2, :cond_0

    .line 1129
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 1130
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 1131
    const/4 v0, 0x1

    return v0

    .line 1135
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isRadioOn()Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 932
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v2

    array-length v3, v2

    move v1, v0

    :goto_0
    if-ge v0, v3, :cond_0

    aget-object v4, v2, v0

    .line 933
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->isRadioOn()Z

    move-result v4

    or-int/2addr v1, v4

    .line 932
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 935
    :cond_0
    return v1
.end method

.method private isTtyModeEnabled(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 1408
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1409
    const-string/jumbo v2, "preferred_tty_mode"

    .line 1407
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private isValidPhoneAccountHandle(Landroid/telecom/PhoneAccountHandle;)Z
    .locals 2

    .prologue
    .line 499
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/telecom/PhoneAccountHandle;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 500
    invoke-virtual {p1}, Landroid/telecom/PhoneAccountHandle;->getId()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 499
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic lambda$-com_android_services_telephony_TelephonyConnectionService_59392(Lcom/android/internal/telephony/Phone;ILcom/android/services/telephony/TelephonyConnectionService$SlotStatus;Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;)I
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, -0x1

    .line 1234
    iget-boolean v0, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 1235
    return v3

    .line 1237
    :cond_0
    iget-boolean v0, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 1238
    return v4

    .line 1241
    :cond_1
    iget v0, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->capabilities:I

    invoke-static {v0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    .line 1242
    iget v1, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->capabilities:I

    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v1

    .line 1241
    sub-int/2addr v0, v1

    .line 1243
    if-nez v0, :cond_5

    .line 1245
    iget v0, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->capabilities:I

    invoke-static {v0}, Landroid/telephony/RadioAccessFamily;->getHighestRafCapability(I)I

    move-result v0

    .line 1246
    iget v1, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->capabilities:I

    invoke-static {v1}, Landroid/telephony/RadioAccessFamily;->getHighestRafCapability(I)I

    move-result v1

    .line 1245
    sub-int/2addr v0, v1

    .line 1247
    if-nez v0, :cond_5

    .line 1248
    if-eqz p0, :cond_3

    .line 1252
    iget v1, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 1253
    return v4

    .line 1254
    :cond_2
    iget v1, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-ne v1, v2, :cond_5

    .line 1255
    return v3

    .line 1260
    :cond_3
    iget v1, p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    if-ne v1, p1, :cond_4

    .line 1261
    return v4

    .line 1262
    :cond_4
    iget v1, p3, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    if-ne v1, p1, :cond_5

    .line 1263
    return v3

    .line 1268
    :cond_5
    return v0
.end method

.method private makeCachedConnectionPhonePair(Lcom/android/services/telephony/TelephonyConnection;)Landroid/util/Pair;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/services/telephony/TelephonyConnection;",
            ")",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/android/services/telephony/TelephonyConnection;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/Phone;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 947
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;->getPhoneCount()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 949
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v2

    const/4 v0, 0x0

    array-length v3, v2

    :goto_0
    if-ge v0, v3, :cond_1

    aget-object v4, v2, v0

    .line 950
    iget-object v5, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mIsPermDiscCauseReceived:[Z

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    aget-boolean v5, v5, v6

    if-nez v5, :cond_0

    .line 951
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 949
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 954
    :cond_1
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private maybeSendInternationalCallEvent(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1419
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1421
    :cond_0
    return-void

    .line 1420
    :cond_1
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1423
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1424
    instance-of v1, v0, Lcom/android/internal/telephony/GsmCdmaPhone;

    if-eqz v1, :cond_2

    .line 1425
    check-cast v0, Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1426
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->isOutgoingCall()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1428
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getOrigDialString()Ljava/lang/String;

    move-result-object v1

    .line 1427
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->isNotificationOfWfcCallRequired(Ljava/lang/String;)Z

    move-result v0

    .line 1426
    if-eqz v0, :cond_2

    .line 1431
    const-string/jumbo v0, "placeOutgoingConnection - sending international call on WFC confirmation event"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1434
    const-string/jumbo v0, "android.telephony.event.EVENT_NOTIFY_INTERNATIONAL_CALL_ON_WFC"

    .line 1433
    invoke-virtual {p1, v0, v2}, Lcom/android/services/telephony/TelephonyConnection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1437
    :cond_2
    return-void
.end method

.method private maybeSendPhoneAccountUpdateEvent(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 2

    .prologue
    .line 1440
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1441
    :cond_0
    return-void

    .line 1444
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1443
    invoke-direct {p0, p1, v0}, Lcom/android/services/telephony/TelephonyConnectionService;->updatePhoneAccount(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;)V

    .line 1445
    return-void
.end method

.method private placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;ILandroid/os/Bundle;)V
    .locals 8

    .prologue
    const/16 v3, 0x2b

    const/4 v7, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 1034
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getAddress()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v4

    .line 1035
    if-eqz p4, :cond_0

    .line 1036
    const-string/jumbo v0, "add_participant"

    .line 1035
    invoke-virtual {p4, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1038
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->updatePhoneAccount(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;)V

    .line 1039
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "placeOutgoingConnection isAddParticipant = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    invoke-static {p0, v5, v6}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1043
    if-eqz p2, :cond_7

    .line 1044
    if-eqz v0, :cond_1

    .line 1045
    :try_start_0
    invoke-virtual {p2, v4}, Lcom/android/internal/telephony/Phone;->addParticipant(Ljava/lang/String;)V

    .line 1046
    return-void

    :cond_0
    move v0, v1

    .line 1035
    goto :goto_0

    .line 1049
    :cond_1
    new-instance v0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;-><init>()V

    invoke-virtual {v0, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;->setVideoState(I)Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;

    invoke-virtual {v0, p4}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;->setIntentExtras(Landroid/os/Bundle;)Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;

    .line 1052
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getRttTextStream()Landroid/telecom/Connection$RttTextStream;

    move-result-object v2

    .line 1049
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;->setRttTextStream(Landroid/telecom/Connection$RttTextStream;)Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs$Builder;->build()Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;

    move-result-object v0

    invoke-virtual {p2, v4, v0}, Lcom/android/internal/telephony/Phone;->dial(Ljava/lang/String;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)Lcom/android/internal/telephony/Connection;
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 1071
    :goto_1
    if-nez v0, :cond_5

    .line 1074
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v7, :cond_3

    .line 1075
    const-string/jumbo v0, "dialed MMI code"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1076
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 1077
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "subId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1078
    const/16 v3, 0x27

    .line 1079
    new-instance v2, Landroid/content/Intent;

    const-class v4, Lcom/android/phone/MMIDialogActivity;

    invoke-direct {v2, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1080
    const/high16 v4, 0x10800000

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1082
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1083
    const-string/jumbo v4, "subscription"

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1085
    :cond_2
    invoke-virtual {p0, v2}, Lcom/android/services/telephony/TelephonyConnectionService;->startActivity(Landroid/content/Intent;)V

    .line 1087
    :cond_3
    const-string/jumbo v0, "placeOutgoingConnection, phone.dial returned null"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1089
    const-string/jumbo v0, "Connection is null"

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 1088
    invoke-static {v3, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1090
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1091
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->destroy()V

    .line 1095
    :goto_2
    return-void

    .line 1056
    :catch_0
    move-exception v0

    .line 1057
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "placeOutgoingConnection, phone.dial exception: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v1}, Lcom/android/services/telephony/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1059
    invoke-virtual {v0}, Lcom/android/internal/telephony/CallStateException;->getError()I

    move-result v1

    if-ne v1, v7, :cond_4

    .line 1060
    const/16 v1, 0x12

    .line 1065
    :goto_3
    invoke-virtual {v0}, Lcom/android/internal/telephony/CallStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 1064
    invoke-static {v1, v0, v2}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1066
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1067
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->destroy()V

    .line 1068
    return-void

    .line 1061
    :cond_4
    invoke-virtual {v0}, Lcom/android/internal/telephony/CallStateException;->getError()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    .line 1062
    const/16 v1, 0x11

    goto :goto_3

    .line 1093
    :cond_5
    invoke-virtual {p1, v0}, Lcom/android/services/telephony/TelephonyConnection;->setOriginalConnection(Lcom/android/internal/telephony/Connection;)V

    goto :goto_2

    :cond_6
    move v1, v3

    goto :goto_3

    :cond_7
    move-object v0, v2

    goto/16 :goto_1
.end method

.method private placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;Landroid/telecom/ConnectionRequest;)V
    .locals 2

    .prologue
    .line 1029
    invoke-virtual {p3}, Landroid/telecom/ConnectionRequest;->getVideoState()I

    move-result v0

    invoke-virtual {p3}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/services/telephony/TelephonyConnectionService;->placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;ILandroid/os/Bundle;)V

    .line 1030
    return-void
.end method

.method private removeConnectionRemovedListener(Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;)V
    .locals 1

    .prologue
    .line 1363
    if-eqz p1, :cond_0

    .line 1364
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mConnectionRemovedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1366
    :cond_0
    return-void
.end method

.method private resetDisconnectCause()V
    .locals 3

    .prologue
    const/4 v1, 0x0

    move v0, v1

    .line 939
    :goto_0
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    invoke-interface {v2}, Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;->getPhoneCount()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 940
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mIsPermDiscCauseReceived:[Z

    aput-boolean v1, v2, v0

    .line 939
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 942
    :cond_0
    return-void
.end method

.method private retryOutgoingOriginalConnection(Lcom/android/services/telephony/TelephonyConnection;Z)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 991
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 993
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mIsPermDiscCauseReceived:[Z

    aput-boolean p2, v1, v0

    .line 995
    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->makeCachedConnectionPhonePair(Lcom/android/services/telephony/TelephonyConnection;)Landroid/util/Pair;

    move-result-object v1

    iput-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyRetryCache:Landroid/util/Pair;

    .line 996
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForRedial(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 997
    if-eqz v1, :cond_1

    .line 998
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getVideoState()I

    move-result v2

    .line 999
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 1000
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "retryOutgoingOriginalConnection, redialing on Phone Id: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-static {p0, v4, v5}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1001
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1002
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    if-eq v0, v4, :cond_0

    invoke-direct {p0, p1, v1}, Lcom/android/services/telephony/TelephonyConnectionService;->updatePhoneAccount(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;)V

    .line 1003
    :cond_0
    invoke-direct {p0, p1, v1, v2, v3}, Lcom/android/services/telephony/TelephonyConnectionService;->placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;ILandroid/os/Bundle;)V

    .line 1012
    :goto_0
    return-void

    .line 1006
    :cond_1
    const-string/jumbo v0, "retryOutgoingOriginalConnection, no more Phones to use. Disconnecting."

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1007
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {p1, v0}, Lcom/android/services/telephony/TelephonyConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1008
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->clearOriginalConnection()V

    .line 1009
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->resetDisconnectCause()V

    .line 1010
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->destroy()V

    goto :goto_0
.end method

.method private updatePhoneAccount(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;)V
    .locals 3

    .prologue
    .line 1015
    invoke-static {p2}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 1020
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updatePhoneAccount setPhoneAccountHandle, account = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1021
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1022
    const-string/jumbo v2, "emr_dial_account"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1023
    const-string/jumbo v0, "org.codeaurora.event.PHONE_ACCOUNT_CHANGED"

    invoke-virtual {p1, v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1025
    return-void
.end method


# virtual methods
.method public addConnectionToConferenceController(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1332
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->isImsConnection()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Adding IMS connection to conference controller: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1334
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mImsConferenceController:Lcom/android/services/telephony/ImsConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/ImsConferenceController;->add(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 1335
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConferenceController;->remove(Landroid/telecom/Connection;)V

    .line 1336
    instance-of v0, p1, Lcom/android/services/telephony/CdmaConnection;

    if-eqz v0, :cond_0

    .line 1337
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mCdmaConferenceController:Lcom/android/services/telephony/CdmaConferenceController;

    check-cast p1, Lcom/android/services/telephony/CdmaConnection;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/CdmaConferenceController;->remove(Lcom/android/services/telephony/CdmaConnection;)V

    .line 1356
    :cond_0
    :goto_0
    return-void

    .line 1340
    :cond_1
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    .line 1341
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 1342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Adding GSM connection to conference controller: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1343
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConferenceController;->add(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 1344
    instance-of v0, p1, Lcom/android/services/telephony/CdmaConnection;

    if-eqz v0, :cond_2

    .line 1345
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mCdmaConferenceController:Lcom/android/services/telephony/CdmaConferenceController;

    move-object v0, p1

    check-cast v0, Lcom/android/services/telephony/CdmaConnection;

    invoke-virtual {v1, v0}, Lcom/android/services/telephony/CdmaConferenceController;->remove(Lcom/android/services/telephony/CdmaConnection;)V

    .line 1353
    :cond_2
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Removing connection from IMS conference controller: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1354
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mImsConferenceController:Lcom/android/services/telephony/ImsConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/ImsConferenceController;->remove(Landroid/telecom/Connection;)V

    goto :goto_0

    .line 1347
    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1348
    instance-of v0, p1, Lcom/android/services/telephony/CdmaConnection;

    .line 1347
    if-eqz v0, :cond_2

    .line 1349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Adding CDMA connection to conference controller: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1350
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mCdmaConferenceController:Lcom/android/services/telephony/CdmaConferenceController;

    move-object v0, p1

    check-cast v0, Lcom/android/services/telephony/CdmaConnection;

    invoke-virtual {v1, v0}, Lcom/android/services/telephony/CdmaConferenceController;->add(Lcom/android/services/telephony/CdmaConnection;)V

    .line 1351
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConferenceController;->remove(Landroid/telecom/Connection;)V

    goto :goto_1
.end method

.method public getFirstPhoneForEmergencyCall()Lcom/android/internal/telephony/Phone;
    .locals 11

    .prologue
    const/4 v10, 0x1

    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 1172
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

    invoke-interface {v1}, Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    .line 1173
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1174
    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v2, v1}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 1175
    if-eqz v1, :cond_0

    invoke-direct {p0, v1}, Lcom/android/services/telephony/TelephonyConnectionService;->isAvailableForEmergencyCalls(Lcom/android/internal/telephony/Phone;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1176
    return-object v1

    .line 1181
    :cond_0
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    invoke-interface {v1}, Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;->getPhoneCount()I

    move-result v4

    .line 1182
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    move v2, v3

    .line 1183
    :goto_0
    if-ge v2, v4, :cond_6

    .line 1184
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1, v2}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 1185
    if-nez v1, :cond_2

    .line 1183
    :cond_1
    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    .line 1189
    :cond_2
    invoke-direct {p0, v1}, Lcom/android/services/telephony/TelephonyConnectionService;->isAvailableForEmergencyCalls(Lcom/android/internal/telephony/Phone;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getFirstPhoneForEmergencyCall, radio on & in service, Phone Id:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1192
    return-object v1

    .line 1196
    :cond_3
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getRadioAccessFamily()I

    move-result v6

    .line 1197
    new-instance v7, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;

    invoke-direct {v7, v2, v6}, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;-><init>(II)V

    .line 1198
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1199
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "getFirstPhoneForEmergencyCall, RAF:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1200
    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    .line 1199
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1200
    const-string/jumbo v8, " saved for Phone Id:"

    .line 1199
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {p0, v6, v8}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1203
    iget-object v6, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

    invoke-interface {v6, v2}, Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;->getSimStateForSlotIdx(I)I

    move-result v6

    .line 1204
    const/4 v8, 0x2

    if-eq v6, v8, :cond_4

    .line 1205
    const/4 v8, 0x3

    if-ne v6, v8, :cond_5

    .line 1206
    :cond_4
    iput-boolean v10, v7, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    .line 1209
    :cond_5
    if-nez v0, :cond_1

    iget-object v6, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    invoke-interface {v6, v2}, Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;->hasIccCard(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "getFirstPhoneForEmergencyCall, SIM card inserted, Phone Id:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1215
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    .line 1214
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v6}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v0, v1

    goto/16 :goto_1

    .line 1219
    :cond_6
    if-nez v0, :cond_7

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1221
    const-string/jumbo v0, "getFirstPhoneForEmergencyCall, return default phone"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1222
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0

    .line 1225
    :cond_7
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 1227
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 1229
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v10, :cond_8

    .line 1230
    new-instance v2, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;

    invoke-direct {v2, v1, v0}, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;-><init>(ILjava/lang/Object;)V

    invoke-static {v5, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1271
    :cond_8
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;

    iget v0, v0, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    .line 1272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "getFirstPhoneForEmergencyCall, Using Phone Id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1273
    const-string/jumbo v2, "with highest capability"

    .line 1272
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1274
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v1, v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0

    .line 1277
    :cond_9
    return-object v0
.end method

.method public onAddParticipant(Landroid/telecom/Connection;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 924
    instance-of v0, p1, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 925
    check-cast p1, Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {p1, p2}, Lcom/android/services/telephony/TelephonyConnection;->performAddParticipant(Ljava/lang/String;)V

    .line 928
    :cond_0
    return-void
.end method

.method public onConference(Landroid/telecom/Connection;Landroid/telecom/Connection;)V
    .locals 3

    .prologue
    .line 890
    instance-of v0, p1, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 891
    check-cast p1, Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {p1, p2}, Lcom/android/services/telephony/TelephonyConnection;->performConference(Landroid/telecom/Connection;)V

    .line 898
    :goto_0
    return-void

    .line 892
    :cond_0
    instance-of v0, p2, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_1

    .line 893
    check-cast p2, Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {p2, p1}, Lcom/android/services/telephony/TelephonyConnection;->performConference(Landroid/telecom/Connection;)V

    goto :goto_0

    .line 895
    :cond_1
    const-string/jumbo v0, "onConference - cannot merge connections Connection1: %s, Connection2: %2"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 896
    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    .line 895
    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onCreate()V
    .locals 2

    .prologue
    .line 273
    invoke-super {p0}, Landroid/telecom/ConnectionService;->onCreate()V

    .line 274
    invoke-static {p0}, Lcom/android/services/telephony/Log;->initLogging(Landroid/content/Context;)V

    .line 275
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mExpectedComponentName:Landroid/content/ComponentName;

    .line 276
    new-instance v0, Lcom/android/services/telephony/EmergencyTonePlayer;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/EmergencyTonePlayer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyTonePlayer:Lcom/android/services/telephony/EmergencyTonePlayer;

    .line 277
    invoke-static {p0}, Lcom/android/services/telephony/TelecomAccountRegistry;->getInstance(Landroid/content/Context;)Lcom/android/services/telephony/TelecomAccountRegistry;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/services/telephony/TelecomAccountRegistry;->setTelephonyConnectionService(Lcom/android/services/telephony/TelephonyConnectionService;)V

    .line 278
    return-void
.end method

.method public onCreateConnectionComplete(Landroid/telecom/Connection;)V
    .locals 1

    .prologue
    .line 760
    instance-of v0, p1, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 761
    check-cast p1, Lcom/android/services/telephony/TelephonyConnection;

    .line 762
    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->maybeSendInternationalCallEvent(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 763
    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->maybeSendPhoneAccountUpdateEvent(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 765
    :cond_0
    return-void
.end method

.method public onCreateIncomingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onCreateIncomingConnection, request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 674
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 675
    invoke-direct {p0, v0, v3}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 676
    if-nez v1, :cond_0

    .line 680
    const-string/jumbo v0, "Phone is null"

    .line 679
    const/16 v1, 0x24

    .line 678
    invoke-static {v1, v0, v3}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 677
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 684
    :cond_0
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 685
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v2

    if-nez v2, :cond_1

    .line 686
    const-string/jumbo v0, "onCreateIncomingConnection, no ringing call"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 690
    const-string/jumbo v0, "Found no ringing call"

    .line 691
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 689
    const/4 v2, 0x1

    .line 688
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 687
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 695
    :cond_1
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    sget-object v4, Lcom/android/internal/telephony/Call$State;->WAITING:Lcom/android/internal/telephony/Call$State;

    if-ne v2, v4, :cond_2

    .line 696
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getLatestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v2

    .line 697
    :goto_0
    invoke-direct {p0, v2}, Lcom/android/services/telephony/TelephonyConnectionService;->isOriginalConnectionKnown(Lcom/android/internal/telephony/Connection;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 698
    const-string/jumbo v0, "onCreateIncomingConnection, original connection already registered"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 699
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 696
    :cond_2
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getEarliestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v2

    goto :goto_0

    .line 704
    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getVideoState()I

    move-result v7

    .line 709
    :goto_1
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v4

    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getTelecomCallId()Ljava/lang/String;

    move-result-object v5

    .line 710
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v6

    move-object v0, p0

    .line 708
    invoke-direct/range {v0 .. v7}, Lcom/android/services/telephony/TelephonyConnectionService;->createConnectionFor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Connection;ZLandroid/telecom/PhoneAccountHandle;Ljava/lang/String;Landroid/net/Uri;I)Lcom/android/services/telephony/TelephonyConnection;

    move-result-object v0

    .line 711
    invoke-direct {p0, p2, v2}, Lcom/android/services/telephony/TelephonyConnectionService;->handleIncomingRtt(Landroid/telecom/ConnectionRequest;Lcom/android/internal/telephony/Connection;)V

    .line 712
    if-nez v0, :cond_5

    .line 713
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    :cond_4
    move v7, v3

    .line 705
    goto :goto_1

    .line 715
    :cond_5
    return-object v0
.end method

.method public onCreateOutgoingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 13

    .prologue
    const v8, 0x7f0b0484

    const/4 v4, 0x7

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onCreateOutgoingConnection, request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 286
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 287
    if-eqz v0, :cond_1

    .line 288
    const-string/jumbo v1, "org.codeaurora.extra.SKIP_SCHEMA_PARSING"

    .line 287
    invoke-virtual {v0, v1, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 289
    const-string/jumbo v1, "org.codeaurora.extra.DIAL_CONFERENCE_URI"

    invoke-virtual {v0, v1, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 290
    :goto_0
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v1

    .line 291
    if-nez v0, :cond_2

    if-nez v1, :cond_2

    .line 292
    const-string/jumbo v0, "onCreateOutgoingConnection, handle is null"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 296
    const-string/jumbo v0, "No phone number supplied"

    .line 295
    const/16 v1, 0x26

    .line 294
    invoke-static {v1, v0, v7}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 293
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    :cond_0
    move v0, v6

    .line 287
    goto :goto_0

    :cond_1
    move v0, v7

    goto :goto_0

    .line 300
    :cond_2
    if-nez v1, :cond_3

    sget-object v1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 301
    :cond_3
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    .line 303
    const-string/jumbo v3, "voicemail"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 306
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    invoke-direct {p0, v0, v7}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 307
    if-nez v1, :cond_4

    .line 308
    const-string/jumbo v0, "onCreateOutgoingConnection, phone is null"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 312
    const-string/jumbo v0, "Phone is null"

    .line 311
    const/16 v1, 0x12

    .line 310
    invoke-static {v1, v0, v7}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 309
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 315
    :cond_4
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object v0

    .line 316
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 317
    const-string/jumbo v0, "onCreateOutgoingConnection, no voicemail number set."

    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 321
    const-string/jumbo v0, "Voicemail scheme provided but no voicemail number set."

    .line 322
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 320
    const/16 v2, 0x28

    .line 319
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 318
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 326
    :cond_5
    const-string/jumbo v1, "tel"

    invoke-static {v1, v0, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 373
    :goto_1
    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->isLocalEmergencyNumber(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 374
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v2

    invoke-direct {p0, v2, v7}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 379
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    if-eqz v2, :cond_d

    .line 381
    :cond_6
    invoke-static {p0, v0}, Landroid/telephony/PhoneNumberUtils;->convertToEmergencyNumber(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 383
    const-string/jumbo v0, "onCreateOutgoingConnection, converted to emergency number"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 385
    const-string/jumbo v0, "tel"

    invoke-static {v0, v2, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v4, v1

    .line 391
    :goto_2
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-eqz v0, :cond_f

    .line 392
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/borqs/internal/TelephonyExtManager;->getInstance(Landroid/content/Context;)Lorg/borqs/internal/TelephonyExtManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/borqs/internal/TelephonyExtManager;->getCurrentPcoValue()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_e

    move v0, v6

    .line 394
    :goto_3
    invoke-static {v2}, Lcom/android/phone/PhoneUtils;->isLocalEmergencyNumber(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    move v3, v0

    .line 396
    :goto_4
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 397
    const-string/jumbo v5, "airplane_mode_on"

    .line 396
    invoke-static {v1, v5, v7}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_11

    move v1, v6

    .line 399
    :goto_5
    if-eqz v3, :cond_12

    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->isRadioOn()Z

    move-result v5

    if-eqz v5, :cond_7

    if-nez v1, :cond_7

    if-eqz v0, :cond_12

    .line 403
    :cond_7
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v10

    .line 405
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v5

    move-object v0, p0

    move-object v1, p2

    .line 404
    invoke-direct/range {v0 .. v5}, Lcom/android/services/telephony/TelephonyConnectionService;->getTelephonyConnection(Landroid/telecom/ConnectionRequest;Ljava/lang/String;ZLandroid/net/Uri;Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;

    move-result-object v7

    .line 406
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyCallHelper:Lcom/android/services/telephony/EmergencyCallHelper;

    if-nez v0, :cond_8

    .line 407
    new-instance v0, Lcom/android/services/telephony/EmergencyCallHelper;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/EmergencyCallHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyCallHelper:Lcom/android/services/telephony/EmergencyCallHelper;

    .line 409
    :cond_8
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mEmergencyCallHelper:Lcom/android/services/telephony/EmergencyCallHelper;

    new-instance v5, Lcom/android/services/telephony/TelephonyConnectionService$6;

    move-object v6, p0

    move-object v8, p2

    move v9, v3

    move-object v11, v2

    move-object v12, v4

    invoke-direct/range {v5 .. v12}, Lcom/android/services/telephony/TelephonyConnectionService$6;-><init>(Lcom/android/services/telephony/TelephonyConnectionService;Landroid/telecom/Connection;Landroid/telecom/ConnectionRequest;ZILjava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v5}, Lcom/android/services/telephony/EmergencyCallHelper;->enableEmergencyCalling(Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V

    .line 468
    return-object v7

    .line 328
    :cond_9
    if-nez v0, :cond_a

    const-string/jumbo v3, "tel"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_a

    .line 329
    const-string/jumbo v0, "onCreateOutgoingConnection, Handle %s is not type tel"

    new-array v1, v6, [Ljava/lang/Object;

    aput-object v2, v1, v7

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 333
    const-string/jumbo v0, "Handle scheme is not type tel"

    .line 331
    invoke-static {v4, v0, v7}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 330
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 337
    :cond_a
    invoke-virtual {v1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    .line 338
    if-nez v0, :cond_b

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 339
    const-string/jumbo v0, "onCreateOutgoingConnection, unable to parse number"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 343
    const-string/jumbo v0, "Unable to parse number"

    .line 341
    invoke-static {v4, v0, v7}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 340
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 347
    :cond_b
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    invoke-direct {p0, v0, v7}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 348
    if-eqz v3, :cond_c

    sget-object v0, Lcom/android/services/telephony/TelephonyConnectionService;->CDMA_ACTIVATION_CODE_REGEX_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 354
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v4, "carrier_config"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 353
    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 355
    if-eqz v0, :cond_18

    .line 356
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 357
    const-string/jumbo v4, "disable_cdma_activation_code_bool"

    .line 356
    invoke-virtual {v0, v4}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 360
    :goto_6
    if-eqz v0, :cond_17

    .line 365
    const-string/jumbo v0, "Tried to dial *228"

    .line 366
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 363
    const/16 v2, 0x31

    .line 362
    invoke-static {v2, v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 361
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    :cond_c
    move-object v0, v2

    .line 348
    goto/16 :goto_1

    :cond_d
    move-object v2, v0

    move-object v4, v1

    .line 380
    goto/16 :goto_2

    :cond_e
    move v0, v7

    .line 392
    goto/16 :goto_3

    :cond_f
    move v0, v7

    .line 391
    goto/16 :goto_3

    :cond_10
    move v3, v6

    .line 394
    goto/16 :goto_4

    :cond_11
    move v1, v7

    .line 396
    goto/16 :goto_5

    .line 470
    :cond_12
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->canAddCall()Z

    move-result v0

    if-nez v0, :cond_13

    xor-int/lit8 v0, v3, 0x1

    if-eqz v0, :cond_13

    .line 471
    const-string/jumbo v0, "onCreateOutgoingConnection, cannot add call ."

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 473
    new-instance v0, Landroid/telecom/DisconnectCause;

    .line 474
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 476
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 478
    const-string/jumbo v3, "Add call restricted due to ongoing video call"

    .line 473
    invoke-direct {v0, v6, v1, v2, v3}, Landroid/telecom/DisconnectCause;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 472
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 482
    :cond_13
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v5

    move-object v0, p0

    move-object v1, p2

    .line 483
    invoke-direct/range {v0 .. v5}, Lcom/android/services/telephony/TelephonyConnectionService;->getTelephonyConnection(Landroid/telecom/ConnectionRequest;Ljava/lang/String;ZLandroid/net/Uri;Lcom/android/internal/telephony/Phone;)Landroid/telecom/Connection;

    move-result-object v1

    .line 487
    instance-of v0, v1, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_15

    .line 488
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 489
    const-string/jumbo v2, "android.telecom.extra.USE_ASSISTED_DIALING"

    .line 488
    invoke-virtual {v0, v2, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_14

    move-object v0, v1

    .line 490
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/services/telephony/TelephonyConnection;->setIsUsingAssistedDialing(Ljava/lang/Boolean;)V

    :cond_14
    move-object v0, v1

    .line 492
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    invoke-direct {p0, v0, v5, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->placeOutgoingConnection(Lcom/android/services/telephony/TelephonyConnection;Lcom/android/internal/telephony/Phone;Landroid/telecom/ConnectionRequest;)V

    .line 494
    :cond_15
    return-object v1

    :cond_16
    move-object v2, v0

    move-object v4, v1

    goto/16 :goto_2

    :cond_17
    move-object v0, v2

    goto/16 :goto_1

    :cond_18
    move v0, v7

    goto/16 :goto_6
.end method

.method public onCreateUnknownConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v2, 0x0

    .line 777
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onCreateUnknownConnection, request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 780
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 781
    invoke-direct {p0, v0, v7}, Lcom/android/services/telephony/TelephonyConnectionService;->getPhoneForAccount(Landroid/telecom/PhoneAccountHandle;Z)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 782
    if-nez v1, :cond_0

    .line 786
    const-string/jumbo v0, "Phone is null"

    .line 785
    const/16 v1, 0x24

    .line 784
    invoke-static {v1, v0, v7}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    .line 783
    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 789
    :cond_0
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 791
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 795
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz v3, :cond_1

    .line 796
    const-string/jumbo v0, "android.telephony.ImsExternalCallTracker.extra.EXTERNAL_CALL_ID"

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    .line 795
    if-eqz v0, :cond_1

    .line 798
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 799
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getExternalCallTracker()Lcom/android/internal/telephony/imsphone/ImsExternalCallTracker;

    move-result-object v0

    .line 800
    const-string/jumbo v5, "android.telephony.ImsExternalCallTracker.extra.EXTERNAL_CALL_ID"

    .line 801
    const/4 v6, -0x1

    .line 800
    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 803
    if-eqz v0, :cond_1

    .line 805
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/imsphone/ImsExternalCallTracker;->getConnectionById(I)Lcom/android/internal/telephony/Connection;

    move-result-object v0

    .line 807
    if-eqz v0, :cond_1

    .line 808
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 813
    :cond_1
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 814
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 815
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hasConnections()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 816
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getConnections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 818
    :cond_2
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 819
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v3

    sget-object v5, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    if-eq v3, v5, :cond_3

    .line 820
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hasConnections()Z

    move-result v3

    .line 819
    if-eqz v3, :cond_3

    .line 821
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getConnections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 823
    :cond_3
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 824
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 825
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v3

    sget-object v5, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    if-eq v3, v5, :cond_4

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hasConnections()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 827
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getConnections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 830
    :cond_4
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 831
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hasConnections()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 832
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getConnections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 837
    :cond_5
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Connection;

    .line 838
    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnectionService;->isOriginalConnectionKnown(Lcom/android/internal/telephony/Connection;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 840
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onCreateUnknownConnection: conn = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v2, v0

    .line 845
    :cond_7
    if-nez v2, :cond_8

    .line 846
    const-string/jumbo v0, "onCreateUnknownConnection, did not find previously unknown connection."

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 847
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 852
    :cond_8
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getVideoState()I

    move-result v7

    .line 857
    :cond_9
    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->isIncoming()Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    .line 858
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v4

    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getTelecomCallId()Ljava/lang/String;

    move-result-object v5

    .line 859
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v6

    move-object v0, p0

    .line 856
    invoke-direct/range {v0 .. v7}, Lcom/android/services/telephony/TelephonyConnectionService;->createConnectionFor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Connection;ZLandroid/telecom/PhoneAccountHandle;Ljava/lang/String;Landroid/net/Uri;I)Lcom/android/services/telephony/TelephonyConnection;

    move-result-object v0

    .line 861
    if-nez v0, :cond_a

    .line 862
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 864
    :cond_a
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->updateState()V

    .line 865
    return-object v0
.end method

.method public removeConnection(Landroid/telecom/Connection;)V
    .locals 2

    .prologue
    .line 1310
    invoke-super {p0, p1}, Landroid/telecom/ConnectionService;->removeConnection(Landroid/telecom/Connection;)V

    .line 1311
    instance-of v0, p1, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 1312
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 1313
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->removeTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;

    move-object v0, p1

    .line 1314
    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConnectionService;->removeConnectionRemovedListener(Lcom/android/services/telephony/TelephonyConnectionService$ConnectionRemovedListener;)V

    .line 1315
    check-cast p1, Lcom/android/services/telephony/TelephonyConnection;

    invoke-direct {p0, p1}, Lcom/android/services/telephony/TelephonyConnectionService;->fireOnConnectionRemoved(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 1317
    :cond_0
    return-void
.end method

.method public setPhoneFactoryProxy(Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;)V
    .locals 0

    .prologue
    .line 236
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mPhoneFactoryProxy:Lcom/android/services/telephony/TelephonyConnectionService$PhoneFactoryProxy;

    .line 237
    return-void
.end method

.method public setSubscriptionManagerProxy(Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;)V
    .locals 0

    .prologue
    .line 226
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mSubscriptionManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$SubscriptionManagerProxy;

    .line 227
    return-void
.end method

.method public setTelephonyManagerProxy(Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;)V
    .locals 0

    .prologue
    .line 231
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyManagerProxy:Lcom/android/services/telephony/TelephonyConnectionService$TelephonyManagerProxy;

    .line 232
    return-void
.end method

.method public triggerConferenceRecalculate()V
    .locals 1

    .prologue
    .line 769
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConferenceController;->shouldRecalculate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 770
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnectionService;->mTelephonyConferenceController:Lcom/android/services/telephony/TelephonyConferenceController;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConferenceController;->recalculate()V

    .line 772
    :cond_0
    return-void
.end method
