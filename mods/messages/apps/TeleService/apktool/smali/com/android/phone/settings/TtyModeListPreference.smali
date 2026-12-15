.class public Lcom/android/phone/settings/TtyModeListPreference;
.super Landroid/preference/ListPreference;
.source "TtyModeListPreference.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 34
    const-class v0, Lcom/android/phone/settings/TtyModeListPreference;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/TtyModeListPreference;->LOG_TAG:Ljava/lang/String;

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0, p1, p2}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    return-void
.end method

.method private updatePreferredTtyModeSummary(I)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 89
    invoke-virtual {p0}, Lcom/android/phone/settings/TtyModeListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07006a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 90
    packed-switch p1, :pswitch_data_0

    .line 98
    invoke-virtual {p0, v2}, Lcom/android/phone/settings/TtyModeListPreference;->setEnabled(Z)V

    .line 99
    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/TtyModeListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 102
    :goto_0
    return-void

    .line 95
    :pswitch_0
    aget-object v0, v0, p1

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/TtyModeListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 90
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public init()V
    .locals 3

    .prologue
    .line 42
    invoke-virtual {p0, p0}, Lcom/android/phone/settings/TtyModeListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 44
    invoke-virtual {p0}, Lcom/android/phone/settings/TtyModeListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 45
    const-string/jumbo v1, "preferred_tty_mode"

    .line 46
    const/4 v2, 0x0

    .line 44
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 47
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/phone/settings/TtyModeListPreference;->setValue(Ljava/lang/String;)V

    .line 48
    invoke-direct {p0, v0}, Lcom/android/phone/settings/TtyModeListPreference;->updatePreferredTtyModeSummary(I)V

    .line 49
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 53
    if-ne p1, p0, :cond_0

    .line 54
    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 56
    invoke-virtual {p0}, Lcom/android/phone/settings/TtyModeListPreference;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 57
    const-string/jumbo v3, "preferred_tty_mode"

    .line 55
    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 62
    if-eq v0, v2, :cond_0

    .line 63
    packed-switch v0, :pswitch_data_0

    move v0, v1

    .line 77
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/phone/settings/TtyModeListPreference;->setValue(Ljava/lang/String;)V

    .line 78
    invoke-direct {p0, v0}, Lcom/android/phone/settings/TtyModeListPreference;->updatePreferredTtyModeSummary(I)V

    .line 80
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.telecom.action.TTY_PREFERRED_MODE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 81
    const-string/jumbo v2, "android.telecom.intent.extra.TTY_PREFERRED"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 82
    invoke-virtual {p0}, Lcom/android/phone/settings/TtyModeListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 85
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 69
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/phone/settings/TtyModeListPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 70
    const-string/jumbo v2, "preferred_tty_mode"

    .line 68
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    .line 63
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
