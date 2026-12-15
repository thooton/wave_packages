.class Lcom/android/phone/EmergencyDialerActivity$7;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyDialerActivity;->showRttCallSelectionDialog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$isListItem:Z


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyDialerActivity;ZLandroid/app/Dialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$7;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iput-boolean p2, p0, Lcom/android/phone/EmergencyDialerActivity$7;->val$isListItem:Z

    iput-object p3, p0, Lcom/android/phone/EmergencyDialerActivity$7;->val$dialog:Landroid/app/Dialog;

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v2, -0x1

    .line 728
    if-nez p3, :cond_0

    .line 735
    :goto_0
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$7;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iget-boolean v2, p0, Lcom/android/phone/EmergencyDialerActivity$7;->val$isListItem:Z

    invoke-static {v1, v0, v2}, Lcom/android/phone/EmergencyDialerActivity;->-wrap0(Lcom/android/phone/EmergencyDialerActivity;IZ)V

    .line 736
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$7;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 737
    return-void

    .line 730
    :cond_0
    if-ne p3, v1, :cond_1

    move v0, v1

    .line 731
    goto :goto_0

    .line 732
    :cond_1
    const/4 v0, 0x2

    if-ne p3, v0, :cond_2

    move v0, v2

    .line 733
    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_0
.end method
