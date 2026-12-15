.class final Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;
.super Ljava/lang/Object;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "UpgradeController"
.end annotation


# instance fields
.field private final mUserId:I

.field final synthetic this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;


# direct methods
.method public constructor <init>(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;I)V
    .locals 0

    .prologue
    .line 2896
    iput-object p1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2897
    iput p2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    .line 2898
    return-void
.end method

.method private getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 2958
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    invoke-virtual {v0, v1, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    return-object v0
.end method

.method private getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;
    .locals 2

    .prologue
    .line 2962
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    return-object v0
.end method

.method private getSsaidSettingsLocked(I)Lcom/android/providers/settings/SettingsState;
    .locals 2

    .prologue
    .line 2966
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    return-object v0
.end method

.method private getSystemSettingsLocked(I)Lcom/android/providers/settings/SettingsState;
    .locals 2

    .prologue
    .line 2970
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    return-object v0
.end method

.method private onUpgradeLocked(III)I
    .locals 9

    .prologue
    const/16 v7, 0x77

    const/4 v8, 0x2

    const/4 v6, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 3007
    const/16 v0, 0x76

    if-ne p2, v0, :cond_3c

    .line 3008
    if-nez p1, :cond_0

    .line 3009
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3010
    const-string/jumbo v1, "zen_mode"

    .line 3011
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 3012
    const-string/jumbo v5, "android"

    .line 3010
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3013
    const-string/jumbo v1, "mode_ringer"

    .line 3014
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 3015
    const-string/jumbo v5, "android"

    .line 3013
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    :cond_0
    move v0, v7

    .line 3021
    :goto_0
    if-ne v0, v7, :cond_1

    .line 3022
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3023
    const-string/jumbo v1, "double_tap_to_wake"

    .line 3024
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3025
    const v5, 0x7f040031

    .line 3024
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 3025
    const-string/jumbo v2, "1"

    .line 3026
    :goto_1
    const-string/jumbo v5, "android"

    .line 3023
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3028
    const/16 v0, 0x78

    .line 3031
    :cond_1
    const/16 v1, 0x78

    if-ne v0, v1, :cond_2

    .line 3034
    const/16 v0, 0x79

    .line 3037
    :cond_2
    const/16 v1, 0x79

    if-ne v0, v1, :cond_4

    .line 3041
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3042
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3043
    const v2, 0x7f060011

    .line 3042
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 3045
    const-string/jumbo v1, "nfc_payment_default_component"

    .line 3044
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3046
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_3

    .line 3047
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    .line 3046
    if-eqz v1, :cond_3

    .line 3049
    const-string/jumbo v1, "nfc_payment_default_component"

    .line 3050
    const-string/jumbo v5, "android"

    .line 3048
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3052
    :cond_3
    const/16 v0, 0x7a

    .line 3055
    :cond_4
    const/16 v1, 0x7a

    if-ne v0, v1, :cond_6

    .line 3058
    if-nez p1, :cond_5

    .line 3059
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3061
    const-string/jumbo v1, "add_users_when_locked"

    .line 3060
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3062
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3064
    const-string/jumbo v1, "add_users_when_locked"

    .line 3065
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3066
    const v5, 0x7f040032

    .line 3065
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 3066
    const-string/jumbo v2, "1"

    .line 3067
    :goto_2
    const-string/jumbo v5, "android"

    .line 3063
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3070
    :cond_5
    const/16 v0, 0x7b

    .line 3073
    :cond_6
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_7

    .line 3074
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3075
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3076
    const v2, 0x7f060002

    .line 3075
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 3077
    const-string/jumbo v1, "bluetooth_disabled_profiles"

    .line 3078
    const-string/jumbo v5, "android"

    .line 3077
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3079
    const/16 v0, 0x7c

    .line 3082
    :cond_7
    const/16 v1, 0x7c

    if-ne v0, v1, :cond_9

    .line 3085
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3087
    const-string/jumbo v1, "show_ime_with_hard_keyboard"

    .line 3086
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3088
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 3090
    const-string/jumbo v1, "show_ime_with_hard_keyboard"

    .line 3091
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3092
    const v5, 0x7f04002a

    .line 3091
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 3092
    const-string/jumbo v2, "1"

    .line 3093
    :goto_3
    const-string/jumbo v5, "android"

    .line 3089
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3095
    :cond_8
    const/16 v0, 0x7d

    .line 3098
    :cond_9
    const/16 v1, 0x7d

    if-ne v0, v1, :cond_10

    .line 3100
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3103
    const-string/jumbo v1, "enabled_vr_listeners"

    .line 3102
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3104
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 3106
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/SystemConfig;->getDefaultVrComponents()Landroid/util/ArraySet;

    move-result-object v1

    .line 3108
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_f

    .line 3109
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 3111
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v2, v4

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 3112
    if-nez v2, :cond_a

    .line 3113
    const/16 v2, 0x3a

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3115
    :cond_a
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v6

    goto :goto_4

    .line 3025
    :cond_b
    const-string/jumbo v2, "0"

    goto/16 :goto_1

    .line 3066
    :cond_c
    const-string/jumbo v2, "0"

    goto/16 :goto_2

    .line 3092
    :cond_d
    const-string/jumbo v2, "0"

    goto :goto_3

    .line 3119
    :cond_e
    const-string/jumbo v1, "enabled_vr_listeners"

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3120
    const-string/jumbo v5, "android"

    .line 3118
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3124
    :cond_f
    const/16 v0, 0x7e

    .line 3127
    :cond_10
    const/16 v1, 0x7e

    if-ne v0, v1, :cond_13

    .line 3130
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v0, v0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->isManagedProfile(I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 3132
    invoke-direct {p0, v6}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v6

    .line 3135
    const-string/jumbo v0, "lock_screen_show_notifications"

    .line 3134
    invoke-virtual {v6, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v2

    .line 3136
    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v0

    if-nez v0, :cond_11

    .line 3137
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3139
    const-string/jumbo v1, "lock_screen_show_notifications"

    .line 3140
    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 3141
    const-string/jumbo v5, "android"

    .line 3138
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3145
    :cond_11
    const-string/jumbo v0, "lock_screen_allow_private_notifications"

    .line 3144
    invoke-virtual {v6, v0}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v2

    .line 3146
    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v0

    if-nez v0, :cond_12

    .line 3147
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3149
    const-string/jumbo v1, "lock_screen_allow_private_notifications"

    .line 3150
    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 3151
    const-string/jumbo v5, "android"

    .line 3148
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3154
    :cond_12
    const/16 v0, 0x7f

    .line 3157
    :cond_13
    const/16 v1, 0x7f

    if-ne v0, v1, :cond_14

    .line 3159
    const/16 v0, 0x80

    .line 3162
    :cond_14
    const/16 v1, 0x80

    if-ne v0, v1, :cond_15

    .line 3164
    const/16 v0, 0x81

    .line 3167
    :cond_15
    const/16 v1, 0x81

    if-ne v0, v1, :cond_17

    .line 3171
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3173
    const-string/jumbo v1, "long_press_timeout"

    .line 3172
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 3174
    const-string/jumbo v2, "500"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 3176
    const-string/jumbo v1, "long_press_timeout"

    .line 3177
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3178
    const v5, 0x7f05000c

    .line 3177
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 3179
    const-string/jumbo v5, "android"

    .line 3175
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3181
    :cond_16
    const/16 v0, 0x82

    .line 3184
    :cond_17
    const/16 v1, 0x82

    if-ne v0, v1, :cond_19

    .line 3186
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3187
    const-string/jumbo v1, "0"

    .line 3188
    const-string/jumbo v2, "doze_enabled"

    .line 3187
    invoke-virtual {v0, v2}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3190
    if-eqz v1, :cond_18

    .line 3191
    const-string/jumbo v1, "doze_pulse_on_pick_up"

    .line 3192
    const-string/jumbo v2, "0"

    const-string/jumbo v5, "android"

    .line 3191
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3193
    const-string/jumbo v1, "doze_pulse_on_double_tap"

    .line 3194
    const-string/jumbo v2, "0"

    const-string/jumbo v5, "android"

    .line 3193
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3196
    :cond_18
    const/16 v0, 0x83

    .line 3199
    :cond_19
    const/16 v1, 0x83

    if-ne v0, v1, :cond_1b

    .line 3201
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3203
    const-string/jumbo v1, "multi_press_timeout"

    .line 3202
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 3204
    invoke-static {v3, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 3206
    const-string/jumbo v1, "multi_press_timeout"

    .line 3207
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3208
    const v5, 0x7f05000d

    .line 3207
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 3209
    const-string/jumbo v5, "android"

    .line 3205
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3212
    :cond_1a
    const/16 v0, 0x84

    .line 3215
    :cond_1b
    const/16 v1, 0x84

    if-ne v0, v1, :cond_1c

    .line 3217
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3218
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3219
    const v2, 0x7f040025

    .line 3218
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 3219
    const-string/jumbo v2, "1"

    .line 3221
    :goto_5
    const-string/jumbo v1, "sync_parent_sounds"

    .line 3222
    const-string/jumbo v5, "android"

    .line 3220
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3223
    const/16 v0, 0x85

    .line 3226
    :cond_1c
    const/16 v1, 0x85

    if-ne v0, v1, :cond_1e

    .line 3228
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSystemSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3229
    const-string/jumbo v1, "end_button_behavior"

    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    if-nez v1, :cond_1d

    .line 3231
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3232
    const v2, 0x7f050014

    .line 3231
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 3233
    const-string/jumbo v1, "end_button_behavior"

    .line 3235
    const-string/jumbo v5, "android"

    .line 3233
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3237
    :cond_1d
    const/16 v0, 0x86

    .line 3240
    :cond_1e
    const/16 v1, 0x86

    if-ne v0, v1, :cond_1f

    .line 3243
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3244
    const-string/jumbo v1, "accessibility_display_magnification_auto_update"

    .line 3243
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->deleteSettingLocked(Ljava/lang/String;)Z

    .line 3245
    const/16 v0, 0x87

    .line 3248
    :cond_1f
    const/16 v1, 0x87

    if-ne v0, v1, :cond_20

    .line 3250
    const/16 v0, 0x88

    .line 3253
    :cond_20
    const/16 v1, 0x88

    if-ne v0, v1, :cond_27

    .line 3259
    :try_start_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v0, v0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get3(Lcom/android/providers/settings/SettingsProvider;)Landroid/content/pm/IPackageManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/pm/IPackageManager;->isUpgrade()Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 3265
    if-eqz v0, :cond_26

    .line 3267
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    .line 3268
    const-string/jumbo v1, "android_id"

    .line 3267
    invoke-virtual {v0, v8, p1, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingLocked(IILjava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    .line 3269
    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-nez v1, :cond_21

    .line 3270
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_23

    .line 3271
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Legacy ssaid not accessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3219
    :cond_22
    const-string/jumbo v2, "0"

    goto/16 :goto_5

    .line 3260
    :catch_0
    move-exception v0

    .line 3261
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Package manager not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3273
    :cond_23
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 3278
    :try_start_1
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v0, v0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->-get3(Lcom/android/providers/settings/SettingsProvider;)Landroid/content/pm/IPackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Landroid/content/pm/IPackageManager;->getInstalledPackages(II)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    .line 3283
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSsaidSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3284
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_24
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/content/pm/PackageInfo;

    .line 3286
    iget-object v1, v5, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 3287
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v7

    .line 3289
    invoke-virtual {v7}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v8

    if-nez v8, :cond_25

    invoke-virtual {v7}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_24

    .line 3292
    :cond_25
    iget-object v5, v5, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 3291
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    goto :goto_6

    .line 3279
    :catch_1
    move-exception v0

    .line 3280
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Package manager not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3297
    :cond_26
    const/16 v0, 0x89

    .line 3299
    :cond_27
    const/16 v1, 0x89

    if-ne v0, v1, :cond_29

    .line 3303
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3304
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-static {v1}, Lcom/android/providers/settings/SettingsProvider;->-get5(Lcom/android/providers/settings/SettingsProvider;)Landroid/os/UserManager;

    move-result-object v1

    .line 3305
    const-string/jumbo v2, "no_install_unknown_sources"

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 3304
    invoke-virtual {v1, v2, v5}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 3307
    const-string/jumbo v1, "install_non_market_apps"

    .line 3306
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 3307
    const-string/jumbo v2, "0"

    .line 3306
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3304
    if-eqz v1, :cond_28

    .line 3309
    const-string/jumbo v1, "install_non_market_apps"

    .line 3310
    const-string/jumbo v2, "1"

    const-string/jumbo v5, "android"

    .line 3309
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3314
    const-string/jumbo v1, "unknown_sources_default_reversed"

    const-string/jumbo v2, "1"

    .line 3315
    const-string/jumbo v5, "android"

    .line 3313
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3317
    :cond_28
    const/16 v0, 0x8a

    .line 3320
    :cond_29
    const/16 v1, 0x8a

    if-ne v0, v1, :cond_2a

    .line 3322
    const/16 v0, 0x8b

    .line 3325
    :cond_2a
    const/16 v1, 0x8b

    if-ne v0, v1, :cond_2b

    .line 3329
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3330
    const-string/jumbo v1, "speak_password"

    .line 3331
    const-string/jumbo v2, "1"

    const-string/jumbo v5, "android"

    .line 3330
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->updateSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3332
    const/16 v0, 0x8c

    .line 3335
    :cond_2b
    const/16 v1, 0x8c

    if-ne v0, v1, :cond_2c

    .line 3337
    const/16 v0, 0x8d

    .line 3340
    :cond_2c
    const/16 v1, 0x8d

    if-ne v0, v1, :cond_2d

    .line 3346
    const/16 v0, 0x8e

    .line 3349
    :cond_2d
    const/16 v1, 0x8e

    if-ne v0, v1, :cond_2f

    .line 3351
    if-nez p1, :cond_2e

    .line 3352
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3354
    const-string/jumbo v1, "wifi_wakeup_enabled"

    .line 3353
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3355
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 3357
    const-string/jumbo v1, "wifi_wakeup_enabled"

    .line 3358
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3359
    const v5, 0x7f040017

    .line 3358
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 3359
    const-string/jumbo v2, "1"

    .line 3360
    :goto_7
    const-string/jumbo v5, "android"

    .line 3356
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3364
    :cond_2e
    const/16 v0, 0x8f

    .line 3367
    :cond_2f
    const/16 v1, 0x8f

    if-ne v0, v1, :cond_31

    .line 3369
    invoke-direct {p0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3371
    const-string/jumbo v1, "autofill_service"

    .line 3370
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3372
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 3373
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3374
    const v2, 0x1040118

    .line 3373
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 3375
    if-eqz v2, :cond_30

    .line 3376
    const-string/jumbo v1, "SettingsProvider"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "Setting ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "] as Autofill Service "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 3377
    const-string/jumbo v6, "for user "

    .line 3376
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3378
    const-string/jumbo v1, "autofill_service"

    .line 3379
    const-string/jumbo v5, "android"

    .line 3378
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3383
    :cond_30
    const/16 v0, 0x90

    .line 3386
    :cond_31
    const/16 v1, 0x90

    if-ne v0, v1, :cond_32

    .line 3388
    const/16 v0, 0x91

    .line 3391
    :cond_32
    const/16 v1, 0x91

    if-ne v0, v1, :cond_34

    .line 3399
    if-nez p1, :cond_33

    .line 3400
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3401
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    invoke-static {v1, v0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->-wrap0(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/SettingsState;I)V

    .line 3402
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 3405
    :cond_33
    iget v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSecureSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3406
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    invoke-static {v1, v0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->-wrap0(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/SettingsState;I)V

    .line 3407
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 3409
    iget v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-direct {p0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getSystemSettingsLocked(I)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3410
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    invoke-static {v1, v0, p1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->-wrap0(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/SettingsState;I)V

    .line 3411
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState;->persistSyncLocked()V

    .line 3413
    const/16 v0, 0x92

    .line 3416
    :cond_34
    const/16 v1, 0x92

    if-ne v0, v1, :cond_36

    .line 3418
    if-nez p1, :cond_35

    .line 3419
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3421
    const-string/jumbo v1, "wifi_wakeup_available"

    .line 3420
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3422
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_35

    .line 3423
    iget-object v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v1, v1, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 3424
    const v2, 0x10e00c7

    .line 3423
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 3426
    const-string/jumbo v1, "wifi_wakeup_available"

    .line 3427
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 3428
    const-string/jumbo v5, "android"

    .line 3425
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3432
    :cond_35
    const/16 v0, 0x93

    .line 3435
    :cond_36
    const/16 v1, 0x93

    if-ne v0, v1, :cond_38

    .line 3437
    if-nez p1, :cond_37

    .line 3438
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 3440
    const-string/jumbo v1, "default_restrict_background_data"

    .line 3439
    invoke-virtual {v0, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    .line 3441
    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 3443
    const-string/jumbo v1, "default_restrict_background_data"

    .line 3444
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v2, v2, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v2}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 3445
    const v5, 0x7f040033

    .line 3444
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 3445
    const-string/jumbo v2, "1"

    .line 3446
    :goto_8
    const-string/jumbo v5, "android"

    .line 3442
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 3449
    :cond_37
    const/16 v0, 0x94

    .line 3454
    :cond_38
    if-eq v0, p3, :cond_39

    .line 3455
    const-string/jumbo v1, "SettingsProvider"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "warning: upgrading settings database to version "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3456
    const-string/jumbo v3, " left it at "

    .line 3455
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3458
    const-string/jumbo v3, " instead; this is probably a bug. Did you update SETTINGS_VERSION?"

    .line 3455
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3459
    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    .line 3455
    invoke-static {v1, v2, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3466
    :cond_39
    return v0

    .line 3359
    :cond_3a
    const-string/jumbo v2, "0"

    goto/16 :goto_7

    .line 3445
    :cond_3b
    const-string/jumbo v2, "0"

    goto :goto_8

    :cond_3c
    move v0, p2

    goto/16 :goto_0
.end method


# virtual methods
.method public upgradeIfNeededLocked()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v4, 0x1

    const/16 v8, 0x94

    .line 2902
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    .line 2903
    iget v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    const/4 v2, 0x2

    .line 2902
    invoke-virtual {v0, v2, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v6

    .line 2906
    invoke-virtual {v6}, Lcom/android/providers/settings/SettingsState;->getVersionLocked()I

    move-result v0

    .line 2910
    if-ne v0, v8, :cond_0

    .line 2911
    return-void

    .line 2915
    :cond_0
    iget v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-direct {p0, v1, v0, v8}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->onUpgradeLocked(III)I

    move-result v1

    .line 2918
    if-eq v1, v8, :cond_1

    .line 2920
    iget-object v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget v3, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-virtual {v2, v3, v4}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->removeUserStateLocked(IZ)V

    .line 2923
    new-instance v2, Lcom/android/providers/settings/DatabaseHelper;

    iget-object v3, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget-object v3, v3, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->this$0:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v3}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v5, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-direct {v2, v3, v5}, Lcom/android/providers/settings/DatabaseHelper;-><init>(Landroid/content/Context;I)V

    .line 2924
    invoke-virtual {v2}, Lcom/android/providers/settings/DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 2925
    invoke-virtual {v2, v3, v8, v1, v0}, Lcom/android/providers/settings/DatabaseHelper;->recreateDatabase(Landroid/database/sqlite/SQLiteDatabase;III)V

    .line 2928
    iget-object v5, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    iget v7, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-static {v5, v2, v3, v7}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->-wrap1(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Lcom/android/providers/settings/DatabaseHelper;Landroid/database/sqlite/SQLiteDatabase;I)V

    .line 2931
    iget v2, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    invoke-direct {p0, v2, v0, v8}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->onUpgradeLocked(III)I

    .line 2934
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Settings rebuilt! Current version: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2935
    const-string/jumbo v1, " while expected: "

    .line 2934
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2936
    invoke-direct {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->getGlobalSettingsLocked()Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2937
    const-string/jumbo v1, "database_downgrade_reason"

    .line 2938
    const-string/jumbo v5, "android"

    const/4 v3, 0x0

    .line 2936
    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 2942
    :cond_1
    iget v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    if-nez v0, :cond_2

    .line 2943
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    .line 2944
    iget v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    .line 2943
    invoke-virtual {v0, v9, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2945
    invoke-virtual {v0, v8}, Lcom/android/providers/settings/SettingsState;->setVersionLocked(I)V

    .line 2949
    :cond_2
    invoke-virtual {v6, v8}, Lcom/android/providers/settings/SettingsState;->setVersionLocked(I)V

    .line 2952
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->this$1:Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;

    .line 2953
    iget v1, p0, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry$UpgradeController;->mUserId:I

    .line 2952
    invoke-virtual {v0, v4, v1}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 2954
    invoke-virtual {v0, v8}, Lcom/android/providers/settings/SettingsState;->setVersionLocked(I)V

    .line 2955
    return-void
.end method
