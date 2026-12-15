.class Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;
.super Ljava/lang/Object;
.source "EditFdnContactScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/EditFdnContactScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    .line 419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 422
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 423
    return-void

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get2(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/EditText;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 427
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 443
    :cond_1
    :goto_0
    return-void

    .line 428
    :cond_2
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/EditText;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 429
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get0(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    goto :goto_0

    .line 430
    :cond_3
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get0(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 431
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap1(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->convertAndStrip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 433
    iget-object v1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v1, v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap0(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 434
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    const/4 v1, 0x1

    invoke-static {v0, v2, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;ZZ)V

    .line 435
    return-void

    .line 439
    :cond_4
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-get1(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 440
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$1;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap2(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V

    goto :goto_0
.end method
