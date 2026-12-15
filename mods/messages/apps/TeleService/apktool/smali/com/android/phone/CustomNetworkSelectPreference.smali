.class public Lcom/android/phone/CustomNetworkSelectPreference;
.super Lcom/android/phone/NetworkSelectListPreference;
.source "CustomNetworkSelectPreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/CustomNetworkSelectPreference$1;,
        Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;
    }
.end annotation


# static fields
.field private static mRatMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

.field private mOperatorInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 48
    new-instance v0, Lcom/android/phone/CustomNetworkSelectPreference$1;

    invoke-direct {v0}, Lcom/android/phone/CustomNetworkSelectPreference$1;-><init>()V

    sput-object v0, Lcom/android/phone/CustomNetworkSelectPreference;->mRatMap:Ljava/util/HashMap;

    .line 37
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 74
    invoke-direct {p0, p1, p2}, Lcom/android/phone/NetworkSelectListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 75
    return-void
.end method

.method public static appendRATString([Ljava/lang/CharSequence;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/CharSequence;",
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v5, 0x1

    .line 145
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, p0

    if-ge v1, v0, :cond_1

    .line 146
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/OperatorInfo;

    invoke-virtual {v0}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 149
    if-eqz v0, :cond_2

    .line 150
    const-string/jumbo v3, "\\+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 151
    array-length v3, v0

    if-le v3, v5, :cond_2

    .line 152
    aget-object v0, v0, v5

    .line 155
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 156
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, p0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/android/phone/CustomNetworkSelectPreference;->mRatMap:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v1

    .line 145
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 159
    :cond_1
    return-void

    :cond_2
    move-object v0, v2

    goto :goto_1
.end method


# virtual methods
.method protected getStringId(I)I
    .locals 1

    .prologue
    .line 138
    const v0, 0x7f0b0364

    if-ne p1, v0, :cond_0

    .line 139
    const v0, 0x7f0b051d

    return v0

    .line 141
    :cond_0
    return p1
.end method

.method protected networksListLoaded(Ljava/util/List;I)V
    .locals 4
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
    const/4 v0, 0x0

    .line 163
    invoke-super {p0, p1, p2}, Lcom/android/phone/NetworkSelectListPreference;->networksListLoaded(Ljava/util/List;I)V

    .line 164
    const-string/jumbo v1, "CustomNetworkSelectPref"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "networksListLoaded: status: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iput-object p1, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mOperatorInfoList:Ljava/util/List;

    .line 166
    iget-object v1, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    if-eqz v1, :cond_1

    .line 167
    iget-object v1, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    if-nez p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {v1, v0}, Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;->onNetworkQueryDone(Z)V

    .line 169
    :cond_1
    return-void
.end method

.method protected onBindDialogView(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 128
    invoke-super {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->onBindDialogView(Landroid/view/View;)V

    .line 129
    iget-object v0, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mOperatorInfoList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 130
    const-string/jumbo v0, "CustomNetworkSelectPref"

    const-string/jumbo v1, "onBindDialogView operator info list is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :goto_0
    return-void

    .line 132
    :cond_0
    const-string/jumbo v0, "CustomNetworkSelectPref"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onBindDialogView operator infi list is not null: length : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mOperatorInfoList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .prologue
    .line 114
    invoke-super {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->onCancel(Landroid/content/DialogInterface;)V

    .line 115
    iget-object v0, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    invoke-interface {v0}, Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;->onManualNetworkSelectDialogCancelled()V

    .line 118
    :cond_0
    return-void
.end method

.method protected onDialogClosed(Z)V
    .locals 3

    .prologue
    .line 122
    invoke-super {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->onDialogClosed(Z)V

    .line 123
    const-string/jumbo v0, "CustomNetworkSelectPref"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "operator list dialog onDialogClosed: result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .prologue
    .line 97
    invoke-super {p0, p1, p2}, Lcom/android/phone/NetworkSelectListPreference;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z

    move-result v0

    .line 98
    iget-object v1, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    if-eqz v1, :cond_0

    .line 99
    iget-object v1, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    invoke-interface {v1}, Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;->setManualNetworkSelectionStarted()V

    .line 101
    :cond_0
    return v0
.end method

.method protected showDialog(Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 106
    invoke-super {p0, p1}, Lcom/android/phone/NetworkSelectListPreference;->showDialog(Landroid/os/Bundle;)V

    .line 107
    iget-object v0, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/android/phone/CustomNetworkSelectPreference;->mNetworkSelectorCallback:Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;

    invoke-interface {v0}, Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;->onManualNetworkSelectDialogShown()V

    .line 110
    :cond_0
    return-void
.end method
