.class Lcom/android/providers/settings/SettingsState$HistoricalOperation;
.super Ljava/lang/Object;
.source "SettingsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HistoricalOperation"
.end annotation


# instance fields
.field final mOperation:Ljava/lang/String;

.field final mSetting:Lcom/android/providers/settings/SettingsState$Setting;

.field final mTimestamp:J

.field final synthetic this$0:Lcom/android/providers/settings/SettingsState;


# direct methods
.method public constructor <init>(Lcom/android/providers/settings/SettingsState;JLjava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V
    .locals 0

    .prologue
    .line 820
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 822
    iput-wide p2, p0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mTimestamp:J

    .line 823
    iput-object p4, p0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mOperation:Ljava/lang/String;

    .line 824
    iput-object p5, p0, Lcom/android/providers/settings/SettingsState$HistoricalOperation;->mSetting:Lcom/android/providers/settings/SettingsState$Setting;

    .line 825
    return-void
.end method
