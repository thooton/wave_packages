.class public Lcom/android/services/telephony/EmergencyCallHelper;
.super Ljava/lang/Object;
.source "EmergencyCallHelper.java"

# interfaces
.implements Lcom/android/services/telephony/EmergencyCallStateListener$Callback;


# instance fields
.field private mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

.field private final mContext:Landroid/content/Context;

.field private mInProgressListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/services/telephony/EmergencyCallStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private mIsEmergencyCallingEnabled:Z

.field private mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/services/telephony/EmergencyCallStateListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mContext:Landroid/content/Context;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mInProgressListeners:Ljava/util/List;

    .line 50
    return-void
.end method

.method private powerOnRadio()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 96
    const-string/jumbo v0, "powerOnRadio()."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 101
    const-string/jumbo v1, "airplane_mode_on"

    .line 100
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_0

    .line 102
    const-string/jumbo v0, "==> Turning off airplane mode."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 105
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 106
    const-string/jumbo v1, "airplane_mode_on"

    .line 105
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 113
    const-string/jumbo v1, "state"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 114
    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 116
    :cond_0
    return-void
.end method

.method private setupListeners()V
    .locals 3

    .prologue
    .line 53
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 54
    return-void

    .line 56
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mListeners:Ljava/util/List;

    .line 57
    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 58
    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mListeners:Ljava/util/List;

    new-instance v2, Lcom/android/services/telephony/EmergencyCallStateListener;

    invoke-direct {v2}, Lcom/android/services/telephony/EmergencyCallStateListener;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    :cond_1
    return-void
.end method


# virtual methods
.method public enableEmergencyCalling(Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 76
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallHelper;->setupListeners()V

    .line 77
    iput-object p1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    .line 78
    iget-object v1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 79
    iput-boolean v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mIsEmergencyCallingEnabled:Z

    move v1, v0

    .line 80
    :goto_0
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 81
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 82
    if-nez v2, :cond_0

    .line 80
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 85
    :cond_0
    iget-object v3, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mInProgressListeners:Ljava/util/List;

    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mListeners:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/EmergencyCallStateListener;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mListeners:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/EmergencyCallStateListener;

    invoke-virtual {v0, v2, p0}, Lcom/android/services/telephony/EmergencyCallStateListener;->waitForRadioOn(Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/EmergencyCallStateListener$Callback;)V

    goto :goto_1

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/android/services/telephony/EmergencyCallHelper;->powerOnRadio()V

    .line 90
    return-void
.end method

.method public onComplete(Lcom/android/services/telephony/EmergencyCallStateListener;Z)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 124
    iget-boolean v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mIsEmergencyCallingEnabled:Z

    or-int/2addr v0, p2

    iput-boolean v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mIsEmergencyCallingEnabled:Z

    .line 125
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 126
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mCallback:Lcom/android/services/telephony/EmergencyCallStateListener$Callback;

    iget-boolean v1, p0, Lcom/android/services/telephony/EmergencyCallHelper;->mIsEmergencyCallingEnabled:Z

    invoke-interface {v0, v2, v1}, Lcom/android/services/telephony/EmergencyCallStateListener$Callback;->onComplete(Lcom/android/services/telephony/EmergencyCallStateListener;Z)V

    .line 129
    :cond_0
    return-void
.end method
