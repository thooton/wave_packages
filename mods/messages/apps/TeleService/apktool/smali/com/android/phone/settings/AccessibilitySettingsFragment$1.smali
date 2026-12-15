.class Lcom/android/phone/settings/AccessibilitySettingsFragment$1;
.super Landroid/telephony/PhoneStateListener;
.source "AccessibilitySettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/AccessibilitySettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/AccessibilitySettingsFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;->this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;

    .line 48
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 58
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;->this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;

    invoke-virtual {v2}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    const-string/jumbo v3, "button_tty_mode_key"

    invoke-virtual {v2, v3}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    .line 59
    if-eqz v3, :cond_2

    .line 60
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;->this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;

    invoke-static {v2}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->-get0(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 61
    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;->this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;

    invoke-static {v2}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->-wrap0(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Z

    move-result v2

    .line 62
    :goto_0
    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/phone/settings/AccessibilitySettingsFragment$1;->this$0:Lcom/android/phone/settings/AccessibilitySettingsFragment;

    invoke-static {v2}, Lcom/android/phone/settings/AccessibilitySettingsFragment;->-wrap1(Lcom/android/phone/settings/AccessibilitySettingsFragment;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_1

    .line 63
    :cond_0
    if-nez p1, :cond_4

    .line 62
    :cond_1
    :goto_1
    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 65
    :cond_2
    return-void

    :cond_3
    move v2, v1

    .line 60
    goto :goto_0

    :cond_4
    move v0, v1

    .line 63
    goto :goto_1
.end method
