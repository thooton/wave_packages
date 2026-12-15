.class Lcom/android/phone/NetworkSelectListPreference$2;
.super Lcom/android/phone/INetworkQueryServiceCallback$Stub;
.source "NetworkSelectListPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/NetworkSelectListPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/NetworkSelectListPreference;


# direct methods
.method constructor <init>(Lcom/android/phone/NetworkSelectListPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/NetworkSelectListPreference$2;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    .line 129
    invoke-direct {p0}, Lcom/android/phone/INetworkQueryServiceCallback$Stub;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onQueryComplete(Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 133
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$2;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    const-string/jumbo v1, "notifying message loop of query completion."

    invoke-static {v0, v1}, Lcom/android/phone/NetworkSelectListPreference;->-wrap2(Lcom/android/phone/NetworkSelectListPreference;Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$2;->this$0:Lcom/android/phone/NetworkSelectListPreference;

    invoke-static {v0}, Lcom/android/phone/NetworkSelectListPreference;->-get0(Lcom/android/phone/NetworkSelectListPreference;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x64

    .line 135
    const/4 v2, 0x0

    .line 134
    invoke-virtual {v0, v1, p2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 137
    return-void
.end method
