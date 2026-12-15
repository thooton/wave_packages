.class Lcom/android/phone/MMIDialogActivity$2;
.super Ljava/lang/Object;
.source "MMIDialogActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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
    iput-object p1, p0, Lcom/android/phone/MMIDialogActivity$2;->this$0:Lcom/android/phone/MMIDialogActivity;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/android/phone/MMIDialogActivity$2;->this$0:Lcom/android/phone/MMIDialogActivity;

    invoke-static {v0}, Lcom/android/phone/MMIDialogActivity;->-wrap0(Lcom/android/phone/MMIDialogActivity;)V

    .line 74
    invoke-static {}, Lcom/android/phone/PhoneUtils;->resetUSSDErrorBuffer()V

    .line 75
    return-void
.end method
