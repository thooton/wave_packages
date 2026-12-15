.class Lcom/android/phone/settings/VoicemailSettingsActivity$2;
.super Landroid/os/Handler;
.source "VoicemailSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/VoicemailSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/VoicemailSettingsActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    .line 816
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 819
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 821
    iget v3, p1, Landroid/os/Message;->what:I

    packed-switch v3, :pswitch_data_0

    move v2, v1

    .line 865
    :goto_0
    if-eqz v2, :cond_1

    .line 867
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 868
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    const/16 v1, 0x259

    invoke-static {v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap3(Lcom/android/phone/settings/VoicemailSettingsActivity;I)V

    .line 870
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap5(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    .line 872
    :cond_1
    return-void

    .line 823
    :pswitch_0
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v1, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-set2(Lcom/android/phone/settings/VoicemailSettingsActivity;Landroid/os/AsyncResult;)Landroid/os/AsyncResult;

    .line 824
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap2(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-set1(Lcom/android/phone/settings/VoicemailSettingsActivity;Z)Z

    .line 825
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v0

    .line 826
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get3(Lcom/android/phone/settings/VoicemailSettingsActivity;)Lcom/android/phone/SubscriptionInfoHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/phone/SubscriptionInfoHelper;->getSubId()I

    move-result v1

    .line 825
    invoke-virtual {v0, v1}, Lcom/android/phone/PhoneGlobals;->refreshMwiIndicator(I)V

    goto :goto_0

    .line 830
    :pswitch_1
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v3}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Ljava/util/Map;

    move-result-object v3

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_2

    .line 832
    invoke-static {}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Error in setting fwd# "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 833
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 832
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    :cond_2
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap0(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 836
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 838
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap7(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    move v0, v1

    :goto_1
    move v2, v0

    .line 860
    goto/16 :goto_0

    .line 840
    :cond_3
    invoke-static {}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get0()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "Overall fwd changes completed in failure. Check if we need to try rollback for some settings."

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-set0(Lcom/android/phone/settings/VoicemailSettingsActivity;Z)Z

    .line 844
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 845
    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 846
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 847
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_4

    .line 849
    invoke-static {}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get0()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "Rollback will be required"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0, v2}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-set0(Lcom/android/phone/settings/VoicemailSettingsActivity;Z)Z

    .line 854
    :cond_5
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get2(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 855
    invoke-static {}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get0()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "No rollback needed."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    move v0, v2

    .line 857
    goto :goto_1

    :cond_7
    move v0, v1

    goto :goto_1

    .line 821
    nop

    :pswitch_data_0
    .packed-switch 0x1f4
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
