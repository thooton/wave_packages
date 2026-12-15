.class Lcom/android/phone/EmergencyCallbackModeExitDialog$5;
.super Landroid/os/CountDownTimer;
.source "EmergencyCallbackModeExitDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyCallbackModeExitDialog;->showEmergencyCallbackModeExitDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyCallbackModeExitDialog;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyCallbackModeExitDialog;JJ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyCallbackModeExitDialog$5;->this$0:Lcom/android/phone/EmergencyCallbackModeExitDialog;

    .line 203
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 1
    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 0

    .prologue
    .line 213
    return-void
.end method

.method public onTick(J)V
    .locals 3

    .prologue
    .line 206
    iget-object v0, p0, Lcom/android/phone/EmergencyCallbackModeExitDialog$5;->this$0:Lcom/android/phone/EmergencyCallbackModeExitDialog;

    invoke-static {v0, p1, p2}, Lcom/android/phone/EmergencyCallbackModeExitDialog;->-wrap0(Lcom/android/phone/EmergencyCallbackModeExitDialog;J)Ljava/lang/CharSequence;

    move-result-object v0

    .line 207
    iget-object v1, p0, Lcom/android/phone/EmergencyCallbackModeExitDialog$5;->this$0:Lcom/android/phone/EmergencyCallbackModeExitDialog;

    iget-object v1, v1, Lcom/android/phone/EmergencyCallbackModeExitDialog;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 208
    return-void
.end method
