.class Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$2;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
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
    iput-object p1, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$2;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    .line 90
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .locals 5

    .prologue
    .line 93
    iget-object v0, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$2;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v0}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get3(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$2;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v0}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get3(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 96
    if-eqz v0, :cond_0

    .line 97
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 98
    invoke-static {}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-get0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Reload carrier configs on sub Id due sub changed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 99
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    .line 98
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v2, p0, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper$2;->this$0:Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;

    invoke-static {v2, v0}, Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;->-wrap0(Lorg/codeaurora/ims/utils/QtiCarrierConfigHelper;Landroid/telephony/SubscriptionInfo;)V

    goto :goto_0

    .line 104
    :cond_0
    return-void
.end method
