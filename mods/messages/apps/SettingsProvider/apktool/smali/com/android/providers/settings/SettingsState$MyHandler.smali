.class final Lcom/android/providers/settings/SettingsState$MyHandler;
.super Landroid/os/Handler;
.source "SettingsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/providers/settings/SettingsState;


# direct methods
.method public constructor <init>(Lcom/android/providers/settings/SettingsState;Landroid/os/Looper;)V
    .locals 0

    .prologue
    .line 796
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$MyHandler;->this$0:Lcom/android/providers/settings/SettingsState;

    .line 797
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 798
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 802
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 812
    :cond_0
    :goto_0
    return-void

    .line 804
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    .line 805
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$MyHandler;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-static {v1}, Lcom/android/providers/settings/SettingsState;->-wrap0(Lcom/android/providers/settings/SettingsState;)V

    .line 806
    if-eqz v0, :cond_0

    .line 807
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 802
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
