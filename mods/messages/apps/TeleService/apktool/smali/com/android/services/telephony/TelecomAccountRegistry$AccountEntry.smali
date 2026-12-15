.class final Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;
.super Ljava/lang/Object;
.source "TelecomAccountRegistry.java"

# interfaces
.implements Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TelecomAccountRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "AccountEntry"
.end annotation


# instance fields
.field private mAccount:Landroid/telecom/PhoneAccount;

.field private final mIncomingCallNotifier:Lcom/android/services/telephony/PstnIncomingCallNotifier;

.field private mIsDummy:Z

.field private mIsEmergency:Z

.field private mIsMergeCallSupported:Z

.field private mIsMergeImsCallSupported:Z

.field private mIsMergeOfWifiCallsAllowedWhenVoWifiOff:Z

.field private mIsVideoCapable:Z

.field private mIsVideoConferencingSupported:Z

.field private mIsVideoPauseSupported:Z

.field private mIsVideoPresenceSupported:Z

.field private final mPhone:Lcom/android/internal/telephony/Phone;

.field private final mPhoneCapabilitiesNotifier:Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;

.field final synthetic this$0:Lcom/android/services/telephony/TelecomAccountRegistry;


# direct methods
.method static synthetic -get0(Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;)Landroid/telecom/PhoneAccount;
    .locals 1

    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    return-object v0
.end method

.method constructor <init>(Lcom/android/services/telephony/TelecomAccountRegistry;Lcom/android/internal/telephony/Phone;ZZ)V
    .locals 4

    .prologue
    .line 106
    iput-object p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p2, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 108
    iput-boolean p3, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsEmergency:Z

    .line 109
    iput-boolean p4, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsDummy:Z

    .line 110
    invoke-direct {p0, p3, p4}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->registerPstnPhoneAccount(ZZ)Landroid/telecom/PhoneAccount;

    move-result-object v0

    iput-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    .line 111
    const-string/jumbo v0, "Registered phoneAccount: %s with handle: %s"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 112
    iget-object v2, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    invoke-virtual {v2}, Landroid/telecom/PhoneAccount;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 111
    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    new-instance v0, Lcom/android/services/telephony/PstnIncomingCallNotifier;

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {v0, v1}, Lcom/android/services/telephony/PstnIncomingCallNotifier;-><init>(Lcom/android/internal/telephony/Phone;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIncomingCallNotifier:Lcom/android/services/telephony/PstnIncomingCallNotifier;

    .line 114
    new-instance v0, Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {v0, v1, p0}, Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier$Listener;)V

    iput-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhoneCapabilitiesNotifier:Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;

    .line 116
    return-void
.end method

