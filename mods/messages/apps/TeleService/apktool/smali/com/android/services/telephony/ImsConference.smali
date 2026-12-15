.class public Lcom/android/services/telephony/ImsConference;
.super Landroid/telecom/Conference;
.source "ImsConference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/ImsConference$1;,
        Lcom/android/services/telephony/ImsConference$2;,
        Lcom/android/services/telephony/ImsConference$3;,
        Lcom/android/services/telephony/ImsConference$4;
    }
.end annotation


# instance fields
.field private mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

.field private mConferenceHostAddress:[Landroid/net/Uri;

.field private final mConferenceHostListener:Landroid/telecom/Connection$Listener;

.field private mConferenceHostPhoneAccountHandle:Landroid/telecom/PhoneAccountHandle;

.field private final mConferenceParticipantConnections:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/util/Pair",
            "<",
            "Landroid/net/Uri;",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/android/services/telephony/ConferenceParticipantConnection;",
            ">;"
        }
    .end annotation
.end field

.field private mHandler:Landroid/os/Handler;

.field private final mParticipantListener:Landroid/telecom/Connection$Listener;

.field private mPendingParticipantsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTelecomAccountRegistry:Lcom/android/services/telephony/TelecomAccountRegistry;

.field private final mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

.field private mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

.field private final mUpdateSyncRoot:Ljava/lang/Object;


# direct methods
.method static synthetic -get0(Lcom/android/services/telephony/ImsConference;)Lcom/android/services/telephony/TelephonyConnection;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/services/telephony/ImsConference;IIZ)I
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Lcom/android/services/telephony/ImsConference;->applyHostCapabilities(IIZ)I

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/services/telephony/ImsConference;II)I
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/ImsConference;->applyHostProperties(II)I

    move-result v0

    return v0
.end method

