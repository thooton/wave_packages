.class Lcom/android/phone/EmergencyActionGroup$4$1;
.super Ljava/lang/Object;
.source "EmergencyActionGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyActionGroup$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/EmergencyActionGroup$4;

.field final synthetic val$ripple:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyActionGroup$4;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyActionGroup$4$1;->this$1:Lcom/android/phone/EmergencyActionGroup$4;

    iput-object p2, p0, Lcom/android/phone/EmergencyActionGroup$4$1;->val$ripple:Landroid/view/View;

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 338
    iget-object v0, p0, Lcom/android/phone/EmergencyActionGroup$4$1;->val$ripple:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 339
    iget-object v0, p0, Lcom/android/phone/EmergencyActionGroup$4$1;->this$1:Lcom/android/phone/EmergencyActionGroup$4;

    iget-object v0, v0, Lcom/android/phone/EmergencyActionGroup$4;->this$0:Lcom/android/phone/EmergencyActionGroup;

    iget-object v1, p0, Lcom/android/phone/EmergencyActionGroup$4$1;->this$1:Lcom/android/phone/EmergencyActionGroup$4;

    iget-object v1, v1, Lcom/android/phone/EmergencyActionGroup$4;->this$0:Lcom/android/phone/EmergencyActionGroup;

    invoke-static {v1}, Lcom/android/phone/EmergencyActionGroup;->-get0(Lcom/android/phone/EmergencyActionGroup;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/phone/EmergencyActionGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 340
    return-void
.end method
