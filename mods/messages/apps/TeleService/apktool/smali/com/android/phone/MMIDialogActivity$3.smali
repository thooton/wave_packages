.class Lcom/android/phone/MMIDialogActivity$3;
.super Landroid/os/Handler;
.source "MMIDialogActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/MMIDialogActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/MMIDialogActivity;


# direct methods
.method constructor <init>(Lcom/android/phone/MMIDialogActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/MMIDialogActivity$3;->this$0:Lcom/android/phone/MMIDialogActivity;

    .line 86
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 89
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    .line 102
    :goto_0
    return-void

    .line 91
    :sswitch_0
    iget-object v1, p0, Lcom/android/phone/MMIDialogActivity$3;->this$0:Lcom/android/phone/MMIDialogActivity;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/MmiCode;

    invoke-static {v1, v0}, Lcom/android/phone/MMIDialogActivity;->-wrap1(Lcom/android/phone/MMIDialogActivity;Lcom/android/internal/telephony/MmiCode;)V

    goto :goto_0

    .line 94
    :sswitch_1
    iget-object v0, p0, Lcom/android/phone/MMIDialogActivity$3;->this$0:Lcom/android/phone/MMIDialogActivity;

    invoke-static {v0}, Lcom/android/phone/MMIDialogActivity;->-wrap0(Lcom/android/phone/MMIDialogActivity;)V

    goto :goto_0

    .line 98
    :sswitch_2
    invoke-static {}, Lcom/android/phone/PhoneUtils;->removeMMIDialog()V

    .line 99
    iget-object v0, p0, Lcom/android/phone/MMIDialogActivity$3;->this$0:Lcom/android/phone/MMIDialogActivity;

    invoke-static {v0}, Lcom/android/phone/MMIDialogActivity;->-wrap0(Lcom/android/phone/MMIDialogActivity;)V

    goto :goto_0

    .line 89
    nop

    :sswitch_data_0
    .sparse-switch
        0x34 -> :sswitch_0
        0x35 -> :sswitch_1
        0x68 -> :sswitch_2
    .end sparse-switch
.end method
