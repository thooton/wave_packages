.class public Lcom/android/phone/settings/VoicemailProviderListPreference;
.super Landroid/preference/ListPreference;
.source "VoicemailProviderListPreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private final mVmProvidersData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 43
    const-class v0, Lcom/android/phone/settings/VoicemailProviderListPreference;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/VoicemailProviderListPreference;->LOG_TAG:Ljava/lang/String;

    .line 41
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 77
    invoke-direct {p0, p1, p2}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 72
    iput-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    .line 78
    return-void
.end method

.method private initVoicemailProviders(Landroid/content/Intent;)V
    .locals 12

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 97
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 99
    const-string/jumbo v1, "com.android.phone.CallFeaturesSetting.ADD_VOICEMAIL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 98
    if-eqz v0, :cond_0

    .line 100
    const-string/jumbo v0, "com.android.phone.ProviderToIgnore"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    .line 98
    if-eqz v0, :cond_5

    .line 104
    const-string/jumbo v0, "com.android.phone.ProviderToIgnore"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/phone/settings/VoicemailProviderSettingsUtil;->delete(Landroid/content/Context;Ljava/lang/String;)V

    move-object v1, v0

    .line 108
    :goto_0
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 110
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 111
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 115
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f0b0356

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 116
    iget-object v6, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    const-string/jumbo v7, ""

    .line 117
    new-instance v8, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;

    invoke-direct {v8, p0, v0, v2}, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;-><init>(Lcom/android/phone/settings/VoicemailProviderListPreference;Ljava/lang/String;Landroid/content/Intent;)V

    .line 116
    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    const-string/jumbo v0, ""

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 123
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v2, "com.android.phone.CallFeaturesSetting.CONFIGURE_VOICEMAIL"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 124
    invoke-virtual {v6, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v7

    move v2, v3

    .line 125
    :goto_1
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    .line 126
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 127
    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 128
    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 130
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 125
    :goto_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_0
    move-object v1, v2

    .line 100
    goto :goto_0

    .line 135
    :cond_1
    invoke-virtual {v0, v6}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 136
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 137
    sget-object v10, Lcom/android/phone/settings/VoicemailProviderListPreference;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "Adding voicemail provider with no name for display."

    invoke-static {v10, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_2
    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    :goto_3
    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10}, Landroid/content/Intent;-><init>()V

    .line 141
    const-string/jumbo v11, "com.android.phone.CallFeaturesSetting.CONFIGURE_VOICEMAIL"

    invoke-virtual {v10, v11}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    iget-object v11, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v10, v11, v8}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 143
    new-instance v8, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;

    invoke-direct {v8, p0, v0, v10}, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;-><init>(Lcom/android/phone/settings/VoicemailProviderListPreference;Ljava/lang/String;Landroid/content/Intent;)V

    .line 146
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    invoke-interface {v0, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object v0, v8, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;->name:Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 139
    :cond_3
    const-string/jumbo v0, ""

    goto :goto_3

    .line 151
    :cond_4
    new-array v0, v3, [Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 152
    new-array v0, v3, [Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailProviderListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 153
    return-void

    :cond_5
    move-object v1, v2

    goto/16 :goto_0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    .prologue
    .line 157
    invoke-super {p0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 158
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    const-string/jumbo v0, ""

    goto :goto_0
.end method

.method public getVoicemailProvider(Ljava/lang/String;)Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;
    .locals 1

    .prologue
    .line 162
    iget-object v0, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/settings/VoicemailProviderListPreference$VoicemailProvider;

    return-object v0
.end method

.method public hasMoreThanOneVoicemailProvider()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 166
    iget-object v1, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mVmProvidersData:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public init(Lcom/android/internal/telephony/Phone;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 81
    iput-object p1, p0, Lcom/android/phone/settings/VoicemailProviderListPreference;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 83
    invoke-direct {p0, p2}, Lcom/android/phone/settings/VoicemailProviderListPreference;->initVoicemailProviders(Landroid/content/Intent;)V

    .line 84
    return-void
.end method
