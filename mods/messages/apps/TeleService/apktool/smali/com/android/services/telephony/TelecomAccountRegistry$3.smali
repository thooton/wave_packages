.class Lcom/android/services/telephony/TelecomAccountRegistry$3;
.super Landroid/telephony/PhoneStateListener;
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
    iput-object p1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$3;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    .line 553
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 2

    .prologue
    .line 556
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    .line 557
    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$3;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-get4(Lcom/android/services/telephony/TelecomAccountRegistry;)I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 558
    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$3;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap1(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 559
    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$3;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1}, Lcom/android/services/telephony/TelecomAccountRegistry;->-wrap0(Lcom/android/services/telephony/TelecomAccountRegistry;)V

    .line 561
    :cond_0
    iget-object v1, p0, Lcom/android/services/telephony/TelecomAccountRegistry$3;->this$0:Lcom/android/services/telephony/TelecomAccountRegistry;

    invoke-static {v1, v0}, Lcom/android/services/telephony/TelecomAccountRegistry;->-set1(Lcom/android/services/telephony/TelecomAccountRegistry;I)I

    .line 562
    return-void
.end method
