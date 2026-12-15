.class public Lcom/android/phone/settings/VoicemailSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "VoicemailSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Lcom/android/phone/EditPhoneNumberPreference$OnDialogClosedListener;
.implements Lcom/android/phone/EditPhoneNumberPreference$GetDefaultNumberListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/VoicemailSettingsActivity$1;,
        Lcom/android/phone/settings/VoicemailSettingsActivity$2;,
        Lcom/android/phone/settings/VoicemailSettingsActivity$3;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mChangingVMorFwdDueToProviderChange:Z

.field private mCurrentDialogId:I

.field private mExpectedChangeResultReasons:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mForeground:Z

.field private mForwardingChangeResults:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Landroid/os/AsyncResult;",
            ">;"
        }
    .end annotation
.end field

.field private mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

.field private mFwdChangesRequireRollback:Z

.field private final mGetOptionComplete:Landroid/os/Handler;

.field private mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

.field private mNewVMNumber:Ljava/lang/String;

.field private mOldVmNumber:Ljava/lang/String;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mPreviousVMProviderKey:Ljava/lang/String;

.field private final mRevertOptionComplete:Landroid/os/Handler;

.field private final mSetOptionComplete:Landroid/os/Handler;

.field private mShowVoicemailPreference:Z

.field private mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

.field private mVMChangeCompletedSuccessfully:Z

.field private mVMOrFwdSetError:I

.field private mVMProviderSettingsForced:Z

.field private mVoicemailChangeResult:Landroid/os/AsyncResult;

.field private mVoicemailNotificationPreference:Landroid/preference/Preference;

.field private mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

.field private mVoicemailSettings:Landroid/preference/PreferenceScreen;


# direct methods
.method static synthetic -get0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    return v0
.end method

.method static synthetic -get3(Lcom/android/phone/settings/VoicemailSettingsActivity;)Lcom/android/phone/SubscriptionInfoHelper;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    return v0
.end method

.method static synthetic -get5(Lcom/android/phone/settings/VoicemailSettingsActivity;)Landroid/os/AsyncResult;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/phone/settings/VoicemailSettingsActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    return p1
.end method

