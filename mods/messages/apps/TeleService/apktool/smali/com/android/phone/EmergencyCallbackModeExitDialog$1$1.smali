.class Lcom/android/phone/EmergencyCallbackModeExitDialog$1$1;
.super Ljava/lang/Object;
.source "EmergencyCallbackModeExitDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyCallbackModeExitDialog$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/EmergencyCallbackModeExitDialog$1;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyCallbackModeExitDialog$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyCallbackModeExitDialog$1$1;->this$1:Lcom/android/phone/EmergencyCallbackModeExitDialog$1;

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 176
    iget-object v0, p0, Lcom/android/phone/EmergencyCallbackModeExitDialog$1$1;->this$1:Lcom/android/phone/EmergencyCallbackModeExitDialog$1;

    iget-object v0, v0, Lcom/android/phone/EmergencyCallbackModeExitDialog$1;->this$0:Lcom/android/phone/EmergencyCallbackModeExitDialog;

    invoke-static {v0}, Lcom/android/phone/EmergencyCallbackModeExitDialog;->-wrap1(Lcom/android/phone/EmergencyCallbackModeExitDialog;)V

    .line 177
    return-void
.end method
