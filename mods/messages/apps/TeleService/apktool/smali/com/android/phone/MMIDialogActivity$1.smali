.class Lcom/android/phone/MMIDialogActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MMIDialogActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MMIDialogActivity;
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
    iput-object p1, p0, Lcom/android/phone/MMIDialogActivity$1;->this$0:Lcom/android/phone/MMIDialogActivity;

    .line 61
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 64
    invoke-static {}, Lcom/android/phone/PhoneUtils;->removeMMIDialog()V

    .line 65
    iget-object v0, p0, Lcom/android/phone/MMIDialogActivity$1;->this$0:Lcom/android/phone/MMIDialogActivity;

    invoke-static {v0}, Lcom/android/phone/MMIDialogActivity;->-wrap0(Lcom/android/phone/MMIDialogActivity;)V

    .line 66
    return-void
.end method
