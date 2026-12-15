.class Lcom/android/phone/EnableIccPinScreen$2;
.super Ljava/lang/Object;
.source "EnableIccPinScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EnableIccPinScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EnableIccPinScreen;


# direct methods
.method constructor <init>(Lcom/android/phone/EnableIccPinScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EnableIccPinScreen$2;->this$0:Lcom/android/phone/EnableIccPinScreen;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 131
    iget-object v0, p0, Lcom/android/phone/EnableIccPinScreen$2;->this$0:Lcom/android/phone/EnableIccPinScreen;

    invoke-static {v0}, Lcom/android/phone/EnableIccPinScreen;->-get0(Lcom/android/phone/EnableIccPinScreen;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/android/phone/EnableIccPinScreen$2;->this$0:Lcom/android/phone/EnableIccPinScreen;

    iget-object v1, p0, Lcom/android/phone/EnableIccPinScreen$2;->this$0:Lcom/android/phone/EnableIccPinScreen;

    invoke-virtual {v1}, Lcom/android/phone/EnableIccPinScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 136
    const v2, 0x7f0b043f

    .line 135
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/phone/EnableIccPinScreen;->-wrap2(Lcom/android/phone/EnableIccPinScreen;Ljava/lang/CharSequence;)V

    .line 138
    iget-object v0, p0, Lcom/android/phone/EnableIccPinScreen$2;->this$0:Lcom/android/phone/EnableIccPinScreen;

    invoke-static {v0}, Lcom/android/phone/EnableIccPinScreen;->-wrap0(Lcom/android/phone/EnableIccPinScreen;)V

    .line 139
    return-void
.end method
