.class Lcom/android/phone/IccNetworkDepersonalizationPanel$5;
.super Ljava/lang/Object;
.source "IccNetworkDepersonalizationPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/IccNetworkDepersonalizationPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;


# direct methods
.method constructor <init>(Lcom/android/phone/IccNetworkDepersonalizationPanel;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 260
    iget-object v0, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v0}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get7(Lcom/android/phone/IccNetworkDepersonalizationPanel;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 262
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 263
    return-void

    .line 266
    :cond_0
    iget-object v1, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v1}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get4(Lcom/android/phone/IccNetworkDepersonalizationPanel;)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;->getState()I

    move-result v1

    .line 267
    iget-object v2, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Requesting De-Personalization for subtype "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v4}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get5(Lcom/android/phone/IccNetworkDepersonalizationPanel;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 268
    const-string/jumbo v4, " subtype val "

    .line 267
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-wrap2(Lcom/android/phone/IccNetworkDepersonalizationPanel;Ljava/lang/String;)V

    .line 271
    :try_start_0
    iget-object v2, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v2}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get2(Lcom/android/phone/IccNetworkDepersonalizationPanel;)Lorg/codeaurora/internal/IExtTelephony;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 272
    iget-object v3, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v3}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get1(Lcom/android/phone/IccNetworkDepersonalizationPanel;)Lorg/codeaurora/internal/IDepersoResCallback;

    move-result-object v3

    iget-object v4, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    invoke-static {v4}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-get6(Lcom/android/phone/IccNetworkDepersonalizationPanel;)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    .line 271
    invoke-interface {v2, v0, v1, v3, v4}, Lorg/codeaurora/internal/IExtTelephony;->supplyIccDepersonalization(Ljava/lang/String;Ljava/lang/String;Lorg/codeaurora/internal/IDepersoResCallback;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    :goto_0
    iget-object v0, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    sget-object v1, Lcom/android/phone/IccNetworkDepersonalizationPanel$statusType;->IN_PROGRESS:Lcom/android/phone/IccNetworkDepersonalizationPanel$statusType;

    invoke-virtual {v1}, Lcom/android/phone/IccNetworkDepersonalizationPanel$statusType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-wrap0(Lcom/android/phone/IccNetworkDepersonalizationPanel;Ljava/lang/String;)V

    .line 279
    return-void

    .line 275
    :catch_0
    move-exception v0

    .line 276
    iget-object v1, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "NullPointerException @supplyIccDepersonalization"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-wrap2(Lcom/android/phone/IccNetworkDepersonalizationPanel;Ljava/lang/String;)V

    goto :goto_0

    .line 273
    :catch_1
    move-exception v0

    .line 274
    iget-object v1, p0, Lcom/android/phone/IccNetworkDepersonalizationPanel$5;->this$0:Lcom/android/phone/IccNetworkDepersonalizationPanel;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "RemoteException @supplyIccDepersonalization"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/phone/IccNetworkDepersonalizationPanel;->-wrap2(Lcom/android/phone/IccNetworkDepersonalizationPanel;Ljava/lang/String;)V

    goto :goto_0
.end method