.method static synthetic -wrap2(Lcom/android/services/telephony/ImsConference;Lcom/android/services/telephony/TelephonyConnection;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/ImsConference;->handleConferenceParticipantsUpdate(Lcom/android/services/telephony/TelephonyConnection;Ljava/util/List;)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/services/telephony/ImsConference;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->handleOriginalConnectionChange()V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/services/telephony/ImsConference;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/ImsConference;->processAddParticipantResponse(Z)V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/services/telephony/ImsConference;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/ImsConference;->processAddParticipantsList(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/services/telephony/ImsConference;Lcom/android/services/telephony/ConferenceParticipantConnection;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/ImsConference;->removeConferenceParticipant(Lcom/android/services/telephony/ConferenceParticipantConnection;)V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/services/telephony/ImsConference;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->updateManageConference()V

    return-void
.end method

.method static synthetic -wrap8(Lcom/android/services/telephony/ImsConference;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->updateStatusHints()V

    return-void
.end method

.method public constructor <init>(Lcom/android/services/telephony/TelecomAccountRegistry;Lcom/android/services/telephony/TelephonyConnectionServiceProxy;Lcom/android/services/telephony/TelephonyConnection;Landroid/telecom/PhoneAccountHandle;)V
    .locals 4

    .prologue
    .line 338
    invoke-direct {p0, p4}, Landroid/telecom/Conference;-><init>(Landroid/telecom/PhoneAccountHandle;)V

    .line 81
    new-instance v0, Lcom/android/services/telephony/ImsConference$1;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/ImsConference$1;-><init>(Lcom/android/services/telephony/ImsConference;)V

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mParticipantListener:Landroid/telecom/Connection$Listener;

    .line 102
    new-instance v0, Lcom/android/services/telephony/ImsConference$2;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/ImsConference$2;-><init>(Lcom/android/services/telephony/ImsConference;)V

    .line 101
    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    .line 116
    new-instance v0, Lcom/android/services/telephony/ImsConference$3;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/ImsConference$3;-><init>(Lcom/android/services/telephony/ImsConference;)V

    .line 115
    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostListener:Landroid/telecom/Connection$Listener;

    .line 241
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    .line 250
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mUpdateSyncRoot:Ljava/lang/Object;

    .line 256
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    .line 258
    new-instance v0, Lcom/android/services/telephony/ImsConference$4;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/services/telephony/ImsConference$4;-><init>(Lcom/android/services/telephony/ImsConference;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mHandler:Landroid/os/Handler;

    .line 340
    iput-object p1, p0, Lcom/android/services/telephony/ImsConference;->mTelecomAccountRegistry:Lcom/android/services/telephony/TelecomAccountRegistry;

    .line 344
    invoke-virtual {p3}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getConnectTime()J

    move-result-wide v0

    .line 345
    invoke-virtual {p3}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getConnectTimeReal()J

    move-result-wide v2

    .line 346
    invoke-virtual {p0, v0, v1}, Lcom/android/services/telephony/ImsConference;->setConnectionTime(J)V

    .line 347
    invoke-virtual {p0, v2, v3}, Lcom/android/services/telephony/ImsConference;->setConnectionElapsedTime(J)V

    .line 349
    invoke-virtual {p3, v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->setConnectTimeMillis(J)V

    .line 350
    invoke-virtual {p3, v2, v3}, Lcom/android/services/telephony/TelephonyConnection;->setConnectElapsedTimeMillis(J)V

    .line 352
    iput-object p2, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    .line 353
    invoke-direct {p0, p3}, Lcom/android/services/telephony/ImsConference;->setConferenceHost(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 355
    const v0, 0x2200040

    .line 358
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->canHoldImsCalls()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 359
    const v0, 0x2200043

    .line 362
    :cond_0
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v1

    .line 363
    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v2}, Lcom/android/services/telephony/TelephonyConnection;->isCarrierVideoConferencingSupported()Z

    move-result v2

    .line 361
    invoke-direct {p0, v0, v1, v2}, Lcom/android/services/telephony/ImsConference;->applyHostCapabilities(IIZ)I

    move-result v0

    .line 364
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setConnectionCapabilities(I)V

    .line 366
    return-void
.end method

.method private addParticipantInternal(Ljava/lang/String;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 543
    :try_start_0
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 544
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onAddParticipant mConferenceHost = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 545
    const-string/jumbo v2, " Phone = "

    .line 544
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Landroid/telecom/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 546
    if-eqz v0, :cond_1

    .line 548
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 547
    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->addParticipant(Ljava/lang/String;Landroid/os/Message;)V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 549
    const/4 v0, 0x1

    return v0

    .line 551
    :catch_0
    move-exception v0

    .line 552
    const-string/jumbo v1, "Exception thrown trying to add a participant into conference"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Landroid/telecom/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 554
    :cond_1
    return v3
.end method

.method private applyHostCapabilities(IIZ)I
    .locals 7

    .prologue
    const/high16 v6, 0x800000

    const/16 v2, 0x300

    const/high16 v5, 0x80000

    const/16 v4, 0xc00

    const/4 v1, 0x0

    .line 381
    invoke-static {p2, v2}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v0

    .line 379
    invoke-direct {p0, p1, v2, v0}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 383
    if-eqz p3, :cond_0

    .line 386
    invoke-static {p2, v4}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v2

    .line 384
    invoke-direct {p0, v0, v4, v2}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 389
    invoke-static {p2, v5}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v2

    .line 387
    invoke-direct {p0, v0, v5, v2}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 402
    :goto_0
    invoke-static {p2, v6}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v2

    .line 400
    invoke-direct {p0, v0, v6, v2}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v2

    .line 406
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoPauseSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->isVideoCapable()Z

    move-result v0

    .line 405
    :goto_1
    const/high16 v1, 0x100000

    .line 404
    invoke-direct {p0, v2, v1, v0}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 408
    return v0

    .line 393
    :cond_0
    const-string/jumbo v2, "applyHostCapabilities : video conferencing not supported"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 394
    invoke-direct {p0, v0, v4, v1}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 396
    invoke-direct {p0, v0, v5, v1}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 406
    goto :goto_1
.end method

.method private applyHostProperties(II)I
    .locals 4

    .prologue
    const/16 v3, 0x10

    const/16 v2, 0x8

    const/4 v1, 0x4

    .line 421
    invoke-static {p2, v1}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v0

    .line 419
    invoke-direct {p0, p1, v1, v0}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 425
    invoke-static {p2, v2}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v1

    .line 423
    invoke-direct {p0, v0, v2, v1}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 429
    invoke-static {p2, v3}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v1

    .line 427
    invoke-direct {p0, v0, v3, v1}, Lcom/android/services/telephony/ImsConference;->changeBitmask(IIZ)I

    move-result v0

    .line 431
    return v0
.end method

.method private canHoldImsCalls()Z
    .locals 2

    .prologue
    .line 1130
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1132
    if-eqz v0, :cond_0

    const-string/jumbo v1, "allow_hold_in_ims_call"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private changeBitmask(IIZ)I
    .locals 1

    .prologue
    .line 623
    if-eqz p3, :cond_0

    .line 624
    or-int v0, p1, p2

    return v0

    .line 626
    :cond_0
    not-int v0, p2

    and-int/2addr v0, p1

    return v0
.end method

.method private createConferenceParticipantConnection(Lcom/android/services/telephony/TelephonyConnection;Landroid/telecom/ConferenceParticipant;)V
    .locals 6

    .prologue
    .line 842
    new-instance v0, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 843
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    .line 842
    invoke-direct {v0, v1, p2}, Lcom/android/services/telephony/ConferenceParticipantConnection;-><init>(Lcom/android/internal/telephony/Connection;Landroid/telecom/ConferenceParticipant;)V

    .line 844
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mParticipantListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/ConferenceParticipantConnection;->addConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 845
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getConnectTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/services/telephony/ConferenceParticipantConnection;->setConnectTimeMillis(J)V

    .line 847
    const-string/jumbo v1, "createConferenceParticipantConnection: participant=%s, connection=%s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 848
    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v3, 0x1

    aput-object v0, v2, v3

    .line 847
    invoke-static {p0, v1, v2}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 850
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mUpdateSyncRoot:Ljava/lang/Object;

    monitor-enter v1

    .line 851
    :try_start_0
    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    new-instance v3, Landroid/util/Pair;

    invoke-virtual {p2}, Landroid/telecom/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v4

    .line 852
    invoke-virtual {p2}, Landroid/telecom/ConferenceParticipant;->getEndpoint()Landroid/net/Uri;

    move-result-object v5

    .line 851
    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 855
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostPhoneAccountHandle:Landroid/telecom/PhoneAccountHandle;

    invoke-interface {v1, v2, v0, p0}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->addExistingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/Connection;Landroid/telecom/Conference;)V

    .line 857
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->addConnection(Landroid/telecom/Connection;)Z

    .line 858
    return-void

    .line 850
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private disconnectConferenceParticipants()V
    .locals 5

    .prologue
    .line 879
    const-string/jumbo v0, "disconnectConferenceParticipants"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 881
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mUpdateSyncRoot:Ljava/lang/Object;

    monitor-enter v1

    .line 883
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    .line 882
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 885
    iget-object v3, p0, Lcom/android/services/telephony/ImsConference;->mParticipantListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {v0, v3}, Lcom/android/services/telephony/ConferenceParticipantConnection;->removeConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 888
    new-instance v3, Landroid/telecom/DisconnectCause;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {v0, v3}, Lcom/android/services/telephony/ConferenceParticipantConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 889
    iget-object v3, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v3, v0}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->removeConnection(Landroid/telecom/Connection;)V

    .line 890
    invoke-virtual {v0}, Lcom/android/services/telephony/ConferenceParticipantConnection;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 881
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 892
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    .line 894
    return-void
.end method

.method private getCarrierConfig()Landroid/os/PersistableBundle;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1136
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 1137
    return-object v1

    .line 1140
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1141
    if-nez v0, :cond_1

    .line 1142
    return-object v1

    .line 1144
    :cond_1
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method private handleConferenceParticipantsUpdate(Lcom/android/services/telephony/TelephonyConnection;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/services/telephony/TelephonyConnection;",
            "Ljava/util/List",
            "<",
            "Landroid/telecom/ConferenceParticipant;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 738
    if-nez p2, :cond_0

    .line 739
    return-void

    .line 742
    :cond_0
    const-string/jumbo v0, "handleConferenceParticipantsUpdate: size=%d"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 748
    iget-object v5, p0, Lcom/android/services/telephony/ImsConference;->mUpdateSyncRoot:Ljava/lang/Object;

    monitor-enter v5

    .line 751
    :try_start_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 752
    new-instance v7, Ljava/util/HashSet;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v7, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 755
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v2, v4

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/ConferenceParticipant;

    .line 756
    new-instance v1, Landroid/util/Pair;

    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v9

    .line 757
    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getEndpoint()Landroid/net/Uri;

    move-result-object v10

    .line 756
    invoke-direct {v1, v9, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 759
    invoke-virtual {v7, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 760
    iget-object v9, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v9, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 765
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 766
    if-eqz v1, :cond_a

    .line 767
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 768
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 769
    invoke-static {v9, v1}, Landroid/telephony/SubscriptionManager;->getResourcesForSubId(Landroid/content/Context;I)Landroid/content/res/Resources;

    move-result-object v1

    .line 770
    const v9, 0x7f0e002b

    .line 769
    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    .line 772
    :goto_1
    iget-object v9, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostAddress:[Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Lcom/android/services/telephony/ImsConference;->isParticipantHost([Landroid/net/Uri;Landroid/net/Uri;)Z

    move-result v9

    if-eqz v9, :cond_1

    if-eqz v1, :cond_2

    .line 773
    :cond_1
    invoke-virtual {p1}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 774
    const-string/jumbo v1, "Create participant connection, participant = %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    invoke-static {p0, v1, v2}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 775
    invoke-direct {p0, p1, v0}, Lcom/android/services/telephony/ImsConference;->createConferenceParticipantConnection(Lcom/android/services/telephony/TelephonyConnection;Landroid/telecom/ConferenceParticipant;)V

    .line 776
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v0, v3

    :goto_2
    move v2, v0

    goto :goto_0

    :cond_2
    move v0, v2

    .line 773
    goto :goto_2

    .line 781
    :cond_3
    iget-object v9, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v9, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 782
    const-string/jumbo v9, "handleConferenceParticipantsUpdate: updateState, participant = %s"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    .line 783
    const/4 v11, 0x0

    aput-object v0, v10, v11

    .line 782
    invoke-static {p0, v9, v10}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 784
    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getState()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/services/telephony/ConferenceParticipantConnection;->updateState(I)V

    move v0, v2

    goto :goto_2

    .line 789
    :cond_4
    if-eqz v2, :cond_5

    .line 791
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/ConferenceParticipant;

    .line 793
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    new-instance v8, Landroid/util/Pair;

    .line 794
    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v9

    .line 795
    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getEndpoint()Landroid/net/Uri;

    move-result-object v10

    .line 793
    invoke-direct {v8, v9, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 796
    invoke-virtual {v0}, Landroid/telecom/ConferenceParticipant;->getState()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/services/telephony/ConferenceParticipantConnection;->updateState(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 748
    :catchall_0
    move-exception v0

    monitor-exit v5

    throw v0

    .line 803
    :cond_5
    :try_start_1
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v4

    .line 804
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 806
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 808
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 809
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/ConferenceParticipantConnection;

    .line 810
    new-instance v1, Landroid/telecom/DisconnectCause;

    const/4 v4, 0x4

    invoke-direct {v1, v4}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/ConferenceParticipantConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 811
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mParticipantListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/ConferenceParticipantConnection;->removeConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 812
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v1, v0}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->removeConnection(Landroid/telecom/Connection;)V

    .line 813
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->removeConnection(Landroid/telecom/Connection;)V

    .line 814
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    move v0, v3

    :goto_5
    move v1, v0

    goto :goto_4

    .line 821
    :cond_6
    if-nez v2, :cond_7

    if-eqz v1, :cond_8

    .line 822
    :cond_7
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->updateManageConference()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_8
    monitor-exit v5

    .line 825
    return-void

    :cond_9
    move v0, v1

    goto :goto_5

    :cond_a
    move v1, v4

    goto/16 :goto_1
.end method

.method private handleOriginalConnectionChange()V
    .locals 7

    .prologue
    const/4 v5, 0x5

    const/4 v6, 0x1

    const/4 v4, 0x0

    const/4 v1, 0x0

    .line 967
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 968
    const-string/jumbo v0, "handleOriginalConnectionChange; conference host missing."

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 969
    return-void

    .line 973
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v2

    .line 975
    if-eqz v2, :cond_2

    .line 976
    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result v0

    if-eq v0, v5, :cond_2

    .line 978
    const-string/jumbo v0, "handleOriginalConnectionChange : handover from IMS connection to new connection: %s"

    .line 977
    new-array v3, v6, [Ljava/lang/Object;

    .line 979
    aput-object v2, v3, v4

    .line 977
    invoke-static {p0, v0, v3}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 982
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 983
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-ne v0, v5, :cond_3

    .line 984
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 988
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 997
    :goto_0
    iget-object v3, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v3}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    if-ne v3, v6, :cond_1

    .line 998
    const-string/jumbo v3, "handleOriginalConnectionChange : SRVCC to GSM"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p0, v3, v4}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 999
    new-instance v3, Lcom/android/services/telephony/GsmConnection;

    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getTelecomCallId()Ljava/lang/String;

    move-result-object v4

    .line 1000
    iget-object v5, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v5}, Lcom/android/services/telephony/TelephonyConnection;->isOutgoingCall()Z

    move-result v5

    .line 999
    invoke-direct {v3, v2, v4, v5}, Lcom/android/services/telephony/GsmConnection;-><init>(Lcom/android/internal/telephony/Connection;Ljava/lang/String;Z)V

    .line 1002
    invoke-virtual {v3, v6}, Lcom/android/services/telephony/GsmConnection;->setConferenceSupported(Z)V

    .line 1003
    invoke-virtual {v3}, Lcom/android/services/telephony/GsmConnection;->updateState()V

    .line 1005
    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getConnectTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/android/services/telephony/GsmConnection;->setConnectTimeMillis(J)V

    .line 1006
    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v2, v0, v3}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->addExistingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/Connection;)V

    .line 1007
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v0, v3}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->addConnectionToConferenceController(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 1009
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {v0, v2}, Lcom/android/services/telephony/TelephonyConnection;->removeConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 1010
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    invoke-virtual {v0, v2}, Lcom/android/services/telephony/TelephonyConnection;->removeTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;

    .line 1011
    iput-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    .line 1012
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1013
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->disconnectConferenceParticipants()V

    .line 1014
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->destroy()V

    .line 1017
    :cond_2
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->updateStatusHints()V

    .line 1018
    return-void

    .line 993
    :cond_3
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 992
    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    goto :goto_0

    :cond_4
    move-object v0, v1

    goto :goto_0
.end method

.method private isParticipantHost([Landroid/net/Uri;Landroid/net/Uri;)Z
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v2, 0x0

    .line 908
    if-eqz p1, :cond_0

    array-length v0, p1

    if-nez v0, :cond_1

    .line 909
    :cond_0
    const-string/jumbo v0, "isParticipantHost(N) : host or participant uri null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 910
    return v2

    .line 908
    :cond_1
    if-eqz p2, :cond_0

    .line 926
    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 927
    const-string/jumbo v1, "[@;:]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 929
    array-length v1, v0

    if-nez v1, :cond_2

    .line 930
    const-string/jumbo v0, "isParticipantHost(N) : no number in participant handle"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 931
    return v2

    .line 933
    :cond_2
    aget-object v3, v0, v2

    .line 935
    array-length v4, p1

    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_6

    aget-object v0, p1, v1

    .line 936
    if-nez v0, :cond_4

    .line 935
    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 941
    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v5

    .line 946
    invoke-static {v5, v3}, Landroid/telephony/PhoneNumberUtils;->compare(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    .line 948
    const-string/jumbo v7, "isParticipantHost(%s) : host: %s, participant %s"

    const/4 v0, 0x3

    new-array v8, v0, [Ljava/lang/Object;

    if-eqz v6, :cond_5

    const-string/jumbo v0, "Y"

    :goto_1
    aput-object v0, v8, v2

    .line 949
    invoke-static {v5}, Landroid/telecom/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v8, v9

    invoke-static {v3}, Landroid/telecom/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x2

    aput-object v0, v8, v5

    .line 948
    invoke-static {p0, v7, v8}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 951
    if-eqz v6, :cond_3

    .line 952
    return v9

    .line 948
    :cond_5
    const-string/jumbo v0, "N"

    goto :goto_1

    .line 955
    :cond_6
    return v2
.end method

.method private isVideoCapable()Z
    .locals 2

    .prologue
    .line 1070
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v0

    .line 1071
    const/16 v1, 0x300

    invoke-static {v0, v1}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1072
    const/16 v1, 0xc00

    invoke-static {v0, v1}, Lcom/android/services/telephony/ImsConference;->can(II)Z

    move-result v0

    .line 1071
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private processAddParticipantResponse(Z)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processAddParticipantResponse: success = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " pending = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 309
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 308
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 311
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 312
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->processNextParticipant()V

    .line 314
    :cond_0
    return-void
.end method

.method private processAddParticipantsList(Ljava/lang/String;)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 278
    const-string/jumbo v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 279
    if-nez v2, :cond_0

    move v0, v1

    .line 280
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processAddParticipantsList: no of particpants = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 281
    const-string/jumbo v4, " pending = "

    .line 280
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 281
    iget-object v4, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 280
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v3, v4}, Landroid/telecom/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 282
    if-lez v0, :cond_2

    .line 283
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3

    .line 285
    const/4 v0, 0x1

    .line 287
    :goto_1
    array-length v3, v2

    :goto_2
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    .line 288
    iget-object v5, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 279
    :cond_0
    array-length v0, v2

    goto :goto_0

    .line 290
    :cond_1
    if-eqz v0, :cond_2

    .line 291
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->processNextParticipant()V

    .line 294
    :cond_2
    return-void

    :cond_3
    move v0, v1

    goto :goto_1
.end method

.method private processNextParticipant()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 297
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 298
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/services/telephony/ImsConference;->addParticipantInternal(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 299
    const-string/jumbo v0, "processNextParticipant: sent request"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 305
    :cond_0
    :goto_0
    return-void

    .line 301
    :cond_1
    const-string/jumbo v0, "processNextParticipant: failed. Clear pending list."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 302
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mPendingParticipantsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    goto :goto_0
.end method

.method private removeConferenceParticipant(Lcom/android/services/telephony/ConferenceParticipantConnection;)V
    .locals 3

    .prologue
    .line 866
    const-string/jumbo v0, "removeConferenceParticipant: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 868
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mParticipantListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {p1, v0}, Lcom/android/services/telephony/ConferenceParticipantConnection;->removeConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 869
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mUpdateSyncRoot:Ljava/lang/Object;

    monitor-enter v1

    .line 870
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/android/services/telephony/ConferenceParticipantConnection;->getUserEntity()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 872
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v0, p1}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->removeConnection(Landroid/telecom/Connection;)V

    .line 873
    return-void

    .line 869
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private setConferenceHost(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 3

    .prologue
    .line 682
    sget-boolean v0, Landroid/telecom/Log;->VERBOSE:Z

    if-eqz v0, :cond_0

    .line 683
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setConferenceHost "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 686
    :cond_0
    iput-object p1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    .line 691
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 692
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 695
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 697
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v1

    .line 696
    iput-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostPhoneAccountHandle:Landroid/telecom/PhoneAccountHandle;

    .line 698
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mTelecomAccountRegistry:Lcom/android/services/telephony/TelecomAccountRegistry;

    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostPhoneAccountHandle:Landroid/telecom/PhoneAccountHandle;

    invoke-virtual {v1, v2}, Lcom/android/services/telephony/TelecomAccountRegistry;->getAddress(Landroid/telecom/PhoneAccountHandle;)Landroid/net/Uri;

    move-result-object v1

    .line 700
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 703
    if-eqz v1, :cond_1

    .line 704
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 708
    :cond_1
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCurrentSubscriberUris()[Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 710
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCurrentSubscriberUris()[Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 709
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 713
    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Landroid/net/Uri;

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostAddress:[Landroid/net/Uri;

    .line 714
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostAddress:[Landroid/net/Uri;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/Uri;

    iput-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostAddress:[Landroid/net/Uri;

    .line 717
    :cond_3
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHostListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->addConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 718
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mTelephonyConnectionListener:Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConnection;->addTelephonyConnectionListener(Lcom/android/services/telephony/TelephonyConnection$TelephonyConnectionListener;)Lcom/android/services/telephony/TelephonyConnection;

    .line 719
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getConnectionCapabilities()I

    move-result v0

    .line 720
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionCapabilities()I

    move-result v1

    .line 721
    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v2}, Lcom/android/services/telephony/TelephonyConnection;->isCarrierVideoConferencingSupported()Z

    move-result v2

    .line 719
    invoke-direct {p0, v0, v1, v2}, Lcom/android/services/telephony/ImsConference;->applyHostCapabilities(IIZ)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setConnectionCapabilities(I)V

    .line 722
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getConnectionProperties()I

    move-result v0

    .line 723
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getConnectionProperties()I

    move-result v1

    .line 722
    invoke-direct {p0, v0, v1}, Lcom/android/services/telephony/ImsConference;->applyHostProperties(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setConnectionProperties(I)V

    .line 725
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setState(I)V

    .line 726
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->updateStatusHints()V

    .line 727
    return-void
.end method

.method private updateManageConference()V
    .locals 6

    .prologue
    .line 656
    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->can(I)Z

    move-result v1

    .line 657
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    xor-int/lit8 v2, v0, 0x1

    .line 658
    const-string/jumbo v3, "updateManageConference was :%s is:%s"

    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/Object;

    if-eqz v1, :cond_1

    const-string/jumbo v0, "Y"

    :goto_0
    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 659
    if-eqz v2, :cond_2

    const-string/jumbo v0, "Y"

    :goto_1
    const/4 v5, 0x1

    aput-object v0, v4, v5

    .line 658
    invoke-static {p0, v3, v4}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 661
    if-eq v1, v2, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getConnectionCapabilities()I

    move-result v0

    .line 664
    if-eqz v2, :cond_3

    .line 665
    or-int/lit16 v0, v0, 0x80

    .line 666
    const v1, -0x200001

    and-int/2addr v0, v1

    .line 672
    :goto_2
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setConnectionCapabilities(I)V

    .line 674
    :cond_0
    return-void

    .line 658
    :cond_1
    const-string/jumbo v0, "N"

    goto :goto_0

    .line 659
    :cond_2
    const-string/jumbo v0, "N"

    goto :goto_1

    .line 668
    :cond_3
    and-int/lit16 v0, v0, -0x81

    .line 669
    const/high16 v1, 0x200000

    or-int/2addr v0, v1

    goto :goto_2
.end method

.method private updateStatusHints()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 1076
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 1077
    invoke-virtual {p0, v5}, Lcom/android/services/telephony/ImsConference;->setStatusHints(Landroid/telecom/StatusHints;)V

    .line 1078
    return-void

    .line 1081
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->isWifi()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1082
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1083
    if-eqz v0, :cond_2

    .line 1084
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1085
    const-string/jumbo v0, ""

    .line 1086
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    .line 1087
    iget-object v2, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v2}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 1089
    iget-object v3, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v3}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 1088
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v2

    .line 1091
    if-eqz v2, :cond_1

    .line 1092
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1093
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1096
    :cond_1
    new-instance v2, Landroid/telecom/StatusHints;

    .line 1097
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f0b04ea

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1099
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1100
    const v3, 0x7f020083

    .line 1098
    invoke-static {v1, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    .line 1096
    invoke-direct {v2, v0, v1, v5}, Landroid/telecom/StatusHints;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Landroid/os/Bundle;)V

    invoke-virtual {p0, v2}, Lcom/android/services/telephony/ImsConference;->setStatusHints(Landroid/telecom/StatusHints;)V

    .line 1106
    :cond_2
    :goto_0
    return-void

    .line 1104
    :cond_3
    invoke-virtual {p0, v5}, Lcom/android/services/telephony/ImsConference;->setStatusHints(Landroid/telecom/StatusHints;)V

    goto :goto_0
.end method


# virtual methods
.method public getMaximumConferenceSize()I
    .locals 2

    .prologue
    .line 1163
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1167
    if-nez v0, :cond_0

    .line 1168
    const-string/jumbo v0, "getMaximumConferenceSize - failed to get conference size"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1169
    const/4 v0, 0x5

    return v0

    .line 1171
    :cond_0
    const-string/jumbo v1, "ims_conference_size_limit_int"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getNumberOfParticipants()I
    .locals 1

    .prologue
    .line 1178
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public getPrimaryConnection()Landroid/telecom/Connection;
    .locals 1

    .prologue
    .line 441
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVideoProvider()Landroid/telecom/Connection$VideoProvider;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 451
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 452
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoProvider()Landroid/telecom/Connection$VideoProvider;

    move-result-object v0

    return-object v0

    .line 454
    :cond_0
    return-object v1
.end method

.method public getVideoState()I
    .locals 1

    .prologue
    .line 464
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 465
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getVideoState()I

    move-result v0

    return v0

    .line 467
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isConferenceHost()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 637
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v1, :cond_0

    .line 638
    return v0

    .line 641
    :cond_0
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    .line 643
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 644
    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isConferenceHost()Z

    move-result v0

    .line 643
    :cond_1
    return v0
.end method

.method public isFullConference()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 1186
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->isMaximumConferenceSizeEnforced()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1187
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getNumberOfParticipants()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getMaximumConferenceSize()I

    move-result v2

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    .line 1186
    :cond_0
    return v0
.end method

.method public isMaximumConferenceSizeEnforced()Z
    .locals 2

    .prologue
    .line 1152
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1154
    if-eqz v0, :cond_0

    .line 1155
    const-string/jumbo v1, "is_ims_conference_size_enforced_bool"

    .line 1154
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onAddParticipant(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 535
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 536
    :cond_0
    return-void

    .line 538
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 539
    return-void
.end method

.method public onConnectionAdded(Landroid/telecom/Connection;)V
    .locals 0

    .prologue
    .line 612
    return-void
.end method

.method public onDisconnect()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 480
    const-string/jumbo v0, "onDisconnect: hanging up conference host."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 481
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 482
    return-void

    .line 485
    :cond_0
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->disconnectConferenceParticipants()V

    .line 487
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 488
    if-eqz v0, :cond_1

    .line 490
    :try_start_0
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->hangup()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 495
    :cond_1
    :goto_0
    return-void

    .line 491
    :catch_0
    move-exception v0

    .line 492
    const-string/jumbo v1, "Exception thrown trying to hangup conference"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Landroid/telecom/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onHold()V
    .locals 1

    .prologue
    .line 562
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 563
    return-void

    .line 565
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->performHold()V

    .line 566
    return-void
.end method

.method public onMerge(Landroid/telecom/Connection;)V
    .locals 3

    .prologue
    .line 519
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 520
    if-eqz v0, :cond_0

    .line 521
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->conference()V
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 526
    :cond_0
    :goto_0
    return-void

    .line 523
    :catch_0
    move-exception v0

    .line 524
    const-string/jumbo v1, "Exception thrown trying to merge call into a conference"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Landroid/telecom/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onPlayDtmfTone(C)V
    .locals 1

    .prologue
    .line 586
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 587
    return-void

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->onPlayDtmfTone(C)V

    .line 590
    return-void
.end method

.method public onSeparate(Landroid/telecom/Connection;)V
    .locals 2

    .prologue
    .line 507
    const-string/jumbo v0, "Cannot separate connections from an IMS conference."

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->wtf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 508
    return-void
.end method

.method public onStopDtmfTone()V
    .locals 1

    .prologue
    .line 597
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 598
    return-void

    .line 600
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->onStopDtmfTone()V

    .line 601
    return-void
.end method

.method public onUnhold()V
    .locals 1

    .prologue
    .line 573
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 574
    return-void

    .line 576
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->performUnhold()V

    .line 577
    return-void
.end method

.method public setState(I)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1026
    const-string/jumbo v0, "setState %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Landroid/telecom/Connection;->stateToString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1028
    packed-switch p1, :pswitch_data_0

    .line 1063
    :goto_0
    :pswitch_0
    return-void

    .line 1035
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->setDialing()V

    goto :goto_0

    .line 1039
    :pswitch_2
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-nez v0, :cond_0

    .line 1040
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    .line 1052
    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/ImsConference;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 1053
    invoke-direct {p0}, Lcom/android/services/telephony/ImsConference;->disconnectConferenceParticipants()V

    .line 1054
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->destroy()V

    goto :goto_0

    .line 1042
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1044
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v0

    .line 1045
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 1043
    invoke-static {v0, v1}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(II)Landroid/telecom/DisconnectCause;

    move-result-object v0

    goto :goto_1

    .line 1048
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v0

    .line 1047
    invoke-static {v0, v3}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(II)Landroid/telecom/DisconnectCause;

    move-result-object v0

    goto :goto_1

    .line 1057
    :pswitch_3
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->setActive()V

    goto :goto_0

    .line 1060
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->setOnHold()V

    goto :goto_0

    .line 1028
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_3
        :pswitch_4
        :pswitch_2
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 1114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1115
    const-string/jumbo v1, "[ImsConference objId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1116
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1117
    const-string/jumbo v1, " telecomCallID:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1118
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getTelecomCallId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1119
    const-string/jumbo v1, " state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1120
    invoke-virtual {p0}, Lcom/android/services/telephony/ImsConference;->getState()I

    move-result v1

    invoke-static {v1}, Landroid/telecom/Connection;->stateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1121
    const-string/jumbo v1, " hostConnection:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1122
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1123
    const-string/jumbo v1, " participants:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1124
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceParticipantConnections:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1125
    const-string/jumbo v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1126
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateConferenceParticipantsAfterCreation()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 317
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v0, :cond_0

    .line 318
    const-string/jumbo v0, "updateConferenceStateAfterCreation :: process participant update"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 319
    iget-object v0, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    .line 320
    iget-object v1, p0, Lcom/android/services/telephony/ImsConference;->mConferenceHost:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v1}, Lcom/android/services/telephony/TelephonyConnection;->getConferenceParticipants()Ljava/util/List;

    move-result-object v1

    .line 319
    invoke-direct {p0, v0, v1}, Lcom/android/services/telephony/ImsConference;->handleConferenceParticipantsUpdate(Lcom/android/services/telephony/TelephonyConnection;Ljava/util/List;)V

    .line 324
    :goto_0
    return-void

    .line 322
    :cond_0
    const-string/jumbo v0, "updateConferenceStateAfterCreation :: null mConferenceHost"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Landroid/telecom/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method
