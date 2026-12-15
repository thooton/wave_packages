.class public Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;
.super Landroid/app/Activity;
.source "DeleteFdnContactScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;
    }
.end annotation


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mName:Ljava/lang/String;

.field private mNumber:Ljava/lang/String;

.field private mPin2:Ljava/lang/String;

.field protected mQueryHandler:Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;


# direct methods
.method static synthetic -wrap0(Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->displayProgress(Z)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->handleResult(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mHandler:Landroid/os/Handler;

    .line 42
    return-void
.end method

.method private authenticatePin2()V
    .locals 2

    .prologue
    .line 130
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 131
    const-class v1, Lcom/android/phone/settings/fdn/GetPin2Screen;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 132
    iget-object v1, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 133
    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->startActivityForResult(Landroid/content/Intent;I)V

    .line 134
    return-void
.end method

.method private deleteContact()V
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 110
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    const-string/jumbo v0, "number=\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :goto_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string/jumbo v0, "\' AND pin2=\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mPin2:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    const-string/jumbo v0, "\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v3

    .line 124
    new-instance v0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-direct {v0, p0, v4}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;-><init>(Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;

    .line 125
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mQueryHandler:Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v1, 0x0

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$QueryHandler;->startDelete(ILjava/lang/Object;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 126
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->displayProgress(Z)V

    .line 127
    return-void

    .line 113
    :cond_0
    const-string/jumbo v0, "tag=\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string/jumbo v0, "\' AND number=\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method private displayProgress(Z)V
    .locals 3

    .prologue
    .line 137
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 139
    if-eqz p1, :cond_0

    const/4 v0, -0x1

    .line 138
    :goto_0
    const/4 v2, 0x5

    .line 137
    invoke-virtual {v1, v2, v0}, Landroid/view/Window;->setFeatureInt(II)V

    .line 140
    return-void

    .line 139
    :cond_0
    const/4 v0, -0x2

    goto :goto_0
.end method

.method private handleResult(Z)V
    .locals 4

    .prologue
    .line 152
    if-eqz p1, :cond_0

    .line 154
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b042b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    .line 160
    :goto_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$1;

    invoke-direct {v1, p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen$1;-><init>(Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;)V

    .line 165
    const-wide/16 v2, 0x7d0

    .line 160
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 167
    return-void

    .line 157
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b042c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private resolveIntent()V
    .locals 2

    .prologue
    .line 96
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 98
    new-instance v1, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-direct {v1, p0, v0}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v1, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 100
    const-string/jumbo v1, "name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mName:Ljava/lang/String;

    .line 101
    const-string/jumbo v1, "number"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mNumber:Ljava/lang/String;

    .line 103
    iget-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mNumber:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->finish()V

    .line 106
    :cond_0
    return-void
.end method

.method private showStatus(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 145
    if-eqz p1, :cond_0

    .line 146
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 149
    :cond_0
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 77
    packed-switch p1, :pswitch_data_0

    .line 93
    :goto_0
    return-void

    .line 79
    :pswitch_0
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 80
    :cond_0
    if-eqz v0, :cond_1

    .line 81
    const-string/jumbo v1, "pin2"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->mPin2:Ljava/lang/String;

    .line 82
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 83
    const v1, 0x7f0b042a

    .line 82
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->showStatus(Ljava/lang/CharSequence;)V

    .line 84
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->deleteContact()V

    goto :goto_0

    .line 88
    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->displayProgress(Z)V

    .line 89
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->finish()V

    goto :goto_0

    .line 77
    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->resolveIntent()V

    .line 67
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->authenticatePin2()V

    .line 69
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 70
    const v0, 0x7f04001f

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;->setContentView(I)V

    .line 71
    return-void
.end method
