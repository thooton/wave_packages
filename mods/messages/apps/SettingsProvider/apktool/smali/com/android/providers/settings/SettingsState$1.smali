.class Lcom/android/providers/settings/SettingsState$1;
.super Lcom/android/providers/settings/SettingsState$Setting;
.source "SettingsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/providers/settings/SettingsState;


# direct methods
.method constructor <init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .prologue
    .line 1
    iput-object p2, p0, Lcom/android/providers/settings/SettingsState$1;->this$0:Lcom/android/providers/settings/SettingsState;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move-object v5, p6

    move-object v6, p7

    .line 167
    invoke-direct/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 1
    return-void
.end method


# virtual methods
.method public isNull()Z
    .locals 1

    .prologue
    .line 170
    const/4 v0, 0x1

    return v0
.end method
