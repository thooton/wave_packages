.class Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;
.super Landroid/os/Handler;
.source "MobileNetworkSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;


# direct methods
.method private constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    .prologue
    .line 1258
    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    return-void
.end method

.method private handleSetPreferredNetworkTypeResponse(Landroid/os/Message;)V
    .locals 5

    .prologue
    .line 1272
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 1273
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1276
    :cond_0
    return-void

    .line 1279
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1280
    iget-object v1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 1282
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_4

    .line 1284
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 1285
    const-string/jumbo v2, "preferred_network_mode_key"

    .line 1284
    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1286
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get1(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Landroid/preference/ListPreference;

    move-result-object v0

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1288
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1289
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1287
    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1293
    :cond_2
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-virtual {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    const-string/jumbo v2, "enabled_networks_key"

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1294
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get0(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Landroid/preference/ListPreference;

    move-result-object v0

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1296
    iget-object v2, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v2}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-get2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1297
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1295
    invoke-static {v2, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1306
    :cond_3
    :goto_0
    return-void

    .line 1302
    :cond_4
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "handleSetPreferredNetworkTypeResponse:exception in setting network mode."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1304
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap7(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    goto :goto_0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .prologue
    .line 1264
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 1269
    :goto_0
    return-void

    .line 1266
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$MyHandler;->handleSetPreferredNetworkTypeResponse(Landroid/os/Message;)V

    goto :goto_0

    .line 1264
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
