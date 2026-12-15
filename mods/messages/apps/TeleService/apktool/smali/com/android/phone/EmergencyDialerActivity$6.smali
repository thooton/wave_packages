.class Lcom/android/phone/EmergencyDialerActivity$6;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyDialerActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$6;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    .line 705
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .prologue
    .line 708
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$6;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyDialerActivity;->-set0(Lcom/android/phone/EmergencyDialerActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 709
    return-void
.end method
