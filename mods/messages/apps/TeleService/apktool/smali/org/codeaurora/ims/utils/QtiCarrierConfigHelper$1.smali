.class Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;
.super Landroid/content/BroadcastReceiver;
.source "QtiCarrierConfigHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;


# direct methods
.method constructor <init>(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    .line 62
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v2, -0x1

    .line 65
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 66
    const-string/jumbo v1, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    const-string/jumbo v0, "subscription"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 69
    iget-object v1, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v1}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get3(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 70
    iget-object v1, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v1}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get3(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_1

    .line 73
    invoke-static {}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Reload carrier configs on sub Id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object v0, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v0, v1}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-wrap0(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;Landroid/telephony/SubscriptionInfo;)V

    .line 86
    :cond_0
    :goto_0
    return-void

    .line 76
    :cond_1
    const-string/jumbo v1, "phone"

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 78
    iget-object v2, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v2}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get1(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/CarrierConfigManager;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 79
    iget-object v2, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v2}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get1(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/CarrierConfigManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 80
    iget-object v0, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$1;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v0}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get2(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    invoke-static {}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Clear carrier configs on phone Id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
