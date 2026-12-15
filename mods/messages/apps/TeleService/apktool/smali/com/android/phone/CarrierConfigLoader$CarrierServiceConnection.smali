.class Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;
.super Ljava/lang/Object;
.source "CarrierConfigLoader.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CarrierConfigLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarrierServiceConnection"
.end annotation


# instance fields
.field eventId:I

.field operatorNumeric:Ljava/lang/String;

.field phoneId:I

.field service:Landroid/os/IBinder;

.field final synthetic this$0:Lcom/android/phone/CarrierConfigLoader;


# direct methods
.method public constructor <init>(Lcom/android/phone/CarrierConfigLoader;IILjava/lang/String;)V
    .locals 0

    .prologue
    .line 822
    iput-object p1, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 823
    iput p2, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->phoneId:I

    .line 824
    iput p3, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->eventId:I

    .line 825
    iput-object p4, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->operatorNumeric:Ljava/lang/String;

    .line 826
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4

    .prologue
    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Connected to config app: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-wrap7(Ljava/lang/String;)V

    .line 831
    iput-object p2, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    .line 832
    iget-object v0, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v0}, Lcom/android/phone/CarrierConfigLoader;->-get3(Lcom/android/phone/CarrierConfigLoader;)Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->eventId:I

    iget v2, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->phoneId:I

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 833
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string/jumbo v2, "operator_number"

    iget-object v3, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 834
    iget-object v1, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->this$0:Lcom/android/phone/CarrierConfigLoader;

    invoke-static {v1}, Lcom/android/phone/CarrierConfigLoader;->-get3(Lcom/android/phone/CarrierConfigLoader;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 835
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .prologue
    .line 839
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/phone/CarrierConfigLoader$CarrierServiceConnection;->service:Landroid/os/IBinder;

    .line 840
    return-void
.end method
