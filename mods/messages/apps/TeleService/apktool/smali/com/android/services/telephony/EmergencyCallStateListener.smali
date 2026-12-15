.class public Lcom/android/services/telephony/EmergencyCallStateListener;
.super Ljava/lang/Object;
.source "EmergencyCallStateListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/services/telephony/EmergencyCallStateListener$1;,
        Lcom/android/services/telephony/EmergencyCallStateListener$Callback;
    }
.end annotation


# static fields
.field private static MAX_NUM_RETRIES:I = 0x0

.field public static final MSG_RETRY_TIMEOUT:I = 0x3

.field public static final MSG_SERVICE_STATE_CHANGED:I = 0x2

.field public static final MSG_START_SEQUENCE:I = 0x1

.field private static TIME_BETWEEN_RETRIES_MILLIS:J


# instance fields
.field private mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

.field private final mHandler:Landroid/os/Handler;

.field private mNumRetriesSoFar:I

.field private mPhone:Lcom/android/internal/telephony/Phone;


# direct methods
.method static synthetic -wrap0(Lcom/android/services/telephony/EmergencyCallStateListener;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->onRetryTimeout()V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/services/telephony/EmergencyCallStateListener;Landroid/telephony/ServiceState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/services/telephony/EmergencyCallStateListener;->onServiceStateChanged(Landroid/telephony/ServiceState;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/services/telephony/EmergencyCallStateListener;Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/EmergencyCallStateListener;->startSequenceInternal(Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 46
    const/4 v0, 0x5

    sput v0, Lcom/android/services/telephony/EmergencyCallStateListener;->MAX_NUM_RETRIES:I

    .line 47
    const-wide/16 v0, 0x1388

    sput-wide v0, Lcom/android/services/telephony/EmergencyCallStateListener;->TIME_BETWEEN_RETRIES_MILLIS:J

    .line 36
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Lcom/android/services/telephony/EmergencyCallStateListener$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/services/telephony/EmergencyCallStateListener$1;-><init>(Lcom/android/services/telephony/EmergencyCallStateListener;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    .line 36
    return-void
.end method

.method private cancelRetryTimer()V
    .locals 2

    .prologue
    .line 254
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 255
    return-void
.end method

.method private cleanup()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 234
    const-string/jumbo v0, "cleanup()"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 238
    invoke-direct {p0, v2}, Lcom/android/services/telephony/EmergencyCallStateListener;->onComplete(Z)V

    .line 240
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->unregisterForServiceStateChanged()V

    .line 241
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cancelRetryTimer()V

    .line 244
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 245
    iput v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    .line 246
    return-void
.end method

.method private isOkToCall(I)Z
    .locals 2

    .prologue
    .line 174
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->OFFHOOK:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v0, v1, :cond_0

    .line 175
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->isRadioOn()Z

    move-result v0

    .line 174
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private onComplete(Z)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 274
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    .line 276
    iput-object v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    .line 277
    invoke-interface {v0, p0, p1}, Lcom/android/services/telephony/EmergencyCallStateListener$Callback;->onComplete(Lcom/android/services/telephony/EmergencyCallStateListener;Z)V

    .line 279
    :cond_0
    return-void
.end method

.method private onRetryTimeout()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 182
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    .line 183
    const-string/jumbo v1, "onRetryTimeout():  phone state = %s, service state = %d, retries = %d."

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 184
    iget-object v3, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    iget v3, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 183
    invoke-static {p0, v1, v2}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 192
    invoke-direct {p0, v0}, Lcom/android/services/telephony/EmergencyCallStateListener;->isOkToCall(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    const-string/jumbo v0, "onRetryTimeout: Radio is on. Cleaning up."

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 196
    invoke-direct {p0, v6}, Lcom/android/services/telephony/EmergencyCallStateListener;->onComplete(Z)V

    .line 197
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cleanup()V

    .line 214
    :goto_0
    return-void

    .line 202
    :cond_0
    iget v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mNumRetriesSoFar is now "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 205
    iget v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    sget v1, Lcom/android/services/telephony/EmergencyCallStateListener;->MAX_NUM_RETRIES:I

    if-le v0, v1, :cond_1

    .line 206
    const-string/jumbo v0, "Hit MAX_NUM_RETRIES; giving up."

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 207
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cleanup()V

    goto :goto_0

    .line 209
    :cond_1
    const-string/jumbo v0, "Trying (again) to turn on the radio."

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 210
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, v6}, Lcom/android/internal/telephony/Phone;->setRadioPower(Z)V

    .line 211
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->startRetryTimer()V

    goto :goto_0
.end method

.method private onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 146
    const-string/jumbo v0, "onServiceStateChanged(), new state = %s, Phone = %s"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    .line 147
    iget-object v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    .line 146
    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/services/telephony/EmergencyCallStateListener;->isOkToCall(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    const-string/jumbo v0, "onServiceStateChanged: ok to call!"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 160
    invoke-direct {p0, v4}, Lcom/android/services/telephony/EmergencyCallStateListener;->onComplete(Z)V

    .line 161
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cleanup()V

    .line 166
    :goto_0
    return-void

    .line 164
    :cond_0
    const-string/jumbo v0, "onServiceStateChanged: not ready to call yet, keep waiting."

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method private registerForServiceStateChanged()V
    .locals 4

    .prologue
    .line 261
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->unregisterForServiceStateChanged()V

    .line 262
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 263
    return-void
.end method

.method private startRetryTimer()V
    .locals 4

    .prologue
    .line 249
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cancelRetryTimer()V

    .line 250
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    sget-wide v2, Lcom/android/services/telephony/EmergencyCallStateListener;->TIME_BETWEEN_RETRIES_MILLIS:J

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 251
    return-void
.end method

.method private startSequenceInternal(Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V
    .locals 2

    .prologue
    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startSequenceInternal: Phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 129
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->cleanup()V

    .line 131
    iput-object p1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 132
    iput-object p2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    .line 134
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->registerForServiceStateChanged()V

    .line 138
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->startRetryTimer()V

    .line 139
    return-void
.end method

.method private unregisterForServiceStateChanged()V
    .locals 2

    .prologue
    .line 267
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_0

    .line 268
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 271
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 298
    if-ne p0, p1, :cond_0

    return v0

    .line 299
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_2

    :cond_1
    return v1

    .line 301
    :cond_2
    check-cast p1, Lcom/android/services/telephony/EmergencyCallStateListener;

    .line 303
    iget v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    iget v3, p1, Lcom/android/services/telephony/EmergencyCallStateListener;->mNumRetriesSoFar:I

    if-eq v2, v3, :cond_3

    .line 304
    return v1

    .line 306
    :cond_3
    iget-object v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    iget-object v3, p1, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_6

    .line 307
    :cond_4
    return v1

    .line 306
    :cond_5
    iget-object v2, p1, Lcom/android/services/telephony/EmergencyCallStateListener;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    if-nez v2, :cond_4

    .line 309
    :cond_6
    iget-object v2, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, p1, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->equals(Ljava/lang/Object;)Z

    move-result v0

    :cond_7
    :goto_0
    return v0

    :cond_8
    iget-object v2, p1, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v2, :cond_7

    move v0, v1

    goto :goto_0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 283
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public setMaxNumRetries(I)V
    .locals 0

    .prologue
    .line 288
    sput p1, Lcom/android/services/telephony/EmergencyCallStateListener;->MAX_NUM_RETRIES:I

    .line 289
    return-void
.end method

.method public setTimeBetweenRetriesMillis(J)V
    .locals 1

    .prologue
    .line 293
    sput-wide p1, Lcom/android/services/telephony/EmergencyCallStateListener;->TIME_BETWEEN_RETRIES_MILLIS:J

    .line 294
    return-void
.end method

.method public waitForRadioOn(Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V
    .locals 3

    .prologue
    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "waitForRadioOn: Phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 107
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_0

    .line 109
    return-void

    .line 112
    :cond_0
    invoke-static {}, Lcom/android/internal/os/SomeArgs;->obtain()Lcom/android/internal/os/SomeArgs;

    move-result-object v0

    .line 113
    iput-object p1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    .line 114
    iput-object p2, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    .line 115
    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallStateListener;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 116
    return-void
.end method
