.class public Lcom/android/phone/settings/RttSettingsActivity;
.super Landroid/app/Activity;
.source "RttSettingsActivity.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRttOff:Landroid/widget/RadioButton;

.field private mRttOn:Landroid/widget/RadioButton;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/RttSettingsActivity;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 44
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    invoke-virtual {p0}, Lcom/android/phone/settings/RttSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mContext:Landroid/content/Context;

    .line 48
    const v0, 0x7f06000f

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/RttSettingsActivity;->setContentView(I)V

    .line 50
    const v0, 0x7f0d00ec

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/RttSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    .line 51
    new-instance v1, Lcom/android/phone/settings/RttSettingsActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/android/phone/settings/RttSettingsActivity$1;-><init>(Lcom/android/phone/settings/RttSettingsActivity;Landroid/widget/RadioGroup;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 60
    return-void
.end method

.method protected onResume()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 64
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 65
    const v0, 0x7f0d00ed

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/RttSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mRttOff:Landroid/widget/RadioButton;

    .line 66
    const v0, 0x7f0d00ee

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/RttSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mRttOn:Landroid/widget/RadioButton;

    .line 69
    iget-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v3, "rtt_calling_mode"

    .line 68
    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    .line 70
    :goto_0
    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mRttOn:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 75
    :goto_1
    return-void

    :cond_0
    move v0, v2

    .line 68
    goto :goto_0

    .line 73
    :cond_1
    iget-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity;->mRttOff:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_1
.end method
