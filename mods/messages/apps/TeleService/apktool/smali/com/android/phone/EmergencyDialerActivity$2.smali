.class Lcom/android/phone/EmergencyDialerActivity$2;
.super Landroid/os/Handler;
.source "EmergencyDialerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EmergencyDialerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyDialerActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$2;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    .line 334
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .prologue
    .line 337
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$2;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity;->mDigits:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 338
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$2;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v1}, Lcom/android/phone/EmergencyDialerActivity;->-get0(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 337
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    .line 339
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$2;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v0}, Lcom/android/phone/EmergencyDialerActivity;->-get0(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 340
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$2;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v1}, Lcom/android/phone/EmergencyDialerActivity;->-get0(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 339
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    .line 341
    return-void
.end method
