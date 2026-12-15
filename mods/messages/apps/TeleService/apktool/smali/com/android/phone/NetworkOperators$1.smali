.class Lcom/android/phone/NetworkOperators$1;
.super Landroid/os/Handler;
.source "NetworkOperators.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/NetworkOperators;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/NetworkOperators;


# direct methods
.method constructor <init>(Lcom/android/phone/NetworkOperators;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    .line 140
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 144
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    .line 197
    :cond_0
    :goto_0
    return-void

    .line 146
    :sswitch_0
    sget-boolean v0, Landroid/os/Build;->IS_VZW:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->isLaunchedFromMobileNetworkSettings()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 147
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-wrap3(Lcom/android/phone/NetworkOperators;)V

    .line 151
    :goto_1
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-wrap0(Lcom/android/phone/NetworkOperators;)V

    .line 153
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 156
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    iget v3, v3, Lcom/android/phone/NetworkOperators;->mPhoneId:I

    invoke-static {v3}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 158
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->getSimStateForSlotIndex(I)I

    move-result v3

    .line 157
    if-eq v1, v3, :cond_1

    .line 159
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_3

    .line 160
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    const-string/jumbo v4, "automatic network selection: failed!"

    invoke-static {v3, v4}, Lcom/android/phone/NetworkOperators;->-wrap1(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V

    .line 161
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Lcom/android/phone/NetworkOperators;->displayNetworkSelectionFailed(Ljava/lang/Throwable;)V

    .line 168
    :cond_1
    :goto_2
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v3}, Lcom/android/phone/NetworkOperators;->-get1(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 169
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v3}, Lcom/android/phone/NetworkOperators;->-get1(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;

    move-result-object v3

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_4

    move v0, v1

    :goto_3
    invoke-interface {v3, v0}, Lcom/android/phone/NetworkOperators$NetworkOperatorsCallback;->setNetworkSelectionAutomaticDone(Z)V

    goto :goto_0

    .line 149
    :cond_2
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-get0(Lcom/android/phone/NetworkOperators;)Landroid/preference/TwoStatePreference;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setEnabled(Z)V

    goto :goto_1

    .line 163
    :cond_3
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    const-string/jumbo v4, "automatic network selection: succeeded!"

    invoke-static {v3, v4}, Lcom/android/phone/NetworkOperators;->-wrap1(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V

    .line 164
    iget-object v3, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-virtual {v3}, Lcom/android/phone/NetworkOperators;->displayNetworkSelectionSucceeded()V

    goto :goto_2

    :cond_4
    move v0, v2

    .line 169
    goto :goto_3

    .line 174
    :sswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 175
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_5

    .line 176
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    const-string/jumbo v1, "get network selection mode: failed!"

    invoke-static {v0, v1}, Lcom/android/phone/NetworkOperators;->-wrap1(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 177
    :cond_5
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v3, :cond_0

    .line 179
    :try_start_0
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    .line 180
    const/4 v3, 0x0

    aget v0, v0, v3

    if-nez v0, :cond_7

    .line 182
    :goto_4
    iget-object v2, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "get network selection mode: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 183
    if-eqz v1, :cond_8

    const-string/jumbo v0, "auto"

    .line 182
    :goto_5
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 183
    const-string/jumbo v3, " selection"

    .line 182
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/phone/NetworkOperators;->-wrap1(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-get0(Lcom/android/phone/NetworkOperators;)Landroid/preference/TwoStatePreference;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 186
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-get0(Lcom/android/phone/NetworkOperators;)Landroid/preference/TwoStatePreference;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 188
    :cond_6
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-get2(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkSelectListPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    invoke-static {v0}, Lcom/android/phone/NetworkOperators;->-get2(Lcom/android/phone/NetworkOperators;)Lcom/android/phone/NetworkSelectListPreference;

    move-result-object v0

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->setEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 191
    :catch_0
    move-exception v0

    .line 192
    iget-object v0, p0, Lcom/android/phone/NetworkOperators$1;->this$0:Lcom/android/phone/NetworkOperators;

    const-string/jumbo v1, "get network selection mode: unable to parse result."

    invoke-static {v0, v1}, Lcom/android/phone/NetworkOperators;->-wrap2(Lcom/android/phone/NetworkOperators;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_7
    move v1, v2

    .line 180
    goto :goto_4

    .line 183
    :cond_8
    :try_start_1
    const-string/jumbo v0, "manual"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    .line 144
    nop

    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_0
        0xc8 -> :sswitch_1
    .end sparse-switch
.end method
