.class Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MobileNetworkSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhoneChangeReceiver"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;


# direct methods
.method private constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V
    .locals 0

    .prologue
    .line 686
    iput-object p1, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;-><init>(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 689
    const-string/jumbo v0, "NetworkSettings"

    const-string/jumbo v1, "onReceive:"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    iget-object v0, p0, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment$PhoneChangeReceiver;->this$1:Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;

    invoke-static {v0}, Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;->-wrap5(Lcom/android/phone/MobileNetworkSettings$MobileNetworkFragment;)V

    .line 692
    return-void
.end method
