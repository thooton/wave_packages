.class Lcom/android/phone/ErrorDialogActivity$5;
.super Ljava/lang/Object;
.source "ErrorDialogActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/ErrorDialogActivity;->showMissingVoicemailErrorDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/ErrorDialogActivity;


# direct methods
.method constructor <init>(Lcom/android/phone/ErrorDialogActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/ErrorDialogActivity$5;->this$0:Lcom/android/phone/ErrorDialogActivity;

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/android/phone/ErrorDialogActivity$5;->this$0:Lcom/android/phone/ErrorDialogActivity;

    invoke-static {v0}, Lcom/android/phone/ErrorDialogActivity;->-wrap1(Lcom/android/phone/ErrorDialogActivity;)V

    .line 100
    return-void
.end method
