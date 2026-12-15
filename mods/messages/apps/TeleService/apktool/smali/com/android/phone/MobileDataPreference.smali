.class public Lcom/android/phone/MobileDataPreference;
.super Landroid/preference/DialogPreference;
.source "MobileDataPreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/MobileDataPreference$1;,
        Lcom/android/phone/MobileDataPreference$CellDataState;,
        Lcom/android/phone/MobileDataPreference$DataStateListener;
    }
.end annotation


# instance fields
.field public mChecked:Z

.field private final mListener:Lcom/android/phone/MobileDataPreference$DataStateListener;

.field public mMultiSimDialog:Z

.field public mSubId:I

.field private mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static synthetic -wrap0(Lcom/android/phone/MobileDataPreference;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/MobileDataPreference;->updateChecked()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 58
    const v0, 0x101036d

    invoke-direct {p0, p1, p2, v0}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 51
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    .line 240
    new-instance v0, Lcom/android/phone/MobileDataPreference$1;

    invoke-direct {v0, p0}, Lcom/android/phone/MobileDataPreference$1;-><init>(Lcom/android/phone/MobileDataPreference;)V

    iput-object v0, p0, Lcom/android/phone/MobileDataPreference;->mListener:Lcom/android/phone/MobileDataPreference$DataStateListener;

    .line 59
    return-void
.end method

.method private disableDataForOtherSubscriptions(I)V
    .locals 4

    .prologue
    .line 215
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 216
    if-eqz v0, :cond_1

    .line 217
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 218
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 219
    iget-object v2, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/telephony/TelephonyManager;->setDataEnabled(IZ)V

    goto :goto_0

    .line 223
    :cond_1
    return-void
.end method

.method private setChecked(Z)V
    .locals 1

    .prologue
    .line 168
    iget-boolean v0, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 169
    :cond_0
    iput-boolean p1, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    .line 170
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->notifyChanged()V

    .line 171
    return-void
.end method

.method private setMobileDataEnabled(Z)V
    .locals 2

    .prologue
    .line 163
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {v0, v1, p1}, Landroid/telephony/TelephonyManager;->setDataEnabled(IZ)V

    .line 164
    invoke-direct {p0, p1}, Lcom/android/phone/MobileDataPreference;->setChecked(Z)V

    .line 165
    return-void
.end method

.method private showDisableDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 191
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 192
    const v1, 0x7f0b039b

    .line 191
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 193
    const v1, 0x104000a

    .line 191
    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 194
    const/high16 v1, 0x1040000

    .line 191
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 195
    return-void
.end method

.method private showMultiSimDialog(Landroid/app/AlertDialog$Builder;)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 198
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v1

    .line 199
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    .line 201
    if-nez v0, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0b039c

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 205
    :goto_0
    const v3, 0x7f0b039d

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 206
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 207
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v1

    :goto_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v4, v5

    .line 208
    const/4 v1, 0x1

    aput-object v0, v4, v1

    .line 206
    const v0, 0x7f0b039e

    invoke-virtual {v3, v0, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 210
    const v0, 0x7f0b02da

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 211
    const v0, 0x7f0b02d7

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 212
    return-void

    .line 203
    :cond_0
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 207
    goto :goto_1
.end method

.method private updateChecked()V
    .locals 2

    .prologue
    .line 113
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getDataEnabled(I)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->setChecked(Z)V

    .line 114
    return-void
.end method


# virtual methods
.method public initialize(I)V
    .locals 2

    .prologue
    .line 100
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 101
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "MobileDataPreference needs a SubscriptionInfo"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 104
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 105
    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    if-eq v0, p1, :cond_1

    .line 106
    iput p1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileDataPreference;->setKey(Ljava/lang/String;)V

    .line 109
    :cond_1
    invoke-direct {p0}, Lcom/android/phone/MobileDataPreference;->updateChecked()V

    .line 110
    return-void
.end method

.method protected onAttachedToActivity()V
    .locals 4

    .prologue
    .line 86
    invoke-super {p0}, Landroid/preference/DialogPreference;->onAttachedToActivity()V

    .line 87
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mListener:Lcom/android/phone/MobileDataPreference$DataStateListener;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/phone/MobileDataPreference$DataStateListener;->setListener(ZILandroid/content/Context;)V

    .line 88
    return-void
.end method

.method protected onBindView(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 175
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onBindView(Landroid/view/View;)V

    .line 176
    const v0, 0x1020040

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 177
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 178
    check-cast v0, Landroid/widget/Checkable;

    iget-boolean v1, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    invoke-interface {v0, v1}, Landroid/widget/Checkable;->setChecked(Z)V

    .line 179
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 227
    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 228
    return-void

    .line 230
    :cond_0
    iget-boolean v0, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    if-eqz v0, :cond_1

    .line 231
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->setDefaultDataSubId(I)V

    .line 232
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->setMobileDataEnabled(Z)V

    .line 233
    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->disableDataForOtherSubscriptions(I)V

    .line 238
    :goto_0
    return-void

    .line 236
    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->setMobileDataEnabled(Z)V

    goto :goto_0
.end method

.method protected onPrepareDialogBuilder(Landroid/app/AlertDialog$Builder;)V
    .locals 1

    .prologue
    .line 183
    iget-boolean v0, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    if-eqz v0, :cond_0

    .line 184
    invoke-direct {p0, p1}, Lcom/android/phone/MobileDataPreference;->showMultiSimDialog(Landroid/app/AlertDialog$Builder;)V

    .line 188
    :goto_0
    return-void

    .line 186
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/phone/MobileDataPreference;->showDisableDialog(Landroid/app/AlertDialog$Builder;)V

    goto :goto_0
.end method

.method protected onPrepareForRemoval()V
    .locals 4

    .prologue
    .line 92
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mListener:Lcom/android/phone/MobileDataPreference$DataStateListener;

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/phone/MobileDataPreference$DataStateListener;->setListener(ZILandroid/content/Context;)V

    .line 93
    invoke-super {p0}, Landroid/preference/DialogPreference;->onPrepareForRemoval()V

    .line 94
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .prologue
    .line 63
    check-cast p1, Lcom/android/phone/MobileDataPreference$CellDataState;

    .line 64
    invoke-virtual {p1}, Lcom/android/phone/MobileDataPreference$CellDataState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/preference/DialogPreference;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 65
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 66
    iget-boolean v0, p1, Lcom/android/phone/MobileDataPreference$CellDataState;->mChecked:Z

    iput-boolean v0, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    .line 67
    iget-boolean v0, p1, Lcom/android/phone/MobileDataPreference$CellDataState;->mMultiSimDialog:Z

    iput-boolean v0, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    .line 68
    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 69
    iget v0, p1, Lcom/android/phone/MobileDataPreference$CellDataState;->mSubId:I

    iput v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/MobileDataPreference;->setKey(Ljava/lang/String;)V

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->notifyChanged()V

    .line 73
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .prologue
    .line 77
    new-instance v0, Lcom/android/phone/MobileDataPreference$CellDataState;

    invoke-super {p0}, Landroid/preference/DialogPreference;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/phone/MobileDataPreference$CellDataState;-><init>(Landroid/os/Parcelable;)V

    .line 78
    iget-boolean v1, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    iput-boolean v1, v0, Lcom/android/phone/MobileDataPreference$CellDataState;->mChecked:Z

    .line 79
    iget-boolean v1, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    iput-boolean v1, v0, Lcom/android/phone/MobileDataPreference$CellDataState;->mMultiSimDialog:Z

    .line 80
    iget v1, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    iput v1, v0, Lcom/android/phone/MobileDataPreference$CellDataState;->mSubId:I

    .line 81
    return-object v0
.end method

.method public performClick(Landroid/preference/PreferenceScreen;)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 118
    invoke-virtual {p0}, Lcom/android/phone/MobileDataPreference;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 119
    :cond_0
    return-void

    .line 121
    :cond_1
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 122
    iget v3, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    .line 121
    invoke-virtual {v0, v3}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v3

    .line 123
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    .line 124
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v0

    if-le v0, v1, :cond_4

    move v0, v1

    .line 125
    :goto_0
    iget-boolean v5, p0, Lcom/android/phone/MobileDataPreference;->mChecked:Z

    if-eqz v5, :cond_6

    .line 129
    sget-boolean v1, Landroid/os/Build;->IS_VZW:Z

    if-nez v1, :cond_5

    .line 130
    if-nez v0, :cond_2

    if-eqz v4, :cond_5

    if-eqz v3, :cond_5

    .line 131
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    if-ne v0, v1, :cond_5

    .line 132
    :cond_2
    invoke-direct {p0, v2}, Lcom/android/phone/MobileDataPreference;->setMobileDataEnabled(Z)V

    .line 133
    if-eqz v4, :cond_3

    if-eqz v3, :cond_3

    .line 134
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 135
    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->disableDataForOtherSubscriptions(I)V

    .line 137
    :cond_3
    return-void

    :cond_4
    move v0, v2

    .line 124
    goto :goto_0

    .line 142
    :cond_5
    iput-boolean v2, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    .line 143
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->performClick(Landroid/preference/PreferenceScreen;)V

    .line 159
    :goto_1
    return-void

    .line 146
    :cond_6
    if-eqz v0, :cond_8

    .line 147
    iput-boolean v1, p0, Lcom/android/phone/MobileDataPreference;->mMultiSimDialog:Z

    .line 148
    if-eqz v4, :cond_7

    if-eqz v3, :cond_7

    .line 149
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    if-ne v0, v2, :cond_7

    .line 150
    invoke-direct {p0, v1}, Lcom/android/phone/MobileDataPreference;->setMobileDataEnabled(Z)V

    .line 151
    iget v0, p0, Lcom/android/phone/MobileDataPreference;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/phone/MobileDataPreference;->disableDataForOtherSubscriptions(I)V

    .line 152
    return-void

    .line 154
    :cond_7
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->performClick(Landroid/preference/PreferenceScreen;)V

    goto :goto_1

    .line 156
    :cond_8
    invoke-direct {p0, v1}, Lcom/android/phone/MobileDataPreference;->setMobileDataEnabled(Z)V

    goto :goto_1
.end method
