.class public Lcom/android/phone/settings/CallForwardInfoUtil;
.super Ljava/lang/Object;
.source "CallForwardInfoUtil.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    const-class v0, Lcom/android/phone/settings/CallForwardInfoUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/CallForwardInfoUtil;->LOG_TAG:Ljava/lang/String;

    .line 27
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCallForwardInfo([Lcom/android/internal/telephony/CallForwardInfo;I)Lcom/android/internal/telephony/CallForwardInfo;
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    move v0, v1

    .line 96
    :goto_0
    array-length v3, p0

    if-ge v0, v3, :cond_3

    .line 97
    aget-object v3, p0, v0

    invoke-static {v3}, Lcom/android/phone/settings/CallForwardInfoUtil;->isServiceClassVoice(Lcom/android/internal/telephony/CallForwardInfo;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 98
    aget-object v0, p0, v0

    .line 103
    :goto_1
    if-nez v0, :cond_2

    .line 105
    new-instance v0, Lcom/android/internal/telephony/CallForwardInfo;

    invoke-direct {v0}, Lcom/android/internal/telephony/CallForwardInfo;-><init>()V

    .line 106
    iput v1, v0, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    .line 107
    iput p1, v0, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    .line 108
    const/4 v1, 0x1

    iput v1, v0, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    .line 119
    :cond_0
    :goto_2
    return-object v0

    .line 96
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 112
    :cond_2
    invoke-static {v0}, Lcom/android/phone/settings/CallForwardInfoUtil;->hasForwardingNumber(Lcom/android/internal/telephony/CallForwardInfo;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 113
    iput v1, v0, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    goto :goto_2

    :cond_3
    move-object v0, v2

    goto :goto_1
.end method

.method private static hasForwardingNumber(Lcom/android/internal/telephony/CallForwardInfo;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 127
    iget-object v1, p0, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static infoForReason([Lcom/android/internal/telephony/CallForwardInfo;I)Lcom/android/internal/telephony/CallForwardInfo;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 43
    if-nez p0, :cond_0

    .line 44
    return-object v2

    .line 48
    :cond_0
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_2

    .line 49
    aget-object v1, p0, v0

    iget v1, v1, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    if-ne v1, p1, :cond_1

    .line 50
    aget-object v0, p0, v0

    return-object v0

    .line 48
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 54
    :cond_2
    return-object v2
.end method

.method private static isServiceClassVoice(Lcom/android/internal/telephony/CallForwardInfo;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 123
    iget v1, p0, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static isUpdateRequired(Lcom/android/internal/telephony/CallForwardInfo;Lcom/android/internal/telephony/CallForwardInfo;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 61
    if-nez p0, :cond_0

    .line 62
    return v2

    .line 65
    :cond_0
    iget v0, p1, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    if-nez v0, :cond_1

    .line 66
    iget v0, p0, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    if-nez v0, :cond_1

    .line 67
    return v1

    .line 70
    :cond_1
    return v2
.end method

.method public static setCallForwardingOption(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/CallForwardInfo;Landroid/os/Message;)V
    .locals 6

    .prologue
    .line 78
    iget v0, p1, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 79
    const/4 v1, 0x3

    .line 83
    :goto_0
    iget v2, p1, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    .line 84
    iget-object v3, p1, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    .line 85
    iget v4, p1, Lcom/android/internal/telephony/CallForwardInfo;->timeSeconds:I

    move-object v0, p0

    move-object v5, p2

    .line 82
    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/telephony/Phone;->setCallForwardingOption(IILjava/lang/String;ILandroid/os/Message;)V

    .line 87
    return-void

    .line 80
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method
