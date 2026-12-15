.class Lcom/android/providers/settings/SettingsProvider$3;
.super Lcom/android/providers/settings/SettingsState$Setting;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/providers/settings/SettingsProvider;->mascaradeSsaidSetting(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)Lcom/android/providers/settings/SettingsState$Setting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/providers/settings/SettingsProvider;


# direct methods
.method constructor <init>(Lcom/android/providers/settings/SettingsProvider;Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/providers/settings/SettingsProvider$3;->this$0:Lcom/android/providers/settings/SettingsProvider;

    .line 1177
    invoke-direct {p0, p2, p3}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V

    .line 1
    return-void
.end method


# virtual methods
.method public getKey()I
    .locals 2

    .prologue
    .line 1180
    invoke-super {p0}, Lcom/android/providers/settings/SettingsState$Setting;->getKey()I

    move-result v0

    invoke-static {v0}, Lcom/android/providers/settings/SettingsProvider;->getUserIdFromKey(I)I

    move-result v0

    .line 1181
    const/4 v1, 0x2

    invoke-static {v1, v0}, Lcom/android/providers/settings/SettingsProvider;->makeKey(II)I

    move-result v0

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1186
    const-string/jumbo v0, "android_id"

    return-object v0
.end method
