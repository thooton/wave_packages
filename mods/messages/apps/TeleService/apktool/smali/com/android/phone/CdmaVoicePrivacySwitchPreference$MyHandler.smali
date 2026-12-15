.class Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;
.super Landroid/os/Handler;
.source "CdmaVoicePrivacySwitchPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CdmaVoicePrivacySwitchPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;


# direct methods
.method private constructor <init>(Lcom/android/phone/CdmaVoicePrivacySwitchPreference;)V
    .locals 0

    .prologue
    .line 62
    iput-object p1, p0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/phone/CdmaVoicePrivacySwitchPreference;Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;-><init>(Lcom/android/phone/CdmaVoicePrivacySwitchPreference;)V

    return-void
.end method

.method private handleGetVPResponse(Landroid/os/Message;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 79
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 81
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_0

    .line 83
    iget-object v0, p0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    invoke-virtual {v0, v1}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;->setEnabled(Z)V

    .line 92
    :goto_0
    return-void

    .line 86
    :cond_0
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    aget v2, v0, v1

    .line 87
    iget-object v3, p0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;->setChecked(Z)V

    .line 89
    iget-object v0, p0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    invoke-virtual {v0}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 90
    const-string/jumbo v1, "enhanced_voice_privacy_enabled"

    .line 89
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    :cond_1
    move v0, v1

    .line 87
    goto :goto_1
.end method

.method private handleSetVPResponse(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 95
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 97
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 102
    iget-object v0, p0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->this$0:Lcom/android/phone/CdmaVoicePrivacySwitchPreference;

    iget-object v0, v0, Lcom/android/phone/CdmaVoicePrivacySwitchPreference;->phone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->getEnhancedVoicePrivacy(Landroid/os/Message;)V

    .line 103
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .prologue
    .line 68
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 76
    :goto_0
    return-void

    .line 70
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->handleGetVPResponse(Landroid/os/Message;)V

    goto :goto_0

    .line 73
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/android/phone/CdmaVoicePrivacySwitchPreference$MyHandler;->handleSetVPResponse(Landroid/os/Message;)V

    goto :goto_0

    .line 68
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
