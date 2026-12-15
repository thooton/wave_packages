.class Lcom/android/phone/NetworkSelectListPreference$1;
.super Landroid/os/Handler;
.source "NetworkSelectListPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/NetworkSelectListPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/NetworkSelectListPreference;


# direct methods
.method constructor <init>(Lcom/android/phone/NetworkSelectListPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    .line 88
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .prologue
    .line 92
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    .line 120
    :goto_0
    return-void

    .line 94
    :sswitch_0
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v0, v2}, Lcom/android/phone/NetworkSelectListPreference;->networksListLoaded(Ljava/util/List;I)V

    goto :goto_0

    .line 98
    :sswitch_1
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    const-string/jumbo v1, "hideProgressPanel"

    invoke-static {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->-wrap2(Lcom/android/phone/NetworkSelectListPreference;Ljava/lang/String;)V

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v0}, Lcom/android/phone/NetworkSelectListPreference;->-wrap1(Lcom/android/phone/NetworkSelectListPreference;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    :goto_1
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->setEnabled(Z)V

    .line 105
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 106
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    .line 107
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    const-string/jumbo v2, "manual network selection: failed!"

    invoke-static {v1, v2}, Lcom/android/phone/NetworkSelectListPreference;->-wrap2(Lcom/android/phone/NetworkSelectListPreference;Ljava/lang/String;)V

    .line 108
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v1}, Lcom/android/phone/NetworkSelectListPreference;->-get1(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/phone/NetworkOperators;

    move-result-object v1

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v1, v0}, Lcom/android/phone/NetworkOperators;->displayNetworkSelectionFailed(Ljava/lang/Throwable;)V

    .line 116
    :goto_2
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v0}, Lcom/android/phone/NetworkSelectListPreference;->-get1(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/phone/NetworkOperators;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->getNetworkSelectionMode()V

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "manual network selection: succeeded!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 112
    iget-object v2, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    iget-object v3, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v3}, Lcom/android/phone/NetworkSelectListPreference;->-get2(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/internal/telephony/OperatorInfo;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/phone/NetworkSelectListPreference;->-wrap0(Lcom/android/phone/NetworkSelectListPreference;Lcom/android/internal/telephony/OperatorInfo;)Ljava/lang/String;

    move-result-object v2

    .line 111
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->-wrap2(Lcom/android/phone/NetworkSelectListPreference;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$1;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v0}, Lcom/android/phone/NetworkSelectListPreference;->-get1(Lcom/android/phone/NetworkSelectListPreference;)Lcom/android/phone/NetworkOperators;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/phone/NetworkOperators;->displayNetworkSelectionSucceeded()V

    goto :goto_2

    .line 101
    :catch_0
    move-exception v0

    goto :goto_1

    .line 92
    nop

    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_0
        0xc8 -> :sswitch_1
    .end sparse-switch
.end method
