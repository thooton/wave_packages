.class public Lcom/android/phone/settings/VoicemailProviderSettings;
.super Ljava/lang/Object;
.source "VoicemailProviderSettings.java"


# static fields
.field public static final FORWARDING_SETTINGS_REASONS:[I

.field public static final NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;


# instance fields
.field private mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

.field private mVoicemailNumber:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 36
    const/4 v0, 0x0

    .line 37
    const/4 v1, 0x1

    .line 38
    const/4 v2, 0x2

    .line 39
    const/4 v3, 0x3

    .line 35
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    .line 27
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    .line 51
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    .line 52
    :cond_0
    sget-object v0, Lcom/android/phone/settings/VoicemailProviderSettings;->NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 66
    :cond_1
    return-void

    .line 54
    :cond_2
    sget-object v0, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    array-length v0, v0

    new-array v0, v0, [Lcom/android/internal/telephony/CallForwardInfo;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    move v0, v1

    .line 55
    :goto_0
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 56
    new-instance v4, Lcom/android/internal/telephony/CallForwardInfo;

    invoke-direct {v4}, Lcom/android/internal/telephony/CallForwardInfo;-><init>()V

    .line 57
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    aput-object v4, v2, v0

    .line 58
    sget-object v2, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    aget v2, v2, v0

    iput v2, v4, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    .line 59
    iget v2, v4, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    if-nez v2, :cond_3

    move v2, v1

    :goto_1
    iput v2, v4, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    .line 60
    iput v3, v4, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    .line 61
    const/16 v2, 0x91

    iput v2, v4, Lcom/android/internal/telephony/CallForwardInfo;->toa:I

    .line 62
    iput-object p2, v4, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    .line 63
    iput p3, v4, Lcom/android/internal/telephony/CallForwardInfo;->timeSeconds:I

    .line 55
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move v2, v3

    .line 59
    goto :goto_1
.end method

.method public constructor <init>(Ljava/lang/String;[Lcom/android/internal/telephony/CallForwardInfo;)V
    .locals 0

    .prologue
    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 71
    return-void
.end method

.method private forwardingSettingsEqual([Lcom/android/internal/telephony/CallForwardInfo;[Lcom/android/internal/telephony/CallForwardInfo;)Z
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 103
    if-ne p1, p2, :cond_0

    .line 104
    return v6

    .line 106
    :cond_0
    if-eqz p1, :cond_1

    if-nez p2, :cond_2

    .line 107
    :cond_1
    return v1

    .line 109
    :cond_2
    array-length v0, p1

    array-length v2, p2

    if-eq v0, v2, :cond_3

    .line 110
    return v1

    :cond_3
    move v0, v1

    .line 113
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_6

    .line 114
    aget-object v2, p1, v0

    .line 115
    aget-object v3, p2, v0

    .line 116
    iget v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    iget v5, v3, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    if-ne v4, v5, :cond_4

    .line 117
    iget v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    iget v5, v3, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    if-eq v4, v5, :cond_5

    .line 122
    :cond_4
    return v1

    .line 118
    :cond_5
    iget v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    iget v5, v3, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    if-ne v4, v5, :cond_4

    .line 119
    iget v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->toa:I

    iget v5, v3, Lcom/android/internal/telephony/CallForwardInfo;->toa:I

    if-ne v4, v5, :cond_4

    .line 120
    iget-object v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    if-ne v4, v5, :cond_4

    .line 121
    iget v2, v2, Lcom/android/internal/telephony/CallForwardInfo;->timeSeconds:I

    iget v3, v3, Lcom/android/internal/telephony/CallForwardInfo;->timeSeconds:I

    if-ne v2, v3, :cond_4

    .line 113
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 125
    :cond_6
    return v6
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 75
    if-nez p1, :cond_0

    .line 76
    return v0

    .line 78
    :cond_0
    instance-of v1, p1, Lcom/android/phone/settings/VoicemailProviderSettings;

    if-nez v1, :cond_1

    .line 79
    return v0

    .line 82
    :cond_1
    check-cast p1, Lcom/android/phone/settings/VoicemailProviderSettings;

    .line 83
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/android/phone/settings/VoicemailProviderSettings;->getVoicemailNumber()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0

    .line 84
    :cond_3
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/phone/settings/VoicemailProviderSettings;->getVoicemailNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 85
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    invoke-virtual {p1}, Lcom/android/phone/settings/VoicemailProviderSettings;->getForwardingSettings()[Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/phone/settings/VoicemailProviderSettings;->forwardingSettingsEqual([Lcom/android/internal/telephony/CallForwardInfo;[Lcom/android/internal/telephony/CallForwardInfo;)Z

    move-result v0

    goto :goto_0
.end method

.method public getForwardingSettings()[Lcom/android/internal/telephony/CallForwardInfo;
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    return-object v0
.end method

.method public getVoicemailNumber()Ljava/lang/String;
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mVoicemailNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    if-nez v0, :cond_0

    const-string/jumbo v0, ""

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 91
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/phone/settings/VoicemailProviderSettings;->mForwardingSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
