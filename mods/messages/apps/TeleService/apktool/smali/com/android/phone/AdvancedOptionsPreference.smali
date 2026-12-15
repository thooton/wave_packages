.class public Lcom/android/phone/AdvancedOptionsPreference;
.super Landroid/preference/Preference;
.source "AdvancedOptionsPreference.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    return-void
.end method


# virtual methods
.method protected onBindView(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 35
    invoke-super {p0, p1}, Landroid/preference/Preference;->onBindView(Landroid/view/View;)V

    .line 37
    const v0, 0x7f020071

    invoke-virtual {p0, v0}, Lcom/android/phone/AdvancedOptionsPreference;->setIcon(I)V

    .line 38
    const v0, 0x7f0b0395

    invoke-virtual {p0, v0}, Lcom/android/phone/AdvancedOptionsPreference;->setTitle(I)V

    .line 39
    const v0, 0x1020010

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 40
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 41
    return-void
.end method
