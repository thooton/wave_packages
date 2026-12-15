.class final Lcom/android/services/telephony/TelephonyConferenceController;
.super Ljava/lang/Object;
.source "TelephonyConferenceController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/TelephonyConferenceController$1;
    }
.end annotation


# instance fields
.field private final mConnectionListener:Landroid/telecom/Connection$Listener;

.field private final mConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

.field private mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

.field private final mTelephonyConnections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/services/telephony/TelephonyConnection;",
            ">;"
        }
    .end annotation
.end field

.field private mTriggerRecalculate:Z


# direct methods
.method public constructor <init>(Lcom/android/services/telephony/TelephonyConnectionServiceProxy;)V
    .locals 1

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lcom/android/services/telephony/TelephonyConferenceController$1;

    invoke-direct {v0, p0}, Lcom/android/services/telephony/TelephonyConferenceController$1;-><init>(Lcom/android/services/telephony/TelephonyConferenceController;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionListener:Landroid/telecom/Connection$Listener;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    .line 75
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    .line 76
    return-void
.end method

.method private isFullConference(Landroid/telecom/Conference;)Z
    .locals 2

    .prologue
    .line 114
    invoke-virtual {p1}, Landroid/telecom/Conference;->getConnections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic lambda$-com_android_services_telephony_TelephonyConferenceController_6074(Landroid/telecom/Connection;Landroid/telecom/Connection;)Z
    .locals 1

    .prologue
    .line 157
    if-eq p0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic lambda$-com_android_services_telephony_TelephonyConferenceController_6731(Lcom/android/services/telephony/TelephonyConnection;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 170
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->isConferenceSupported()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConnection;->getConference()Landroid/telecom/Conference;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private participatesInFullConference(Landroid/telecom/Connection;)Z
    .locals 1

    .prologue
    .line 118
    invoke-virtual {p1}, Landroid/telecom/Connection;->getConference()Landroid/telecom/Conference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {p1}, Landroid/telecom/Connection;->getConference()Landroid/telecom/Conference;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConferenceController;->isFullConference(Landroid/telecom/Conference;)Z

    move-result v0

    .line 118
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private recalculateConference()V
    .locals 11

    .prologue
    const/4 v10, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 183
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 186
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 188
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getOriginalConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v7

    .line 189
    if-eqz v7, :cond_10

    .line 190
    invoke-virtual {v7}, Lcom/android/internal/telephony/Connection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v8

    .line 191
    invoke-virtual {v7}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v7

    .line 192
    sget-object v9, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-eq v8, v9, :cond_0

    sget-object v9, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-ne v8, v9, :cond_1

    .line 193
    :cond_0
    if-eqz v7, :cond_1

    invoke-virtual {v7}, Lcom/android/internal/telephony/Call;->isMultiparty()Z

    move-result v7

    .line 192
    if-eqz v7, :cond_10

    .line 194
    add-int/lit8 v1, v1, 0x1

    .line 195
    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v0, v1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 193
    goto :goto_1

    .line 200
    :cond_2
    const-string/jumbo v0, "Recalculate conference calls %s %s."

    new-array v3, v10, [Ljava/lang/Object;

    .line 201
    iget-object v7, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    aput-object v7, v3, v2

    aput-object v6, v3, v4

    .line 200
    invoke-static {p0, v0, v3}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 205
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    invoke-interface {v0}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->getAllConnections()Ljava/util/Collection;

    move-result-object v3

    .line 206
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 207
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "Finding connection in Connection Service for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v2, [Ljava/lang/Object;

    invoke-static {p0, v8, v9}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 208
    invoke-interface {v3, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 210
    const-string/jumbo v0, "Finding connection in Connection Service Failed"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v3}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    move v3, v2

    .line 215
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "Is there a match for all connections in connection service "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v7, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v7}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 220
    if-ge v1, v10, :cond_5

    .line 221
    const-string/jumbo v0, "not enough connections to be a conference!"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 224
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    if-eqz v0, :cond_4

    .line 225
    const-string/jumbo v0, "with a conference to destroy!"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 226
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConference;->destroy()V

    .line 227
    iput-object v5, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    .line 294
    :cond_4
    :goto_3
    return-void

    .line 230
    :cond_5
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    if-eqz v0, :cond_b

    .line 231
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConference;->getConnections()Ljava/util/List;

    move-result-object v1

    .line 233
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 234
    instance-of v7, v0, Lcom/android/services/telephony/TelephonyConnection;

    if-eqz v7, :cond_6

    .line 235
    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    xor-int/lit8 v7, v7, 0x1

    .line 234
    if-eqz v7, :cond_6

    .line 236
    iget-object v7, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v7, v0}, Lcom/android/services/telephony/TelephonyConference;->removeConnection(Landroid/telecom/Connection;)V

    goto :goto_4

    .line 239
    :cond_7
    if-eqz v3, :cond_9

    .line 240
    iput-boolean v2, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    .line 242
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 243
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 244
    iget-object v4, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v4, v0}, Lcom/android/services/telephony/TelephonyConference;->addConnection(Landroid/telecom/Connection;)Z

    goto :goto_5

    .line 248
    :cond_9
    const-string/jumbo v0, "Trigger recalculate later"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 249
    iput-boolean v4, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    .line 277
    :cond_a
    :goto_6
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    if-eqz v0, :cond_4

    .line 278
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConference;->getPrimaryConnection()Landroid/telecom/Connection;

    move-result-object v0

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Primary Conferenced connection is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v3}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 280
    if-eqz v0, :cond_4

    .line 281
    invoke-virtual {v0}, Landroid/telecom/Connection;->getState()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    .line 283
    :pswitch_0
    const-string/jumbo v0, "Setting conference to active"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 284
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConference;->setActive()V

    goto/16 :goto_3

    .line 252
    :cond_b
    if-eqz v3, :cond_d

    .line 253
    iput-boolean v2, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    .line 258
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 260
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 262
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 261
    invoke-static {v0}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandle(Lcom/android/internal/telephony/Phone;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 265
    :goto_7
    new-instance v1, Lcom/android/services/telephony/TelephonyConference;

    invoke-direct {v1, v0}, Lcom/android/services/telephony/TelephonyConference;-><init>(Landroid/telecom/PhoneAccountHandle;)V

    iput-object v1, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    .line 266
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 267
    const-string/jumbo v3, "Adding a connection to a conference call: %s %s"

    new-array v5, v10, [Ljava/lang/Object;

    .line 268
    iget-object v6, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    aput-object v6, v5, v2

    aput-object v0, v5, v4

    .line 267
    invoke-static {p0, v3, v5}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 269
    iget-object v3, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v3, v0}, Lcom/android/services/telephony/TelephonyConference;->addConnection(Landroid/telecom/Connection;)Z

    goto :goto_8

    .line 271
    :cond_c
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionService:Lcom/android/services/telephony/TelephonyConnectionServiceProxy;

    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-interface {v0, v1}, Lcom/android/services/telephony/TelephonyConnectionServiceProxy;->addConference(Lcom/android/services/telephony/TelephonyConference;)V

    goto/16 :goto_6

    .line 273
    :cond_d
    const-string/jumbo v0, "Trigger recalculate later"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 274
    iput-boolean v4, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    goto/16 :goto_6

    .line 287
    :pswitch_1
    const-string/jumbo v0, "Setting conference to hold"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 288
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConference;->setOnHold()V

    goto/16 :goto_3

    :cond_e
    move-object v0, v5

    goto :goto_7

    :cond_f
    move v3, v4

    goto/16 :goto_2

    :cond_10
    move v0, v1

    goto/16 :goto_1

    .line 281
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private recalculateConferenceable()V
    .locals 9

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 126
    const-string/jumbo v0, "recalculateConferenceable : %d"

    new-array v1, v7, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    new-instance v2, Ljava/util/HashSet;

    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 130
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/TelephonyConnection;

    .line 131
    const-string/jumbo v3, "recalc - %s %s supportsConf? %s"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    aput-object v0, v4, v7

    .line 132
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->isConferenceSupported()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v8

    .line 131
    invoke-static {p0, v3, v4}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->isConferenceSupported()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConferenceController;->participatesInFullConference(Landroid/telecom/Connection;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_0

    .line 135
    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->getState()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 146
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/services/telephony/TelephonyConnection;->setConferenceableConnections(Ljava/util/List;)V

    goto :goto_0

    .line 139
    :pswitch_0
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 149
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "conferenceable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->v(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 153
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Connection;

    .line 154
    invoke-virtual {v2}, Ljava/util/HashSet;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    .line 157
    new-instance v4, Lcom/android/services/telephony/-$Lambda$ZgzB1HZ6OPvL3dFy4NqHgn3You4;

    invoke-direct {v4, v8, v0}, Lcom/android/services/telephony/-$Lambda$ZgzB1HZ6OPvL3dFy4NqHgn3You4;-><init>(BLjava/lang/Object;)V

    .line 154
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 158
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    .line 154
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 159
    invoke-virtual {v0, v1}, Landroid/telecom/Connection;->setConferenceableConnections(Ljava/util/List;)V

    goto :goto_1

    .line 164
    :cond_2
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    if-eqz v0, :cond_3

    .line 165
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-direct {p0, v0}, Lcom/android/services/telephony/TelephonyConferenceController;->isFullConference(Landroid/telecom/Conference;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 166
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/android/services/telephony/-$Lambda$iyaRwPNRgEoMRC0Yhul2s_nj8-A;->$INST$1:Lcom/android/services/telephony/-$Lambda$iyaRwPNRgEoMRC0Yhul2s_nj8-A;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 171
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    .line 166
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 172
    iget-object v1, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    invoke-virtual {v1, v0}, Lcom/android/services/telephony/TelephonyConference;->setConferenceableConnections(Ljava/util/List;)V

    .line 180
    :cond_3
    :goto_2
    return-void

    .line 174
    :cond_4
    const-string/jumbo v0, "cannot merge anymore due it is full"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConference:Lcom/android/services/telephony/TelephonyConference;

    .line 176
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 175
    invoke-virtual {v0, v1}, Lcom/android/services/telephony/TelephonyConference;->setConferenceableConnections(Ljava/util/List;)V

    goto :goto_2

    .line 135
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method add(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 3

    .prologue
    .line 86
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    const-string/jumbo v0, "add - connection already tracked; connection=%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {p1, v0}, Lcom/android/services/telephony/TelephonyConnection;->addConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 93
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConferenceController;->recalculate()V

    .line 94
    return-void
.end method

.method recalculate()V
    .locals 0

    .prologue
    .line 109
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConferenceController;->recalculateConference()V

    .line 110
    invoke-direct {p0}, Lcom/android/services/telephony/TelephonyConferenceController;->recalculateConferenceable()V

    .line 111
    return-void
.end method

.method remove(Landroid/telecom/Connection;)V
    .locals 3

    .prologue
    .line 97
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    const-string/jumbo v0, "remove - connection not tracked; connection=%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 101
    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mConnectionListener:Landroid/telecom/Connection$Listener;

    invoke-virtual {p1, v0}, Landroid/telecom/Connection;->removeConnectionListener(Landroid/telecom/Connection$Listener;)Landroid/telecom/Connection;

    .line 104
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTelephonyConnections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 105
    invoke-virtual {p0}, Lcom/android/services/telephony/TelephonyConferenceController;->recalculate()V

    .line 106
    return-void
.end method

.method shouldRecalculate()Z
    .locals 2

    .prologue
    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "shouldRecalculate is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 82
    iget-boolean v0, p0, Lcom/android/services/telephony/TelephonyConferenceController;->mTriggerRecalculate:Z

    return v0
.end method
