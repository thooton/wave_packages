.class Lcom/android/phone/CarrierConfigLoader$1;
.super Landroid/os/Handler;
.source "CarrierConfigLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CarrierConfigLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/CarrierConfigLoader;


# direct methods
.method constructor <init>(Lcom/android/phone/CarrierConfigLoader;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    .line 158
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    .prologue
    const/4 v5, 0x5

    const/4 v7, 0x1

    const/4 v1, 0x0

    const/4 v6, -0x1

    const/4 v4, 0x0

    .line 161
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mHandler: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, " phoneId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 169
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 379
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 173
    :pswitch_1
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 174
    if-eqz v0, :cond_1

    .line 175
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isShuttingDown()Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get1(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v0

    aget-object v0, v0, v2

    if-nez v0, :cond_2

    .line 181
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get0(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v0

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    .line 184
    :cond_2
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get1(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v0

    aput-object v4, v0, v2

    .line 185
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get0(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v0

    aput-object v4, v0, v2

    .line 186
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v0

    aput-object v4, v0, v2

    .line 187
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto :goto_0

    :pswitch_2
    move v0, v1

    .line 191
    :goto_1
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 195
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get4(Lcom/android/phone/CarrierConfigLoader;)[Z

    move-result-object v1

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_3

    .line 196
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1, v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap10(Lcom/android/phone/CarrierConfigLoader;I)V

    .line 191
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 202
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 205
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v2, v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap3(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    .line 207
    :goto_2
    if-ge v1, v0, :cond_0

    .line 208
    iget-object v2, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v2, v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap10(Lcom/android/phone/CarrierConfigLoader;I)V

    .line 207
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 214
    :pswitch_4
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap5(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v0

    .line 215
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v1

    .line 217
    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4}, Lcom/android/phone/CarrierConfigLoader;->-get5(Lcom/android/phone/CarrierConfigLoader;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0, v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap0(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 219
    if-eqz v0, :cond_4

    .line 221
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Loaded config from XML. package="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 222
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4}, Lcom/android/phone/CarrierConfigLoader;->-get5(Lcom/android/phone/CarrierConfigLoader;)Ljava/lang/String;

    move-result-object v4

    .line 221
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 223
    const-string/jumbo v4, " phoneId="

    .line 221
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 225
    const-string/jumbo v4, " operator="

    .line 221
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 220
    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 226
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get1(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v1

    aput-object v0, v1, v2

    .line 227
    invoke-virtual {p0, v5, v2, v6}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 228
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string/jumbo v2, "loaded_from_xml"

    invoke-virtual {v1, v2, v7}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 229
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get3(Lcom/android/phone/CarrierConfigLoader;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0

    .line 231
    :cond_4
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v3}, Lcom/android/phone/CarrierConfigLoader;->-get5(Lcom/android/phone/CarrierConfigLoader;)Ljava/lang/String;

    move-result-object v3

    .line 232
    const/4 v4, 0x3

    .line 231
    invoke-static {v0, v3, v2, v4, v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap2(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;IILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 233
    const/16 v0, 0xa

    invoke-virtual {p0, v0, v2, v6}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 234
    const-wide/16 v2, 0x7530

    .line 233
    invoke-virtual {p0, v0, v2, v3}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_0

    .line 237
    :cond_5
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 243
    :pswitch_5
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/android/phone/CarrierConfigLoader$1;->removeMessages(I)V

    .line 244
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "operator_number"

    const-string/jumbo v3, ""

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 245
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap1(Lcom/android/phone/CarrierConfigLoader;I)Landroid/service/carrier/CarrierIdentifier;

    move-result-object v3

    .line 246
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    .line 248
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v4

    aget-object v4, v4, v2

    if-ne v4, v0, :cond_6

    iget-object v4, v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    if-nez v4, :cond_7

    .line 249
    :cond_6
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 254
    :cond_7
    :try_start_0
    iget-object v0, v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    .line 253
    invoke-static {v0}, Landroid/service/carrier/ICarrierService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/carrier/ICarrierService;

    move-result-object v0

    .line 255
    invoke-interface {v0, v3}, Landroid/service/carrier/ICarrierService;->getCarrierConfig(Landroid/service/carrier/CarrierIdentifier;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 256
    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v3, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap5(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v3

    .line 257
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    iget-object v5, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v5}, Lcom/android/phone/CarrierConfigLoader;->-get5(Lcom/android/phone/CarrierConfigLoader;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3, v1, v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap9(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 259
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get1(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v1

    aput-object v0, v1, v2

    .line 260
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 261
    :catch_0
    move-exception v0

    .line 263
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to get carrier config: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap8(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 265
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 264
    :catchall_0
    move-exception v0

    .line 265
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v3}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v3

    aget-object v2, v3, v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 264
    throw v0

    .line 270
    :pswitch_6
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 271
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 277
    :pswitch_7
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v3, "operator_number"

    const-string/jumbo v4, ""

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 278
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string/jumbo v4, "loaded_from_xml"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_8

    .line 279
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    if-eqz v1, :cond_0

    .line 282
    :cond_8
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap4(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v1

    .line 283
    if-eqz v1, :cond_9

    .line 284
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Found carrier config app: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, " operator: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 286
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {p0, v2, v1}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string/jumbo v3, "operator_number"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    invoke-virtual {p0, v1}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0

    .line 290
    :cond_9
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 295
    :pswitch_8
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap4(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v0

    .line 296
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap5(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v1

    .line 297
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string/jumbo v4, "operator_number"

    const-string/jumbo v5, ""

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 299
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4, v0, v1, v3}, Lcom/android/phone/CarrierConfigLoader;->-wrap0(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 300
    if-eqz v1, :cond_a

    .line 302
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Loaded config from XML. package="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 304
    const-string/jumbo v4, " phoneId="

    .line 302
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 306
    const-string/jumbo v4, " operator="

    .line 302
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 301
    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 307
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get0(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v0

    aput-object v1, v0, v2

    .line 308
    const/4 v0, 0x6

    invoke-virtual {p0, v0, v2, v6}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 309
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string/jumbo v2, "loaded_from_xml"

    invoke-virtual {v1, v2, v7}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 310
    invoke-virtual {p0, v0}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0

    .line 312
    :cond_a
    if-eqz v0, :cond_b

    .line 313
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    .line 314
    const/4 v4, 0x4

    .line 313
    invoke-static {v1, v0, v2, v4, v3}, Lcom/android/phone/CarrierConfigLoader;->-wrap2(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;IILjava/lang/String;)Z

    move-result v0

    .line 312
    if-eqz v0, :cond_b

    .line 315
    const/16 v0, 0xb

    invoke-virtual {p0, v0, v2, v6}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 316
    const-wide/16 v2, 0x7530

    .line 315
    invoke-virtual {p0, v0, v2, v3}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_0

    .line 319
    :cond_b
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 325
    :pswitch_9
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/android/phone/CarrierConfigLoader$1;->removeMessages(I)V

    .line 326
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "operator_number"

    const-string/jumbo v3, ""

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 327
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap1(Lcom/android/phone/CarrierConfigLoader;I)Landroid/service/carrier/CarrierIdentifier;

    move-result-object v3

    .line 328
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    .line 330
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v4

    aget-object v4, v4, v2

    if-ne v4, v0, :cond_c

    .line 331
    iget-object v4, v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    if-nez v4, :cond_d

    .line 332
    :cond_c
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 337
    :cond_d
    :try_start_2
    iget-object v0, v0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    .line 336
    invoke-static {v0}, Landroid/service/carrier/ICarrierService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/carrier/ICarrierService;

    move-result-object v0

    .line 338
    invoke-interface {v0, v3}, Landroid/service/carrier/ICarrierService;->getCarrierConfig(Landroid/service/carrier/CarrierIdentifier;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 339
    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v3, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap4(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v3

    .line 340
    iget-object v4, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v4, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap5(Lcom/android/phone/CarrierConfigLoader;I)Ljava/lang/String;

    move-result-object v4

    .line 341
    iget-object v5, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v5, v3, v4, v1, v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap9(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 342
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get0(Lcom/android/phone/CarrierConfigLoader;)[Landroid/os/PersistableBundle;

    move-result-object v1

    aput-object v0, v1, v2

    .line 343
    const/4 v0, 0x6

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/phone/CarrierConfigLoader$1;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/CarrierConfigLoader$1;->sendMessage(Landroid/os/Message;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 348
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 344
    :catch_1
    move-exception v0

    .line 346
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to get carrier config: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap8(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 348
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto/16 :goto_0

    .line 347
    :catchall_1
    move-exception v0

    .line 348
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v3}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v3

    aget-object v2, v3, v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 347
    throw v0

    .line 353
    :pswitch_a
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 354
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 360
    :pswitch_b
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v3, "loaded_from_xml"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 361
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get6(Lcom/android/phone/CarrierConfigLoader;)[Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;

    move-result-object v0

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    .line 364
    :cond_e
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0, v2}, Lcom/android/phone/CarrierConfigLoader;->-wrap6(Lcom/android/phone/CarrierConfigLoader;I)V

    goto/16 :goto_0

    .line 369
    :pswitch_c
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get2(Lcom/android/phone/CarrierConfigLoader;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 370
    const-string/jumbo v1, "build_fingerprint"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 371
    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 372
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Build fingerprint changed. old: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 373
    const-string/jumbo v2, " new: "

    .line 372
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 373
    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 372
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 374
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$1;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1, v4}, Lcom/android/phone/CarrierConfigLoader;->-wrap3(Lcom/android/phone/CarrierConfigLoader;Ljava/lang/String;)Z

    .line 375
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "build_fingerprint"

    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 169
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_9
        :pswitch_7
        :pswitch_b
        :pswitch_4
        :pswitch_8
        :pswitch_3
        :pswitch_6
        :pswitch_a
        :pswitch_c
        :pswitch_2
    .end packed-switch
.end method
