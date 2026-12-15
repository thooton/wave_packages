.class Lcom/android/phone/settings/VoicemailSettingsActivity$3;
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
    iput-object p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    .line 878
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .prologue
    .line 881
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 882
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 901
    :goto_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get4(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get5(Lcom/android/phone/settings/VoicemailSettingsActivity;)Landroid/os/AsyncResult;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 902
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get2(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap0(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z

    move-result v0

    .line 903
    :goto_1
    if-eqz v0, :cond_1

    .line 905
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    const/16 v1, 0x25b

    invoke-static {v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap3(Lcom/android/phone/settings/VoicemailSettingsActivity;I)V

    .line 906
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-wrap6(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    .line 908
    :cond_1
    return-void

    .line 885
    :pswitch_0
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v1, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-set2(Lcom/android/phone/settings/VoicemailSettingsActivity;Landroid/os/AsyncResult;)Landroid/os/AsyncResult;

    goto :goto_0

    .line 890
    :pswitch_1
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;->this$0:Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-static {v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->-get1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Ljava/util/Map;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 891
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_0

    .line 902
    :cond_2
    const/4 v0, 0x1

    goto :goto_1

    .line 901
    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    .line 882
    :pswitch_data_0
    .packed-switch 0x1f4
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