.method static synthetic -set1(Lcom/android/phone/settings/VoicemailSettingsActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    return p1
.end method

.method static synthetic -set2(Lcom/android/phone/settings/VoicemailSettingsActivity;Landroid/os/AsyncResult;)Landroid/os/AsyncResult;
    .locals 0

    iput-object p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    return-object p1
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->isForwardingCompleted()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->isFwdChangeSuccess()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap2(Lcom/android/phone/settings/VoicemailSettingsActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->isVmChangeSuccess()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap3(Lcom/android/phone/settings/VoicemailSettingsActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->dismissDialogSafely(I)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/phone/settings/VoicemailSettingsActivity;Landroid/os/AsyncResult;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/phone/settings/VoicemailSettingsActivity;->handleForwardingSettingsReadResult(Landroid/os/AsyncResult;I)V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/phone/settings/VoicemailSettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->handleSetVmOrFwdMessage()V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/phone/settings/VoicemailSettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->onRevertDone()V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/phone/settings/VoicemailSettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->setVoicemailNumberWithCarrier()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 63
    const-class v0, Lcom/android/phone/settings/VoicemailSettingsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    .line 58
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 120
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 126
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    .line 133
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mExpectedChangeResultReasons:Ljava/util/Collection;

    .line 138
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    .line 143
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    .line 148
    iput v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mCurrentDialogId:I

    .line 154
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 160
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 166
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    .line 172
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    .line 178
    iput v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    .line 192
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mShowVoicemailPreference:Z

    .line 198
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    .line 716
    new-instance v0, Lcom/android/phone/settings/VoicemailSettingsActivity$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/VoicemailSettingsActivity$1;-><init>(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mGetOptionComplete:Landroid/os/Handler;

    .line 816
    new-instance v0, Lcom/android/phone/settings/VoicemailSettingsActivity$2;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/VoicemailSettingsActivity$2;-><init>(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSetOptionComplete:Landroid/os/Handler;

    .line 878
    new-instance v0, Lcom/android/phone/settings/VoicemailSettingsActivity$3;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/VoicemailSettingsActivity$3;-><init>(Lcom/android/phone/settings/VoicemailSettingsActivity;)V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mRevertOptionComplete:Landroid/os/Handler;

    .line 58
    return-void
.end method

.method private dismissDialogSafely(I)V
    .locals 1

    .prologue
    .line 620
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->dismissDialog(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 626
    :goto_0
    return-void

    .line 621
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private handleForwardingSettingsReadResult(Landroid/os/AsyncResult;I)V
    .locals 5

    .prologue
    const/16 v4, 0x25a

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 732
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_7

    .line 733
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 736
    :goto_0
    iget-object v3, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    instance-of v3, v3, Ljava/lang/Throwable;

    if-eqz v3, :cond_0

    .line 737
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Throwable;

    .line 742
    :cond_0
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    if-nez v3, :cond_1

    .line 744
    return-void

    .line 748
    :cond_1
    if-eqz v0, :cond_2

    .line 750
    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 751
    invoke-direct {p0, v4}, Lcom/android/phone/settings/VoicemailSettingsActivity;->dismissDialogSafely(I)V

    .line 752
    const/16 v0, 0x1f6

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 753
    return-void

    .line 757
    :cond_2
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 758
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 759
    sget-object v3, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    aget v3, v3, p2

    .line 757
    invoke-static {v0, v3}, Lcom/android/phone/settings/CallForwardInfoUtil;->getCallForwardInfo([Lcom/android/internal/telephony/CallForwardInfo;I)Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v0

    aput-object v0, v1, p2

    .line 762
    const/4 v1, 0x1

    move v0, v2

    .line 763
    :goto_1
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    array-length v3, v3

    if-ge v0, v3, :cond_6

    .line 764
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    aget-object v3, v3, v0

    if-nez v3, :cond_5

    .line 770
    :goto_2
    if-eqz v2, :cond_4

    .line 772
    invoke-direct {p0, v4}, Lcom/android/phone/settings/VoicemailSettingsActivity;->dismissDialogSafely(I)V

    .line 774
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 775
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 776
    const-string/jumbo v1, ""

    .line 777
    new-instance v2, Lcom/android/phone/settings/VoicemailProviderSettings;

    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    invoke-direct {v2, v3, v4}, Lcom/android/phone/settings/VoicemailProviderSettings;-><init>(Ljava/lang/String;[Lcom/android/internal/telephony/CallForwardInfo;)V

    .line 775
    invoke-static {v0, v1, v2}, Lcom/android/phone/settings/VoicemailProviderSettingsUtil;->save(Landroid/content/Context;Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V

    .line 779
    :cond_3
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->saveVoiceMailAndForwardingNumberStage2()V

    .line 781
    :cond_4
    return-void

    .line 763
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    move v2, v1

    goto :goto_2

    :cond_7
    move-object v0, v1

    goto :goto_0
.end method

.method private handleSetVmOrFwdMessage()V
    .locals 1

    .prologue
    .line 1031
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->isFwdChangeSuccess()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1032
    const/16 v0, 0x1f5

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->handleVmOrFwdSetError(I)V

    .line 1038
    :goto_0
    return-void

    .line 1033
    :cond_0
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->isVmChangeSuccess()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1034
    const/16 v0, 0x1f4

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->handleVmOrFwdSetError(I)V

    goto :goto_0

    .line 1036
    :cond_1
    const/16 v0, 0x258

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->handleVmAndFwdSetSuccess(I)V

    goto :goto_0
.end method

.method private handleVmAndFwdSetSuccess(I)V
    .locals 1

    .prologue
    .line 1066
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    .line 1067
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 1068
    invoke-direct {p0, p1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 1069
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 1070
    return-void
.end method

.method private handleVmOrFwdSetError(I)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1048
    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    if-eqz v0, :cond_0

    .line 1049
    iput p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    .line 1050
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 1051
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->switchToPreviousVoicemailProvider()V

    .line 1052
    return-void

    .line 1054
    :cond_0
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 1055
    invoke-direct {p0, p1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 1056
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 1057
    return-void
.end method

.method private isForwardingCompleted()Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1092
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 1093
    return v3

    .line 1096
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mExpectedChangeResultReasons:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1097
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1098
    const/4 v0, 0x0

    return v0

    .line 1102
    :cond_2
    return v3
.end method

.method private isFwdChangeSuccess()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 1106
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 1107
    return v2

    .line 1110
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/AsyncResult;

    .line 1111
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1112
    if-eqz v0, :cond_1

    .line 1113
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1114
    if-eqz v0, :cond_2

    .line 1115
    :goto_0
    sget-object v1, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to change forwarding setting. Reason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1116
    const/4 v0, 0x0

    return v0

    .line 1114
    :cond_2
    const-string/jumbo v0, ""

    goto :goto_0

    .line 1119
    :cond_3
    return v2
.end method

.method private isVmChangeSuccess()Z
    .locals 4

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_1

    .line 1124
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1125
    if-eqz v0, :cond_0

    .line 1126
    :goto_0
    sget-object v1, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Failed to change voicemail. Reason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1127
    const/4 v0, 0x0

    return v0

    .line 1125
    :cond_0
    const-string/jumbo v0, ""

    goto :goto_0

    .line 1129
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private maybeHidePublicSettings()V
    .locals 3

    .prologue
    .line 298
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string/jumbo v1, "android.telephony.extra.HIDE_PUBLIC_SETTINGS"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 299
    return-void

    .line 304
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailNotificationPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 306
    return-void
.end method

.method private onRevertDone()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1075
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVMPreferenceWidgets(Ljava/lang/String;)V

    .line 1076
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 1077
    iget v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    if-eqz v0, :cond_0

    .line 1078
    iget v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 1079
    iput v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    .line 1081
    :cond_0
    return-void
.end method

.method private resetForwardingChangeState()V
    .locals 1

    .prologue
    .line 784
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    .line 785
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mExpectedChangeResultReasons:Ljava/util/Collection;

    .line 786
    return-void
.end method

.method private saveVoiceMailAndForwardingNumber(Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 677
    invoke-virtual {p2}, Lcom/android/phone/settings/VoicemailProviderSettings;->getVoicemailNumber()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 678
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string/jumbo v0, ""

    :goto_0
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 679
    invoke-virtual {p2}, Lcom/android/phone/settings/VoicemailProviderSettings;->getForwardingSettings()[Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 682
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 684
    sget-object v0, Lcom/android/phone/settings/VoicemailProviderSettings;->NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 688
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 689
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    sget-object v2, Lcom/android/phone/settings/VoicemailProviderSettings;->NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;

    if-ne v0, v2, :cond_2

    .line 690
    const/16 v0, 0x190

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 691
    return-void

    .line 678
    :cond_1
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    goto :goto_0

    .line 694
    :cond_2
    invoke-static {p0, p1, p2}, Lcom/android/phone/settings/VoicemailProviderSettingsUtil;->save(Landroid/content/Context;Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V

    .line 695
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    .line 696
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    .line 697
    iput v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMOrFwdSetError:I

    .line 699
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    sget-object v2, Lcom/android/phone/settings/VoicemailProviderSettings;->NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;

    if-eq v0, v2, :cond_3

    .line 700
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 699
    if-eqz v0, :cond_4

    .line 702
    :cond_3
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->setVoicemailNumberWithCarrier()V

    .line 714
    :goto_1
    return-void

    .line 705
    :cond_4
    sget-object v0, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    array-length v0, v0

    .line 706
    new-array v0, v0, [Lcom/android/internal/telephony/CallForwardInfo;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    move v0, v1

    .line 707
    :goto_2
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    array-length v2, v2

    if-ge v0, v2, :cond_5

    .line 708
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 709
    sget-object v3, Lcom/android/phone/settings/VoicemailProviderSettings;->FORWARDING_SETTINGS_REASONS:[I

    aget v3, v3, v0

    .line 710
    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mGetOptionComplete:Landroid/os/Handler;

    const/16 v5, 0x1f6

    invoke-virtual {v4, v5, v0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 708
    invoke-virtual {v2, v3, v4}, Lcom/android/internal/telephony/Phone;->getCallForwardingOption(ILandroid/os/Message;)V

    .line 707
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 712
    :cond_5
    const/16 v0, 0x25a

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    goto :goto_1
.end method

.method private saveVoiceMailAndForwardingNumberStage2()V
    .locals 7

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 790
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    .line 791
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    .line 793
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->resetForwardingChangeState()V

    move v0, v1

    .line 794
    :goto_0
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 795
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewFwdSettings:[Lcom/android/internal/telephony/CallForwardInfo;

    aget-object v2, v2, v0

    .line 797
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingReadResults:[Lcom/android/internal/telephony/CallForwardInfo;

    iget v4, v2, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    invoke-static {v3, v4}, Lcom/android/phone/settings/CallForwardInfoUtil;->infoForReason([Lcom/android/internal/telephony/CallForwardInfo;I)Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v3

    .line 798
    invoke-static {v3, v2}, Lcom/android/phone/settings/CallForwardInfoUtil;->isUpdateRequired(Lcom/android/internal/telephony/CallForwardInfo;Lcom/android/internal/telephony/CallForwardInfo;)Z

    move-result v3

    .line 800
    if-eqz v3, :cond_0

    .line 802
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mExpectedChangeResultReasons:Ljava/util/Collection;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 804
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 805
    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSetOptionComplete:Landroid/os/Handler;

    .line 806
    iget v5, v2, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    const/16 v6, 0x1f5

    .line 805
    invoke-virtual {v4, v6, v5, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 804
    invoke-static {v3, v2, v4}, Lcom/android/phone/settings/CallForwardInfoUtil;->setCallForwardingOption(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/CallForwardInfo;Landroid/os/Message;)V

    .line 794
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 809
    :cond_1
    const/16 v0, 0x259

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 810
    return-void
.end method

.method private setVoicemailNumberWithCarrier()V
    .locals 5

    .prologue
    .line 914
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailChangeResult:Landroid/os/AsyncResult;

    .line 915
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 916
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getVoiceMailAlphaTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    .line 917
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 918
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSetOptionComplete:Landroid/os/Handler;

    const/16 v4, 0x1f4

    invoke-static {v3, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v3

    .line 915
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/Phone;->setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 919
    return-void
.end method

.method private showDialogIfForeground(I)V
    .locals 1

    .prologue
    .line 613
    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForeground:Z

    if-eqz v0, :cond_0

    .line 614
    invoke-virtual {p0, p1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialog(I)V

    .line 616
    :cond_0
    return-void
.end method

.method private simulatePreferenceClick(Landroid/preference/Preference;)V
    .locals 6

    .prologue
    .line 542
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getRootAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    .line 543
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge v3, v0, :cond_0

    .line 544
    invoke-interface {v2, v3}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 545
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 546
    invoke-interface {v2, v3}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v4

    const/4 v2, 0x0

    .line 545
    invoke-virtual/range {v0 .. v5}, Landroid/preference/PreferenceScreen;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 550
    :cond_0
    return-void

    .line 543
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method private switchToPreviousVoicemailProvider()V
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 924
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 925
    return-void

    .line 928
    :cond_0
    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    if-eqz v0, :cond_5

    .line 929
    :cond_1
    const/16 v0, 0x25b

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->showDialogIfForeground(I)V

    .line 931
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/phone/settings/VoicemailProviderSettingsUtil;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/android/phone/settings/VoicemailProviderSettings;

    move-result-object v0

    .line 932
    if-nez v0, :cond_2

    .line 933
    sget-object v0, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "VoicemailProviderSettings for the key \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 934
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    .line 933
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 934
    const-string/jumbo v2, "\" is null but should be loaded."

    .line 933
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    return-void

    .line 938
    :cond_2
    iget-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMChangeCompletedSuccessfully:Z

    if-eqz v1, :cond_3

    .line 939
    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderSettings;->getVoicemailNumber()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 940
    sget-object v1, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "VM change is already completed successfully.Have to revert VM back to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 941
    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 940
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 941
    const-string/jumbo v4, " again."

    .line 940
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 943
    iget-object v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getVoiceMailAlphaTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    .line 944
    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mNewVMNumber:Ljava/lang/String;

    .line 945
    iget-object v5, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mRevertOptionComplete:Landroid/os/Handler;

    const/16 v6, 0x1f4

    invoke-static {v5, v6}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v5

    .line 942
    invoke-virtual {v1, v3, v4, v5}, Lcom/android/internal/telephony/Phone;->setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 948
    :cond_3
    iget-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mFwdChangesRequireRollback:Z

    if-eqz v1, :cond_6

    .line 949
    sget-object v1, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "Requested to rollback forwarding changes."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderSettings;->getForwardingSettings()[Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v3

    .line 952
    if-eqz v3, :cond_6

    .line 953
    iget-object v4, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForwardingChangeResults:Ljava/util/Map;

    .line 954
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->resetForwardingChangeState()V

    move v1, v2

    .line 955
    :goto_0
    array-length v0, v3

    if-ge v1, v0, :cond_6

    .line 956
    aget-object v5, v3, v1

    .line 959
    iget v0, v5, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/AsyncResult;

    .line 960
    if-eqz v0, :cond_4

    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_4

    .line 961
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mExpectedChangeResultReasons:Ljava/util/Collection;

    iget v6, v5, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 962
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 963
    iget-object v6, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mRevertOptionComplete:Landroid/os/Handler;

    .line 964
    const/16 v7, 0x1f5

    .line 963
    invoke-virtual {v6, v7, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v6

    .line 962
    invoke-static {v0, v5, v6}, Lcom/android/phone/settings/CallForwardInfoUtil;->setCallForwardingOption(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/CallForwardInfo;Landroid/os/Message;)V

    .line 955
    :cond_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 971
    :cond_5
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->onRevertDone()V

    .line 973
    :cond_6
    return-void
.end method

.method private updateVMPreferenceWidgets(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 989
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0, p1}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getVoicemailProvider(Ljava/lang/String;)Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;

    move-result-object v0

    .line 995
    if-nez v0, :cond_0

    .line 998
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    const v1, 0x7f0b0355

    invoke-virtual {p0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 999
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 1000
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->setIntent(Landroid/content/Intent;)V

    .line 1009
    :goto_0
    return-void

    .line 1004
    :cond_0
    iget-object v1, v0, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;->name:Ljava/lang/String;

    .line 1005
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v2, v1}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 1006
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setEnabled(Z)V

    .line 1007
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    iget-object v0, v0, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;->intent:Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->setIntent(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method private updateVoiceNumberField()V
    .locals 4

    .prologue
    .line 1017
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    .line 1018
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1019
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setPhoneNumber(Ljava/lang/String;)Lcom/android/phone/EditPhoneNumberPreference;

    .line 1020
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    const v1, 0x7f0b04d2

    invoke-virtual {p0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 1026
    :goto_0
    return-void

    .line 1022
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setPhoneNumber(Ljava/lang/String;)Lcom/android/phone/EditPhoneNumberPreference;

    .line 1023
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-static {}, Landroid/text/BidiFormatter;->getInstance()Landroid/text/BidiFormatter;

    move-result-object v1

    .line 1024
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mOldVmNumber:Ljava/lang/String;

    sget-object v3, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    .line 1023
    invoke-virtual {v1, v2, v3}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;Landroid/text/TextDirectionHeuristic;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    .prologue
    const/4 v3, -0x1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 443
    const/4 v2, 0x2

    if-ne p1, v2, :cond_6

    .line 448
    iget-boolean v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 449
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 452
    if-eq p2, v3, :cond_2

    .line 482
    :cond_0
    :goto_0
    if-eqz v0, :cond_5

    .line 484
    if-eqz v2, :cond_1

    .line 485
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->switchToPreviousVoicemailProvider()V

    .line 488
    :cond_1
    return-void

    .line 456
    :cond_2
    if-eqz p3, :cond_0

    .line 460
    const-string/jumbo v3, "com.android.phone.Signout"

    invoke-virtual {p3, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 462
    if-eqz v2, :cond_3

    .line 464
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->switchToPreviousVoicemailProvider()V

    .line 473
    :goto_1
    return-void

    .line 466
    :cond_3
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    .line 468
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "com.android.phone.CallFeaturesSetting.ADD_VOICEMAIL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 469
    const-string/jumbo v2, "com.android.phone.ProviderToIgnore"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 470
    const/high16 v0, 0x4000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 471
    invoke-virtual {p0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 475
    :cond_4
    const-string/jumbo v3, "com.android.phone.VoicemailNumber"

    invoke-virtual {p3, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 476
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    move v0, v1

    goto :goto_0

    .line 490
    :cond_5
    iput-boolean v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 491
    const-string/jumbo v0, "com.android.phone.ForwardingNumber"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 495
    const-string/jumbo v1, "com.android.phone.ForwardingNumberTime"

    const/16 v2, 0x14

    invoke-virtual {p3, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 498
    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v2}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    .line 499
    new-instance v3, Lcom/android/phone/settings/VoicemailProviderSettings;

    invoke-direct {v3, v6, v0, v1}, Lcom/android/phone/settings/VoicemailProviderSettings;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 498
    invoke-direct {p0, v2, v3}, Lcom/android/phone/settings/VoicemailSettingsActivity;->saveVoiceMailAndForwardingNumber(Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V

    .line 500
    return-void

    .line 503
    :cond_6
    if-ne p1, v0, :cond_e

    .line 504
    if-eq p2, v3, :cond_7

    .line 506
    return-void

    .line 511
    :cond_7
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 512
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string/jumbo v3, "data1"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 511
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v1

    .line 513
    if-eqz v1, :cond_8

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_a

    .line 524
    :cond_8
    if-eqz v1, :cond_9

    .line 525
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 515
    :cond_9
    return-void

    .line 517
    :cond_a
    :try_start_2
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-eqz v0, :cond_c

    .line 518
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/phone/EditPhoneNumberPreference;->onPickActivityResult(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 524
    :goto_2
    if-eqz v1, :cond_b

    .line 525
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 522
    :cond_b
    return-void

    .line 520
    :cond_c
    :try_start_3
    sget-object v0, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "VoicemailSettingsActivity destroyed while setting contacts."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    .line 523
    :catchall_0
    move-exception v0

    .line 524
    :goto_3
    if-eqz v1, :cond_d

    .line 525
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 523
    :cond_d
    throw v0

    .line 530
    :cond_e
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 531
    return-void

    .line 523
    :catchall_1
    move-exception v0

    move-object v1, v6

    goto :goto_3
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/16 v2, 0x1f6

    .line 635
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 636
    packed-switch p2, :pswitch_data_0

    .line 660
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 661
    :cond_1
    const-string/jumbo v1, "com.android.phone.CallFeaturesSetting.ADD_VOICEMAIL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 662
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->finish()V

    .line 664
    :cond_2
    return-void

    .line 638
    :pswitch_0
    iget v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mCurrentDialogId:I

    if-ne v1, v2, :cond_0

    .line 641
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->switchToPreviousVoicemailProvider()V

    goto :goto_0

    .line 645
    :pswitch_1
    iget v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mCurrentDialogId:I

    if-ne v0, v2, :cond_3

    .line 648
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->setVoicemailNumberWithCarrier()V

    .line 652
    :goto_1
    return-void

    .line 650
    :cond_3
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->finish()V

    goto :goto_1

    .line 636
    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 209
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 211
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 212
    invoke-virtual {v0}, Landroid/os/UserManager;->isPrimaryUser()Z

    move-result v0

    if-nez v0, :cond_0

    .line 213
    const v0, 0x7f0b02e8

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 215
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->finish()V

    .line 216
    return-void

    .line 220
    :cond_0
    if-nez p1, :cond_1

    .line 221
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "com.android.phone.CallFeaturesSetting.ADD_VOICEMAIL"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    .line 220
    :goto_0
    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mShowVoicemailPreference:Z

    .line 223
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 224
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 225
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b0305

    .line 224
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 226
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 227
    const v0, 0x7f060014

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->addPreferencesFromResource(I)V

    .line 230
    const v0, 0x7f0b0307

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 229
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailNotificationPreference:Landroid/preference/Preference;

    .line 231
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 232
    const-string/jumbo v1, "android.provider.extra.CHANNEL_ID"

    .line 233
    const-string/jumbo v2, "voiceMail"

    .line 232
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 234
    const-string/jumbo v1, "android.provider.extra.APP_PACKAGE"

    iget-object v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 235
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailNotificationPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setIntent(Landroid/content/Intent;)V

    .line 236
    return-void

    :cond_1
    move v0, v1

    .line 220
    goto :goto_0
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 1

    .prologue
    .line 566
    invoke-static {p0, p1}, Lcom/android/phone/settings/VoicemailDialogUtil;->getDialog(Lcom/android/phone/settings/VoicemailSettingsActivity;I)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public onDialogClosed(Lcom/android/phone/EditPhoneNumberPreference;I)V
    .locals 3

    .prologue
    .line 573
    const/4 v0, -0x2

    if-ne p2, v0, :cond_0

    .line 574
    return-void

    .line 577
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-ne p1, v0, :cond_1

    .line 578
    new-instance v0, Lcom/android/phone/settings/VoicemailProviderSettings;

    .line 579
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v1}, Lcom/android/phone/EditPhoneNumberPreference;->getPhoneNumber()Ljava/lang/String;

    move-result-object v1

    .line 580
    sget-object v2, Lcom/android/phone/settings/VoicemailProviderSettings;->NO_FORWARDING:[Lcom/android/internal/telephony/CallForwardInfo;

    .line 578
    invoke-direct {v0, v1, v2}, Lcom/android/phone/settings/VoicemailProviderSettings;-><init>(Ljava/lang/String;[Lcom/android/internal/telephony/CallForwardInfo;)V

    .line 581
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v1}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->saveVoiceMailAndForwardingNumber(Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V

    .line 583
    :cond_1
    return-void
.end method

.method public onGetDefaultNumber(Lcom/android/phone/EditPhoneNumberPreference;)Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 413
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-ne p1, v0, :cond_0

    .line 417
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 418
    return-object v2

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object v0

    .line 422
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 425
    return-object v2

    .line 430
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0b0306

    invoke-virtual {p0, v2}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 316
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 317
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->onBackPressed()V

    .line 318
    const/4 v0, 0x1

    return v0

    .line 320
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 310
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPause()V

    .line 311
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForeground:Z

    .line 312
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 374
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    if-ne p1, v0, :cond_1

    .line 375
    check-cast p2, Ljava/lang/String;

    .line 378
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 380
    return v2

    .line 382
    :cond_0
    invoke-direct {p0, p2}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVMPreferenceWidgets(Ljava/lang/String;)V

    .line 385
    invoke-static {p0, p2}, Lcom/android/phone/settings/VoicemailProviderSettingsUtil;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/android/phone/settings/VoicemailProviderSettings;

    move-result-object v0

    .line 390
    if-nez v0, :cond_2

    .line 392
    sget-object v0, Lcom/android/phone/settings/VoicemailSettingsActivity;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "Saved preferences not found - invoking config"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iput-boolean v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 394
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->simulatePreferenceClick(Landroid/preference/Preference;)V

    .line 403
    :cond_1
    :goto_0
    return v2

    .line 398
    :cond_2
    iput-boolean v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mChangingVMorFwdDueToProviderChange:Z

    .line 399
    invoke-direct {p0, p2, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->saveVoiceMailAndForwardingNumber(Ljava/lang/String;Lcom/android/phone/settings/VoicemailProviderSettings;)V

    goto :goto_0
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 325
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-ne p2, v0, :cond_0

    .line 326
    return v3

    .line 327
    :cond_0
    invoke-virtual {p2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    invoke-virtual {v1}, Landroid/preference/PreferenceScreen;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v0, p2

    .line 333
    check-cast v0, Landroid/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_1

    .line 335
    invoke-virtual {v0}, Landroid/app/Dialog;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 339
    :cond_1
    const-string/jumbo v0, "button_voicemail_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EditPhoneNumberPreference;

    .line 338
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    .line 340
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v0, p0, v3, p0}, Lcom/android/phone/EditPhoneNumberPreference;->setParentActivity(Landroid/app/Activity;ILcom/android/phone/EditPhoneNumberPreference$GetDefaultNumberListener;)V

    .line 341
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/EditPhoneNumberPreference;->setDialogOnClosedListener(Lcom/android/phone/EditPhoneNumberPreference$OnDialogClosedListener;)V

    .line 342
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    const v1, 0x7f0b045a

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setDialogTitle(I)V

    .line 343
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 345
    invoke-virtual {p2}, Landroid/preference/Preference;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 349
    invoke-virtual {p2}, Landroid/preference/Preference;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 350
    return v3

    .line 355
    :cond_2
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    .line 356
    iput-boolean v2, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 357
    return v2

    .line 360
    :cond_3
    return v2
.end method

.method protected onPrepareDialog(ILandroid/app/Dialog;)V
    .locals 0

    .prologue
    .line 559
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceActivity;->onPrepareDialog(ILandroid/app/Dialog;)V

    .line 560
    iput p1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mCurrentDialogId:I

    .line 561
    return-void
.end method

.method protected onResume()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 240
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 241
    iput-boolean v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mForeground:Z

    .line 243
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    .line 245
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-nez v0, :cond_0

    .line 247
    const-string/jumbo v0, "button_voicemail_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EditPhoneNumberPreference;

    .line 246
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    if-eqz v0, :cond_1

    .line 250
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v0, p0, v1, p0}, Lcom/android/phone/EditPhoneNumberPreference;->setParentActivity(Landroid/app/Activity;ILcom/android/phone/EditPhoneNumberPreference$GetDefaultNumberListener;)V

    .line 251
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/EditPhoneNumberPreference;->setDialogOnClosedListener(Lcom/android/phone/EditPhoneNumberPreference$OnDialogClosedListener;)V

    .line 252
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    const v1, 0x7f0b045a

    invoke-virtual {v0, v1}, Lcom/android/phone/EditPhoneNumberPreference;->setDialogTitle(I)V

    .line 253
    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 254
    const v1, 0x7f0e002d

    .line 253
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 255
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mSubMenuVoicemailSettings:Lcom/android/phone/EditPhoneNumberPreference;

    invoke-virtual {v0, v3}, Lcom/android/phone/EditPhoneNumberPreference;->setEnabled(Z)V

    .line 260
    :cond_1
    const-string/jumbo v0, "button_voicemail_provider_key"

    .line 259
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/phone/settings/VoicemailProviderListPreference;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    .line 261
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    iget-object v1, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/phone/settings/VoicemailProviderListPreference;->init(Lcom/android/internal/telephony/Phone;Landroid/content/Intent;)V

    .line 262
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0, p0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 263
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mPreviousVMProviderKey:Ljava/lang/String;

    .line 265
    const-string/jumbo v0, "button_voicemail_setting_key"

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceScreen;

    iput-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailSettings:Landroid/preference/PreferenceScreen;

    .line 267
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->maybeHidePublicSettings()V

    .line 269
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVMPreferenceWidgets(Ljava/lang/String;)V

    .line 276
    iget-boolean v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mShowVoicemailPreference:Z

    if-eqz v0, :cond_2

    .line 278
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->hasMoreThanOneVoicemailProvider()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 280
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-direct {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->simulatePreferenceClick(Landroid/preference/Preference;)V

    .line 285
    :goto_0
    iput-boolean v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mShowVoicemailPreference:Z

    .line 288
    :cond_2
    invoke-direct {p0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->updateVoiceNumberField()V

    .line 289
    iput-boolean v3, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVMProviderSettingsForced:Z

    .line 290
    return-void

    .line 282
    :cond_3
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    const-string/jumbo v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z

    .line 283
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailSettingsActivity;->mVoicemailProviders:Lcom/android/phone/settings/VoicemailProviderListPreference;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setValue(Ljava/lang/String;)V

    goto :goto_0
.end method
