.class final enum Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;
.super Ljava/lang/Enum;
.source "SettingsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsService$MyShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "CommandVerb"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum PUT:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

.field public static final enum UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 102
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "UNSPECIFIED"

    invoke-direct {v0, v1, v3}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 103
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "GET"

    invoke-direct {v0, v1, v4}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 104
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "PUT"

    invoke-direct {v0, v1, v5}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->PUT:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 105
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "DELETE"

    invoke-direct {v0, v1, v6}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 106
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "LIST"

    invoke-direct {v0, v1, v7}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 107
    new-instance v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const-string/jumbo v1, "RESET"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 101
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    aput-object v1, v0, v4

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->PUT:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    aput-object v1, v0, v5

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    aput-object v1, v0, v6

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    aput-object v1, v0, v7

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->$VALUES:[Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;
    .locals 1

    .prologue
    .line 101
    const-class v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    return-object v0
.end method

.method public static values()[Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;
    .locals 1

    .prologue
    .line 101
    sget-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->$VALUES:[Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    return-object v0
.end method
