.class Lcom/android/phone/PhoneInterfaceManager$1;
.super Ljava/lang/Object;
.source "PhoneInterfaceManager.java"

# interfaces
.implements Lcom/qualcomm/qcrilhook/QcRilHookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/PhoneInterfaceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/PhoneInterfaceManager;


# direct methods
.method constructor <init>(Lcom/android/phone/PhoneInterfaceManager;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/PhoneInterfaceManager$1;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onQcRilHookDisconnected()V
    .locals 1

    .prologue
    .line 252
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-set1(Z)Z

    .line 253
    return-void
.end method

.method public onQcRilHookReady()V
    .locals 1

    .prologue
    .line 249
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-set1(Z)Z

    .line 250
    return-void
.end method
