.class public Lcom/android/phone/ImsUtil;
.super Ljava/lang/Object;
.source "ImsUtil.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static sImsPhoneSupported:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 31
    const-class v0, Lcom/android/phone/ImsUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/ImsUtil;->LOG_TAG:Ljava/lang/String;

    .line 34
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/phone/ImsUtil;->sImsPhoneSupported:Z

    .line 41
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    .line 42
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/phone/ImsUtil;->sImsPhoneSupported:Z

    .line 30
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    return-void
.end method

.method private static getSubId(I)I
    .locals 4

    .prologue
    .line 155
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 156
    const/4 v0, -0x1

    .line 157
    if-eqz v1, :cond_0

    array-length v2, v1

    const/4 v3, 0x1

    if-lt v2, v3, :cond_0

    .line 158
    const/4 v0, 0x0

    aget v0, v1, v0

    .line 161
    :cond_0
    return v0
.end method

.method public static isWfcEnabled(Landroid/content/Context;I)Z
    .locals 2

    .prologue
    .line 64
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatformForSlot()Z

    move-result v1

    .line 66
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isWfcEnabledByUserForSlot()Z

    move-result v0

    .line 71
    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isWfcModeWifiOnly(Landroid/content/Context;I)Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 102
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->getWfcModeForSlot()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 107
    :goto_0
    invoke-static {p0, p1}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v2

    if-eqz v2, :cond_1

    :goto_1
    return v0

    :cond_0
    move v0, v1

    .line 104
    goto :goto_0

    :cond_1
    move v0, v1

    .line 107
    goto :goto_1
.end method

.method public static isWfcProvisioned(Landroid/content/Context;I)Z
    .locals 1

    .prologue
    .line 85
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDeviceForSlot()Z

    move-result v0

    return v0
.end method

.method public static shouldPromoteWfc(Landroid/content/Context;I)Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 132
    const-string/jumbo v0, "carrier_config"

    .line 131
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 133
    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/android/phone/ImsUtil;->getSubId(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 134
    const-string/jumbo v2, "carrier_promote_wfc_on_call_fail_bool"

    .line 133
    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 135
    :cond_0
    return v1

    .line 138
    :cond_1
    invoke-static {p0, p1}, Lcom/android/phone/ImsUtil;->isWfcProvisioned(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 139
    return v1

    .line 143
    :cond_2
    const-string/jumbo v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 144
    if-eqz v0, :cond_4

    .line 145
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 146
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 147
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    invoke-static {p0, p1}, Lcom/android/phone/ImsUtil;->isWfcEnabled(Landroid/content/Context;I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    :goto_0
    return v0

    :cond_3
    move v0, v1

    goto :goto_0

    .line 151
    :cond_4
    return v1
.end method
