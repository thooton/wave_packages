.class public final Lcom/android/services/telephony/sip/SipConnectionService;
.super Landroid/telecom/ConnectionService;
.source "SipConnectionService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;
    }
.end annotation


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mSipProfileDb:Lcom/android/services/telephony/sip/SipProfileDb;


# direct methods
.method static synthetic -get0(Lcom/android/services/telephony/sip/SipConnectionService;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/sip/SipConnectionService;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/services/telephony/sip/SipConnectionService;)Lcom/android/services/telephony/sip/SipProfileDb;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/sip/SipConnectionService;->mSipProfileDb:Lcom/android/services/telephony/sip/SipProfileDb;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/services/telephony/sip/SipConnectionService;Landroid/net/sip/SipProfile;Landroid/telecom/ConnectionRequest;)Lcom/android/internal/telephony/Connection;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/sip/SipConnectionService;->createConnectionForProfile(Landroid/net/sip/SipProfile;Landroid/telecom/ConnectionRequest;)Lcom/android/internal/telephony/Connection;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0}, Landroid/telecom/ConnectionService;-><init>()V

    return-void
.end method

.method private createConnectionForProfile(Landroid/net/sip/SipProfile;Landroid/telecom/ConnectionRequest;)Lcom/android/internal/telephony/Connection;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 193
    invoke-direct {p0, p1}, Lcom/android/services/telephony/sip/SipConnectionService;->findPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    .line 194
    if-nez v0, :cond_0

    .line 195
    invoke-direct {p0, p1}, Lcom/android/services/telephony/sip/SipConnectionService;->createPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    .line 197
    :cond_0
    if-eqz v0, :cond_1

    .line 198
    invoke-direct {p0, v0, p2}, Lcom/android/services/telephony/sip/SipConnectionService;->startCallWithPhone(Lcom/android/internal/telephony/sip/SipPhone;Landroid/telecom/ConnectionRequest;)Lcom/android/internal/telephony/Connection;

    move-result-object v0

    return-object v0

    .line 200
    :cond_1
    return-object v1
.end method

.method private createPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;
    .locals 1

    .prologue
    .line 252
    invoke-virtual {p1}, Landroid/net/sip/SipProfile;->getUriString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->makeSipPhone(Ljava/lang/String;)Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    return-object v0
.end method

.method private findPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 237
    invoke-virtual {p0}, Lcom/android/services/telephony/sip/SipConnectionService;->getAllConnections()Ljava/util/Collection;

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

    .line 238
    instance-of v2, v0, Lcom/android/services/telephony/sip/SipConnection;

    if-eqz v2, :cond_0

    .line 239
    check-cast v0, Lcom/android/services/telephony/sip/SipConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/sip/SipConnection;->getPhone()Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    .line 240
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/internal/telephony/sip/SipPhone;->getSipUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/sip/SipProfile;->getUriString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 242
    return-object v0

    .line 247
    :cond_1
    return-object v4
.end method

