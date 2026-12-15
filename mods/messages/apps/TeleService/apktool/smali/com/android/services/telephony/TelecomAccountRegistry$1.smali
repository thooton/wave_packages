.class Lcom/android/services/telephony/TelecomAccountRegistry$1;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "TelecomAccountRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TelecomAccountRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TelecomAccountRegistry;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/TelecomAccountRegistry;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$1;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    .line 528
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .locals 1

    .prologue
    .line 532
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$1;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap1(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 533
    iget-object v0, p0, Lcom/android/services/telephony/TelecomAccountRegistry$1;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap0(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 534
    return-void
.end method
