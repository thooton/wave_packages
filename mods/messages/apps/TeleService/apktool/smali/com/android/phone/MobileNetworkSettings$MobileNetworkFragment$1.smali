.class Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;
.super Landroid/telephony/PhoneStateListener;
.source "MobileNetworkSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;


# direct methods
.method constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    .line 251
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 3

    .prologue
    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "PhoneStateListener.onCallStateChanged: state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap3(Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    .line 263
    if-nez v1, :cond_0

    .line 264
    return-void

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 268
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 270
    :goto_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 271
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap1(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Landroid/content/Context;Landroid/os/PersistableBundle;)Z

    move-result v0

    .line 273
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    const-string/jumbo v2, "enhanced_4g_lte"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 274
    if-eqz v1, :cond_1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$1;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap0(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Z

    move-result v0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 276
    :cond_1
    return-void

    .line 268
    :cond_2
    const/4 v0, -0x1

    goto :goto_0

    .line 274
    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method
