.class Lcom/android/phone/EmergencyActionGroup$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "EmergencyActionGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/EmergencyActionGroup;->hideTheButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyActionGroup;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyActionGroup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyActionGroup$3;->this$0:Lcom/android/phone/EmergencyActionGroup;

    .line 300
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .prologue
    .line 303
    iget-object v0, p0, Lcom/android/phone/EmergencyActionGroup$3;->this$0:Lcom/android/phone/EmergencyActionGroup;

    invoke-static {v0}, Lcom/android/phone/EmergencyActionGroup;->-get1(Lcom/android/phone/EmergencyActionGroup;)Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 304
    iget-object v0, p0, Lcom/android/phone/EmergencyActionGroup$3;->this$0:Lcom/android/phone/EmergencyActionGroup;

    iget-object v1, p0, Lcom/android/phone/EmergencyActionGroup$3;->this$0:Lcom/android/phone/EmergencyActionGroup;

    invoke-static {v1}, Lcom/android/phone/EmergencyActionGroup;->-get0(Lcom/android/phone/EmergencyActionGroup;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/EmergencyActionGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 305
    iget-object v0, p0, Lcom/android/phone/EmergencyActionGroup$3;->this$0:Lcom/android/phone/EmergencyActionGroup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyActionGroup;->-set0(Lcom/android/phone/EmergencyActionGroup;Z)Z

    .line 306
    return-void
.end method
