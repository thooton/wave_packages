.class public Lcom/android/phone/settings/fdn/GetPin2Screen;
.super Landroid/app/Activity;
.source "GetPin2Screen.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/GetPin2Screen$1;
    }
.end annotation


# instance fields
.field private final mClicked:Landroid/view/View$OnClickListener;

.field private mOkButton:Landroid/widget/Button;

.field private mPin2Field:Landroid/widget/EditText;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/fdn/GetPin2Screen;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/fdn/GetPin2Screen;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->returnResult()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 99
    new-instance v0, Lcom/android/phone/settings/fdn/GetPin2Screen$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/GetPin2Screen$1;-><init>(Lcom/android/phone/settings/fdn/GetPin2Screen;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mClicked:Landroid/view/View$OnClickListener;

    .line 41
    return-void
.end method

.method private getPin2()Ljava/lang/String;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private returnResult()V
    .locals 3

    .prologue
    .line 78
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 79
    const-string/jumbo v1, "pin2"

    invoke-direct {p0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->getPin2()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 82
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 84
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 85
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    :cond_0
    invoke-virtual {v2, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->setResult(ILandroid/content/Intent;)V

    .line 87
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->finish()V

    .line 88
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    const v0, 0x7f040032

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->setContentView(I)V

    .line 53
    const v0, 0x7f0d00a3

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    .line 54
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/DigitsKeyListener;->getInstance()Landroid/text/method/DigitsKeyListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 56
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 57
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mPin2Field:Landroid/widget/EditText;

    .line 58
    const/16 v1, 0x12

    .line 57
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 60
    const v0, 0x7f0d00a8

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mOkButton:Landroid/widget/Button;

    .line 61
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mOkButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mClicked:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 92
    const/4 v0, 0x6

    if-ne p2, v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/android/phone/settings/fdn/GetPin2Screen;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 94
    const/4 v0, 0x1

    return v0

    .line 96
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 66
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/GetPin2Screen;->onBackPressed()V

    .line 68
    const/4 v0, 0x1

    return v0

    .line 70
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method
