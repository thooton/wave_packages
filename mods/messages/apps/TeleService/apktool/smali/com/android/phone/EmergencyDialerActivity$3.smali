.class Lcom/android/phone/EmergencyDialerActivity$3;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyDialerActivity;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$3;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 238
    const/4 v1, 0x5

    if-ne p2, v1, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_2

    .line 239
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_1

    .line 240
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$3;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iget-object v2, p0, Lcom/android/phone/EmergencyDialerActivity$3;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v2}, Lcom/android/phone/EmergencyDialerActivity;->-get1(Lcom/android/phone/EmergencyDialerActivity;)Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 241
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$3;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v0}, Lcom/android/phone/EmergencyDialerActivity;->-get1(Lcom/android/phone/EmergencyDialerActivity;)Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSelectedNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 240
    :cond_0
    invoke-static {v1, v0}, Lcom/android/phone/EmergencyDialerActivity;->-wrap1(Lcom/android/phone/EmergencyDialerActivity;Z)V

    .line 243
    :cond_1
    const/4 v0, 0x1

    return v0

    .line 245
    :cond_2
    return v0
.end method
