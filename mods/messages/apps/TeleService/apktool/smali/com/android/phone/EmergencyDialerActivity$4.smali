.class Lcom/android/phone/EmergencyDialerActivity$4;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyDialerActivity;->showPlaceCallDialog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;

.field final synthetic val$isListItem:Z


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyDialerActivity;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$4;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iput-boolean p2, p0, Lcom/android/phone/EmergencyDialerActivity$4;->val$isListItem:Z

    .line 692
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 695
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$4;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iget-boolean v1, p0, Lcom/android/phone/EmergencyDialerActivity$4;->val$isListItem:Z

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/android/phone/EmergencyDialerActivity;->-wrap0(Lcom/android/phone/EmergencyDialerActivity;IZ)V

    .line 696
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$4;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyDialerActivity;->-set0(Lcom/android/phone/EmergencyDialerActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 697
    return-void
.end method
