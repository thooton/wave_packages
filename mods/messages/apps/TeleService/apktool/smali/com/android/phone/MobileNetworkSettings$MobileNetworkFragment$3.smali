.class Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "MobileNetworkSettings.java"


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
    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    .line 426
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .locals 1

    .prologue
    .line 429
    const-string/jumbo v0, "onSubscriptionsChanged:"

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap3(Ljava/lang/String;)V

    .line 430
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$3;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap2(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    .line 431
    return-void
.end method
