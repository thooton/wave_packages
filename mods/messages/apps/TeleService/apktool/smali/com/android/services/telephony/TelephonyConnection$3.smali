.class Lcom/android/services/telephony/TelephonyConnection$3;
.super Lcom/android/internal/telephony/Connection$ListenerBase;
.source "TelephonyConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TelephonyConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/TelephonyConnection;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/TelephonyConnection;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    .line 518
    invoke-direct {p0}, Lcom/android/internal/telephony/Connection$ListenerBase;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onAudioQualityChanged(I)V
    .locals 3

    .prologue
    .line 565
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 566
    return-void
.end method

.method public onCallPullFailed(Lcom/android/internal/telephony/Connection;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 618
    if-nez p1, :cond_0

    .line 619
    return-void

    .line 622
    :cond_0
    const-string/jumbo v0, "onCallPullFailed - pull failed; swapping back to call: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 623
    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 622
    invoke-static {p0, v0, v1}, Lcom/android/services/telephony/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 627
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    const-string/jumbo v1, "android.telecom.event.CALL_PULL_FAILED"

    invoke-virtual {v0, v1, v3}, Lcom/android/services/telephony/TelephonyConnection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 631
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->setOriginalConnection(Lcom/android/internal/telephony/Connection;)V

    .line 634
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-wrap9(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 635
    return-void
.end method

.method public onConferenceMergedFailed()V
    .locals 1

    .prologue
    .line 594
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-wrap2(Lcom/android/services/telephony/TelephonyConnection;)V

    .line 595
    return-void
.end method

.method public onConferenceParticipantsChanged(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/telecom/ConferenceParticipant;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 575
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 576
    return-void
.end method

.method public onConnectionCapabilitiesChanged(I)V
    .locals 3

    .prologue
    .line 531
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xd

    .line 532
    const/4 v2, 0x0

    .line 531
    invoke-virtual {v0, v1, p1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 533
    return-void
.end method

.method public onConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 653
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/services/telephony/TelephonyConnection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 654
    return-void
.end method

.method public onExitedEcmMode()V
    .locals 1

    .prologue
    .line 608
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->handleExitedEcmMode()V

    .line 609
    return-void
.end method

.method public onExtrasChanged(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 599
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 600
    return-void
.end method

.method public onHandoverToWifiFailed()V
    .locals 3

    .prologue
    .line 642
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    const-string/jumbo v1, "android.telephony.event.EVENT_HANDOVER_TO_WIFI_FAILED"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/services/telephony/TelephonyConnection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 643
    return-void
.end method

.method public onMultipartyStateChanged(Z)V
    .locals 1

    .prologue
    .line 586
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->-wrap3(Lcom/android/services/telephony/TelephonyConnection;Z)V

    .line 587
    return-void
.end method

.method public onRttInitiated()V
    .locals 1

    .prologue
    .line 673
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 674
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->sendRttInitiationSuccess()V

    .line 675
    return-void
.end method

.method public onRttModifyRequestReceived()V
    .locals 1

    .prologue
    .line 658
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->sendRemoteRttRequest()V

    .line 659
    return-void
.end method

.method public onRttModifyResponseReceived(I)V
    .locals 1

    .prologue
    .line 663
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 664
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 665
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->sendRttInitiationSuccess()V

    .line 669
    :goto_0
    return-void

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->sendRttInitiationFailure(I)V

    goto :goto_0
.end method

.method public onRttTerminated()V
    .locals 1

    .prologue
    .line 679
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->updateConnectionProperties()V

    .line 680
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0}, Lcom/android/services/telephony/TelephonyConnection;->sendRttSessionRemotelyTerminated()V

    .line 681
    return-void
.end method

.method public onVideoProviderChanged(Landroid/telecom/Connection$VideoProvider;)V
    .locals 2

    .prologue
    .line 543
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 544
    return-void
.end method

.method public onVideoStateChanged(I)V
    .locals 3

    .prologue
    .line 521
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-static {v0}, Lcom/android/services/telephony/TelephonyConnection;->-get2(Lcom/android/services/telephony/TelephonyConnection;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 522
    return-void
.end method

.method public onWifiChanged(Z)V
    .locals 1

    .prologue
    .line 554
    iget-object v0, p0, Lcom/android/services/telephony/TelephonyConnection$3;->this$0:Lcom/android/services/telephony/TelephonyConnection;

    invoke-virtual {v0, p1}, Lcom/android/services/telephony/TelephonyConnection;->setWifi(Z)V

    .line 555
    return-void
.end method
