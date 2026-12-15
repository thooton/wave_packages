.class Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;
.super Ljava/lang/Object;
.source "MobileNetworkSettings.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;


# direct methods
.method constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    .line 549
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onTabChanged(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 552
    const-string/jumbo v0, "onTabChanged:"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap3(Ljava/lang/String;)V

    .line 554
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap6(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;I)V

    .line 555
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$4;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap5(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    .line 556
    return-void
.end method
