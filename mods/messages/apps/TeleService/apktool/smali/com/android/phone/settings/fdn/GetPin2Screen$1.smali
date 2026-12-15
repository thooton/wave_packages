.class Lcom/android/phone/settings/fdn/GetPin2Screen$1;
.super Ljava/lang/Object;
.source "GetPin2Screen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/GetPin2Screen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/fdn/GetPin2Screen;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/GetPin2Screen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/GetPin2Screen$1;->this$0:Lcom/android/phone/settings/fdn/GetPin2Screen;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen$1;->this$0:Lcom/android/phone/settings/fdn/GetPin2Screen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->-get0(Lcom/android/phone/settings/fdn/GetPin2Screen;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen$1;->this$0:Lcom/android/phone/settings/fdn/GetPin2Screen;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->-wrap0(Lcom/android/phone/settings/fdn/GetPin2Screen;)V

    .line 107
    return-void
.end method