.method private findProfile(Ljava/lang/String;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;)V
    .locals 2

    .prologue
    .line 210
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/services/telephony/sip/SipConnectionService$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/services/telephony/sip/SipConnectionService$2;-><init>(Lcom/android/services/telephony/sip/SipConnectionService;Ljava/lang/String;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 233
    return-void
.end method

.method private isNetworkConnected()Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 274
    const-string/jumbo v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/sip/SipConnectionService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 275
    if-eqz v0, :cond_1

    .line 276
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 277
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 278
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 279
    invoke-static {p0}, Landroid/net/sip/SipManager;->isSipWifiOnly(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 278
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0

    .line 282
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 286
    const-string/jumbo v0, "SIP"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "[SipConnectionService] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    return-void
.end method

.method private startCallWithPhone(Lcom/android/internal/telephony/sip/SipPhone;Landroid/telecom/ConnectionRequest;)Lcom/android/internal/telephony/Connection;
    .locals 3

    .prologue
    .line 257
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 262
    :try_start_0
    new-instance v1, Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;

    invoke-direct {v1}, Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;-><init>()V

    .line 263
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getVideoState()I

    move-result v2

    .line 262
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;->setVideoState(I)Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs$Builder;->build()Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/sip/SipPhone;->dial(Ljava/lang/String;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)Lcom/android/internal/telephony/Connection;
    :try_end_0
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 265
    return-object v0

    .line 266
    :catch_0
    move-exception v0

    .line 267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startCallWithPhone, exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipConnectionService;->log(Ljava/lang/String;)V

    .line 268
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .prologue
    .line 60
    new-instance v0, Lcom/android/services/telephony/sip/SipProfileDb;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/sip/SipProfileDb;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/services/telephony/sip/SipConnectionService;->mSipProfileDb:Lcom/android/services/telephony/sip/SipProfileDb;

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/services/telephony/sip/SipConnectionService;->mHandler:Landroid/os/Handler;

    .line 62
    invoke-super {p0}, Landroid/telecom/ConnectionService;->onCreate()V

    .line 63
    return-void
.end method

.method public onCreateIncomingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 4

    .prologue
    const/16 v3, 0x24

    .line 146
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 149
    const-string/jumbo v0, "No extras on request."

    .line 148
    invoke-static {v3, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 152
    :cond_0
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 153
    const-string/jumbo v1, "com.android.services.telephony.sip.incoming_call_intent"

    .line 152
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 154
    if-nez v0, :cond_1

    .line 157
    const-string/jumbo v0, "No SIP intent."

    .line 156
    invoke-static {v3, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 162
    :cond_1
    :try_start_0
    invoke-static {p0}, Landroid/net/sip/SipManager;->newInstance(Landroid/content/Context;)Landroid/net/sip/SipManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/net/sip/SipManager;->takeAudioCall(Landroid/content/Intent;Landroid/net/sip/SipAudioCall$Listener;)Landroid/net/sip/SipAudioCall;
    :try_end_0
    .catch Landroid/net/sip/SipException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 168
    invoke-virtual {v1}, Landroid/net/sip/SipAudioCall;->getLocalProfile()Landroid/net/sip/SipProfile;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/sip/SipConnectionService;->findPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    .line 169
    if-nez v0, :cond_2

    .line 170
    invoke-virtual {v1}, Landroid/net/sip/SipAudioCall;->getLocalProfile()Landroid/net/sip/SipProfile;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/sip/SipConnectionService;->createPhoneForProfile(Landroid/net/sip/SipProfile;)Lcom/android/internal/telephony/sip/SipPhone;

    move-result-object v0

    .line 172
    :cond_2
    if-eqz v0, :cond_4

    .line 173
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/sip/SipPhone;->takeIncomingCall(Ljava/lang/Object;)Lcom/android/internal/telephony/Connection;

    move-result-object v0

    .line 176
    if-eqz v0, :cond_3

    .line 177
    new-instance v1, Lcom/android/services/telephony/sip/SipConnection;

    invoke-direct {v1}, Lcom/android/services/telephony/sip/SipConnection;-><init>()V

    .line 178
    invoke-virtual {v1, v0}, Lcom/android/services/telephony/sip/SipConnection;->initialize(Lcom/android/internal/telephony/Connection;)V

    .line 179
    invoke-virtual {v1}, Lcom/android/services/telephony/sip/SipConnection;->onAddedToCallService()V

    .line 180
    return-object v1

    .line 163
    :catch_0
    move-exception v0

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onCreateIncomingConnection, takeAudioCall exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipConnectionService;->log(Ljava/lang/String;)V

    .line 165
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 183
    :cond_3
    invoke-static {}, Landroid/telecom/Connection;->createCanceledConnection()Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 186
    :cond_4
    invoke-static {v3}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(I)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0
.end method

.method public onCreateOutgoingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 8

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x1

    .line 71
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 72
    if-eqz v0, :cond_0

    .line 73
    const-string/jumbo v3, "android.telecom.extra.GATEWAY_PROVIDER_PACKAGE"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    const-string/jumbo v0, "Cannot make a SIP call with a gateway number."

    const/16 v1, 0x14

    .line 74
    invoke-static {v1, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 78
    :cond_0
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v3

    .line 79
    new-instance v0, Landroid/content/ComponentName;

    const-class v4, Lcom/android/services/telephony/sip/SipConnectionService;

    invoke-direct {v0, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 80
    invoke-virtual {v3}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-static {v4, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 82
    const-string/jumbo v0, "Did not match service connection"

    const/16 v1, 0x2b

    .line 81
    invoke-static {v1, v0}, Lcom/android/services/telephony/DisconnectCauseUtil;->toTelecomDisconnectCause(ILjava/lang/String;)Landroid/telecom/DisconnectCause;

    move-result-object v0

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0

    .line 85
    :cond_1
    new-instance v4, Lcom/android/services/telephony/sip/SipConnection;

    invoke-direct {v4}, Lcom/android/services/telephony/sip/SipConnection;-><init>()V

    .line 86
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v4, v0, v2}, Lcom/android/services/telephony/sip/SipConnection;->setAddress(Landroid/net/Uri;I)V

    .line 87
    invoke-virtual {v4}, Lcom/android/services/telephony/sip/SipConnection;->setInitializing()V

    .line 88
    invoke-virtual {v4}, Lcom/android/services/telephony/sip/SipConnection;->onAddedToCallService()V

    .line 91
    invoke-static {p0}, Lcom/android/services/telephony/sip/SipUtil;->isVoipSupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 92
    const v0, 0x7f0b01d3

    invoke-virtual {p0, v0}, Lcom/android/services/telephony/sip/SipConnectionService;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 93
    new-instance v5, Landroid/telecom/DisconnectCause;

    .line 95
    const-string/jumbo v6, "VoIP unsupported"

    .line 93
    invoke-direct {v5, v2, v7, v0, v6}, Landroid/telecom/DisconnectCause;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lcom/android/services/telephony/sip/SipConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    move v0, v1

    .line 99
    :goto_0
    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/android/services/telephony/sip/SipConnectionService;->isNetworkConnected()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_2

    .line 101
    invoke-static {p0}, Landroid/net/sip/SipManager;->isSipWifiOnly(Landroid/content/Context;)Z

    move-result v0

    .line 102
    if-eqz v0, :cond_4

    const v0, 0x7f0b01d2

    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/services/telephony/sip/SipConnectionService;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 104
    new-instance v5, Landroid/telecom/DisconnectCause;

    .line 106
    const-string/jumbo v6, "Network not connected"

    .line 104
    invoke-direct {v5, v2, v7, v0, v6}, Landroid/telecom/DisconnectCause;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lcom/android/services/telephony/sip/SipConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    move v0, v1

    .line 110
    :cond_2
    if-eqz v0, :cond_3

    .line 113
    invoke-virtual {v3}, Landroid/telecom/PhoneAccountHandle;->getId()Ljava/lang/String;

    move-result-object v0

    .line 114
    new-instance v1, Lcom/android/services/telephony/sip/SipConnectionService$1;

    invoke-direct {v1, p0, v4, p2}, Lcom/android/services/telephony/sip/SipConnectionService$1;-><init>(Lcom/android/services/telephony/sip/SipConnectionService;Lcom/android/services/telephony/sip/SipConnection;Landroid/telecom/ConnectionRequest;)V

    invoke-direct {p0, v0, v1}, Lcom/android/services/telephony/sip/SipConnectionService;->findProfile(Ljava/lang/String;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;)V

    .line 137
    :cond_3
    return-object v4

    .line 103
    :cond_4
    const v0, 0x7f0b01d1

    goto :goto_1

    :cond_5
    move v0, v2

    goto :goto_0
.end method