.method private getPhoneAccountExtras()Landroid/os/Bundle;
    .locals 4

    .prologue
    .line 443
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 446
    const-string/jumbo v1, "carrier_instant_lettering_length_limit_int"

    .line 445
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 448
    const-string/jumbo v2, "carrier_instant_lettering_encoding_string"

    .line 447
    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 449
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 450
    const-string/jumbo v3, "android.telecom.extra.CALL_SUBJECT_MAX_LENGTH"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 452
    const-string/jumbo v1, "android.telecom.extra.CALL_SUBJECT_CHARACTER_ENCODING"

    invoke-virtual {v2, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    return-object v2
.end method

.method private isCarrierEmergencyVideoCallsAllowed()Z
    .locals 2

    .prologue
    .line 405
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 406
    if-eqz v0, :cond_0

    .line 407
    const-string/jumbo v1, "allow_emergency_video_calls_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 406
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierInstantLetteringSupported()Z
    .locals 2

    .prologue
    .line 370
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_0

    .line 372
    const-string/jumbo v1, "carrier_instant_lettering_available_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 371
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierMergeCallSupported()Z
    .locals 2

    .prologue
    .line 382
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 383
    if-eqz v0, :cond_0

    .line 384
    const-string/jumbo v1, "support_conference_call_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 383
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierMergeImsCallSupported()Z
    .locals 2

    .prologue
    .line 394
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 395
    const-string/jumbo v1, "support_ims_conference_call_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isCarrierMergeOfWifiCallsAllowedWhenVoWifiOff()Z
    .locals 2

    .prologue
    .line 431
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 432
    if-eqz v0, :cond_0

    .line 433
    const-string/jumbo v1, "allow_merge_wifi_calls_when_vowifi_off_bool"

    .line 432
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierVideoConferencingSupported()Z
    .locals 2

    .prologue
    .line 417
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 418
    if-eqz v0, :cond_0

    .line 419
    const-string/jumbo v1, "support_video_conference_call_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 418
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierVideoPauseSupported()Z
    .locals 2

    .prologue
    .line 345
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 346
    if-eqz v0, :cond_0

    .line 347
    const-string/jumbo v1, "support_pause_ims_video_calls_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 346
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCarrierVideoPresenceSupported()Z
    .locals 2

    .prologue
    .line 358
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 359
    if-eqz v0, :cond_0

    .line 360
    const-string/jumbo v1, "use_rcs_presence_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 359
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private registerPstnPhoneAccount(ZZ)Landroid/telecom/PhoneAccount;
    .locals 17

    .prologue
    .line 127
    if-eqz p2, :cond_10

    const-string/jumbo v1, "Dummy "

    .line 132
    :goto_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 131
    move/from16 v0, p1

    invoke-static {v2, v1, v0}, Lcom/android/phone/PhoneUtils;->makePstnPhoneAccountHandleWithPrefix(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Z)Landroid/telecom/PhoneAccountHandle;

    move-result-object v11

    .line 135
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v9

    .line 136
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubscriberId()Ljava/lang/String;

    move-result-object v12

    .line 137
    const/4 v7, 0x0

    .line 138
    const/4 v6, -0x1

    .line 139
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v2}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get7(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/telephony/TelephonyManager;->getLine1Number(I)Ljava/lang/String;

    move-result-object v2

    .line 140
    if-nez v2, :cond_0

    .line 141
    const-string/jumbo v2, ""

    .line 143
    :cond_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getLine1Number()Ljava/lang/String;

    move-result-object v3

    .line 144
    if-nez v3, :cond_1

    .line 145
    const-string/jumbo v3, ""

    .line 150
    :cond_1
    const/4 v5, 0x0

    .line 151
    const/4 v4, 0x0

    .line 156
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v8}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get5(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/telephony/SubscriptionManager;

    move-result-object v8

    invoke-virtual {v8, v9}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v8

    .line 157
    if-eqz v8, :cond_2

    .line 158
    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v4

    .line 160
    :cond_2
    if-eqz p1, :cond_11

    .line 161
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f0b04e4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 163
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v8, 0x7f0b04e5

    invoke-virtual {v1, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 203
    :goto_1
    const/16 v8, 0x26

    .line 207
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v9}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f0e0026

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 208
    const/16 v8, 0x36

    .line 211
    :cond_3
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v9}, Lcom/android/internal/telephony/Phone;->isVideoEnabled()Z

    move-result v9

    move-object/from16 v0, p0

    iput-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    .line 213
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v9}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 214
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v10

    .line 213
    invoke-static {v9, v10}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatformForSlot()Z

    move-result v9

    .line 216
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v10}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get3(Lcom/android/services/telephony/TelecomAccountRegistry;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 217
    const-string/jumbo v9, "Disabling video calling for secondary user."

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    move-object/from16 v0, p0

    invoke-static {v0, v9, v10}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 218
    const/4 v9, 0x0

    move-object/from16 v0, p0

    iput-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    .line 219
    const/4 v9, 0x0

    .line 222
    :cond_4
    move-object/from16 v0, p0

    iget-boolean v10, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    if-eqz v10, :cond_5

    .line 223
    or-int/lit8 v8, v8, 0x8

    .line 226
    :cond_5
    if-eqz v9, :cond_6

    .line 227
    or-int/lit16 v8, v8, 0x400

    .line 230
    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierVideoPresenceSupported()Z

    move-result v9

    move-object/from16 v0, p0

    iput-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoPresenceSupported:Z

    .line 231
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    if-eqz v9, :cond_7

    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoPresenceSupported:Z

    if-eqz v9, :cond_7

    .line 232
    or-int/lit16 v8, v8, 0x100

    .line 235
    :cond_7
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    if-eqz v9, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierEmergencyVideoCallsAllowed()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 236
    or-int/lit16 v8, v8, 0x200

    .line 239
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierVideoPauseSupported()Z

    move-result v9

    move-object/from16 v0, p0

    iput-boolean v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoPauseSupported:Z

    .line 240
    new-instance v13, Landroid/os/Bundle;

    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 241
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierInstantLetteringSupported()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 242
    or-int/lit8 v8, v8, 0x40

    .line 243
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->getPhoneAccountExtras()Landroid/os/Bundle;

    move-result-object v9

    invoke-virtual {v13, v9}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 246
    :cond_9
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v9}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 247
    const v10, 0x7f0e0028

    .line 246
    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 248
    if-eqz v9, :cond_a

    xor-int/lit8 v10, p1, 0x1

    if-eqz v10, :cond_a

    .line 251
    const-string/jumbo v10, "android.telecom.extra.SUPPORTS_HANDOVER_FROM"

    invoke-virtual {v13, v10, v9}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 255
    :cond_a
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v9

    iget-object v9, v9, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v9}, Lcom/android/phone/PhoneInterfaceManager;->isRttEnabled()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 256
    or-int/lit16 v8, v8, 0x1000

    .line 259
    :cond_b
    const-string/jumbo v9, "android.telecom.extra.SUPPORTS_VIDEO_CALLING_FALLBACK"

    .line 260
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v10}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 261
    const v14, 0x7f0e002a

    .line 260
    invoke-virtual {v10, v14}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v10

    .line 259
    invoke-virtual {v13, v9, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 263
    const/4 v9, -0x1

    if-eq v6, v9, :cond_c

    .line 264
    const-string/jumbo v9, "android.telecom.extra.SORT_ORDER"

    .line 265
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 264
    invoke-virtual {v13, v9, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierMergeCallSupported()Z

    move-result v6

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeCallSupported:Z

    .line 269
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierMergeImsCallSupported()Z

    move-result v6

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeImsCallSupported:Z

    .line 270
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierVideoConferencingSupported()Z

    move-result v6

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoConferencingSupported:Z

    .line 272
    invoke-direct/range {p0 .. p0}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->isCarrierMergeOfWifiCallsAllowedWhenVoWifiOff()Z

    move-result v6

    .line 271
    move-object/from16 v0, p0

    iput-boolean v6, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeOfWifiCallsAllowedWhenVoWifiOff:Z

    .line 274
    if-eqz p1, :cond_17

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v6}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 275
    const v9, 0x7f0e0025

    .line 274
    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v6

    if-eqz v6, :cond_19

    .line 276
    or-int/lit16 v8, v8, 0x80

    move v10, v8

    .line 279
    :goto_2
    if-nez v5, :cond_d

    .line 281
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v5}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 282
    const v6, 0x7f02007c

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 283
    const v8, 0x7f080073

    const/4 v9, 0x0

    invoke-virtual {v5, v8, v9}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 284
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 286
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    .line 287
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v8

    .line 288
    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v8, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 289
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 290
    invoke-virtual {v8}, Landroid/graphics/Canvas;->getWidth()I

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    move/from16 v0, v16

    invoke-virtual {v6, v15, v0, v9, v14}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 291
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 293
    invoke-static {v5}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v5

    .line 297
    :cond_d
    const-string/jumbo v6, ""

    .line 298
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v8}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get7(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/telephony/TelephonyManager;

    move-result-object v8

    invoke-virtual {v8}, Landroid/telephony/TelephonyManager;->getMergedSubscriberIds()[Ljava/lang/String;

    move-result-object v14

    .line 299
    const/4 v8, 0x0

    .line 300
    if-eqz v14, :cond_e

    if-eqz v12, :cond_e

    xor-int/lit8 v9, p1, 0x1

    if-eqz v9, :cond_e

    .line 301
    const/4 v9, 0x0

    array-length v15, v14

    :goto_3
    if-ge v9, v15, :cond_e

    aget-object v16, v14, v9

    .line 302
    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_18

    .line 303
    const/4 v8, 0x1

    .line 308
    :cond_e
    if-eqz v8, :cond_f

    .line 309
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "group_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 310
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "Adding Merged Account with group: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v6}, Lcom/android/services/telephony/Log;->pii(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    move-object/from16 v0, p0

    invoke-static {v0, v8, v9}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 313
    :cond_f
    invoke-static {v11, v4}, Landroid/telecom/PhoneAccount;->builder(Landroid/telecom/PhoneAccountHandle;Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v4

    .line 314
    const-string/jumbo v8, "tel"

    const/4 v9, 0x0

    invoke-static {v8, v2, v9}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 313
    invoke-virtual {v4, v2}, Landroid/telecom/PhoneAccount$Builder;->setAddress(Landroid/net/Uri;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    .line 316
    const-string/jumbo v4, "tel"

    const/4 v8, 0x0

    invoke-static {v4, v3, v8}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 313
    invoke-virtual {v2, v3}, Landroid/telecom/PhoneAccount$Builder;->setSubscriptionAddress(Landroid/net/Uri;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/telecom/PhoneAccount$Builder;->setCapabilities(I)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/telecom/PhoneAccount$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/telecom/PhoneAccount$Builder;->setHighlightColor(I)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/telecom/PhoneAccount$Builder;->setShortDescription(Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v1

    .line 321
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    .line 322
    const-string/jumbo v3, "tel"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string/jumbo v3, "voicemail"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 321
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 313
    invoke-virtual {v1, v2}, Landroid/telecom/PhoneAccount$Builder;->setSupportedUriSchemes(Ljava/util/List;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/telecom/PhoneAccount$Builder;->setExtras(Landroid/os/Bundle;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/telecom/PhoneAccount$Builder;->setGroupId(Ljava/lang/String;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/PhoneAccount$Builder;->build()Landroid/telecom/PhoneAccount;

    move-result-object v1

    .line 328
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v2}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get6(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/telecom/TelecomManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/telecom/TelecomManager;->registerPhoneAccount(Landroid/telecom/PhoneAccount;)V

    .line 330
    return-object v1

    .line 127
    :cond_10
    const-string/jumbo v1, ""

    goto/16 :goto_0

    .line 164
    :cond_11
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v10}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get7(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/telephony/TelephonyManager;

    move-result-object v10

    invoke-virtual {v10}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v10

    const/4 v13, 0x1

    if-ne v10, v13, :cond_13

    .line 168
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 169
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    goto/16 :goto_1

    .line 171
    :cond_12
    const/4 v4, 0x0

    const/4 v1, 0x0

    goto/16 :goto_1

    .line 174
    :cond_13
    if-eqz v8, :cond_14

    .line 175
    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v4

    .line 176
    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v6

    .line 177
    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getIconTint()I

    move-result v7

    .line 178
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v5}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/telephony/SubscriptionInfo;->createIconBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v5

    .line 182
    :cond_14
    invoke-static {v6}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v8

    if-eqz v8, :cond_16

    .line 183
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    .line 188
    :goto_4
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_15

    .line 190
    const-string/jumbo v4, "Could not get a display name for subid: %d"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v13, 0x0

    aput-object v9, v10, v13

    move-object/from16 v0, p0

    invoke-static {v0, v4, v10}, Lcom/android/services/telephony/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 191
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v4}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    .line 192
    const/4 v10, 0x0

    aput-object v8, v9, v10

    const v10, 0x7f0b04e6

    .line 191
    invoke-virtual {v4, v10, v9}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 197
    :cond_15
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 198
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v9}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    .line 199
    const/4 v13, 0x0

    aput-object v8, v10, v13

    const v8, 0x7f0b04e6

    .line 198
    invoke-virtual {v9, v8, v10}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1

    .line 185
    :cond_16
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v8}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get2(Lcom/android/services/telephony/TelecomAccountRegistry;)Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v10, 0x7f0b0074

    invoke-virtual {v8, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_4

    :cond_17
    move v10, v8

    .line 275
    goto/16 :goto_2

    .line 301
    :cond_18
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    :cond_19
    move v10, v8

    goto/16 :goto_2
.end method


# virtual methods
.method public getPhoneAccountHandle()Landroid/telecom/PhoneAccountHandle;
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 334
    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    invoke-virtual {v0}, Landroid/telecom/PhoneAccount;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public isMergeCallSupported()Z
    .locals 1

    .prologue
    .line 499
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeCallSupported:Z

    return v0
.end method

.method public isMergeImsCallSupported()Z
    .locals 1

    .prologue
    .line 507
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeImsCallSupported:Z

    return v0
.end method

.method public isMergeOfWifiCallsAllowedWhenVoWifiOff()Z
    .locals 1

    .prologue
    .line 523
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsMergeOfWifiCallsAllowedWhenVoWifiOff:Z

    return v0
.end method

.method public isVideoConferencingSupported()Z
    .locals 1

    .prologue
    .line 515
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoConferencingSupported:Z

    return v0
.end method

.method public isVideoPauseSupported()Z
    .locals 1

    .prologue
    .line 491
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoPauseSupported:Z

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onVideoCapabilitiesChanged(Z)V
    .locals 3

    .prologue
    .line 465
    iput-boolean p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsVideoCapable:Z

    .line 466
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get1(Lcom/android/services/telephony/TelecomAccountRegistry;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 467
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get0(Lcom/android/services/telephony/TelecomAccountRegistry;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-nez v0, :cond_0

    monitor-exit v1

    .line 472
    return-void

    .line 474
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsEmergency:Z

    iget-boolean v2, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsDummy:Z

    invoke-direct {p0, v0, v2}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->registerPstnPhoneAccount(ZZ)Landroid/telecom/PhoneAccount;

    move-result-object v0

    iput-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    .line 476
    return-void

    .line 466
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method teardown()V
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIncomingCallNotifier:Lcom/android/services/telephony/PstnIncomingCallNotifier;

    invoke-virtual {v0}, Lcom/android/services/telephony/PstnIncomingCallNotifier;->teardown()V

    .line 120
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mPhoneCapabilitiesNotifier:Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;

    invoke-virtual {v0}, Lcom/android/services/telephony/PstnPhoneCapabilitiesNotifier;->teardown()V

    .line 121
    return-void
.end method

.method public updateRttCapability()V
    .locals 3

    .prologue
    .line 479
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    iget-object v0, v0, Lcom/android/phone/PhoneGlobals;->phoneMgr:Lcom/android/phone/PhoneInterfaceManager;

    invoke-virtual {v0}, Lcom/android/phone/PhoneInterfaceManager;->isRttEnabled()Z

    move-result v0

    .line 480
    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    const/16 v2, 0x1000

    invoke-virtual {v1, v2}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v1

    .line 481
    if-eq v0, v1, :cond_0

    .line 482
    iget-boolean v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsEmergency:Z

    iget-boolean v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mIsDummy:Z

    invoke-direct {p0, v0, v1}, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->registerPstnPhoneAccount(ZZ)Landroid/telecom/PhoneAccount;

    move-result-object v0

    iput-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$AccountEntry;->mAccount:Landroid/telecom/PhoneAccount;

    .line 484
    :cond_0
    return-void
.end method
