.class Lcom/android/phone/PhoneInterfaceManager$2;
.super Ljava/lang/Object;
.source "PhoneInterfaceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/PhoneInterfaceManager;->changeDRX(II)Z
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
    iput-object p1, p0, Lcom/android/phone/PhoneInterfaceManager$2;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    .line 4314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 4317
    const-string/jumbo v0, "DRX"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resetting to defualt/previous Drx: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/android/phone/PhoneInterfaceManager;->-get0()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4318
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$2;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    invoke-static {v0}, Lcom/android/phone/PhoneInterfaceManager;->-get3(Lcom/android/phone/PhoneInterfaceManager;)Lcom/qualcomm/qcrilhook/QcRilHook;

    move-result-object v0

    invoke-static {}, Lcom/android/phone/PhoneInterfaceManager;->-get0()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qualcomm/qcrilhook/QcRilHook;->qcRilSetDrx(I)Z

    move-result v0

    .line 4322
    iget-object v0, p0, Lcom/android/phone/PhoneInterfaceManager$2;->this$0:Lcom/android/phone/PhoneInterfaceManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/phone/PhoneInterfaceManager;->-set0(Lcom/android/phone/PhoneInterfaceManager;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 4323
    return-void
.end method
