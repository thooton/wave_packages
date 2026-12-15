.class final enum Lcom/android/phone/MobileNetworkSettings$TabState;
.super Ljava/lang/Enum;
.source "MobileNetworkSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileNetworkSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "TabState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/android/phone/MobileNetworkSettings$TabState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/phone/MobileNetworkSettings$TabState;

.field public static final enum DO_NOTHING:Lcom/android/phone/MobileNetworkSettings$TabState;

.field public static final enum NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

.field public static final enum UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 99
    new-instance v0, Lcom/android/phone/MobileNetworkSettings$TabState;

    const-string/jumbo v1, "NO_TABS"

    invoke-direct {v0, v1, v2}, Lcom/android/phone/MobileNetworkSettings$TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

    new-instance v0, Lcom/android/phone/MobileNetworkSettings$TabState;

    const-string/jumbo v1, "UPDATE"

    invoke-direct {v0, v1, v3}, Lcom/android/phone/MobileNetworkSettings$TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;

    new-instance v0, Lcom/android/phone/MobileNetworkSettings$TabState;

    const-string/jumbo v1, "DO_NOTHING"

    invoke-direct {v0, v1, v4}, Lcom/android/phone/MobileNetworkSettings$TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->DO_NOTHING:Lcom/android/phone/MobileNetworkSettings$TabState;

    .line 98
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/android/phone/MobileNetworkSettings$TabState;

    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->NO_TABS:Lcom/android/phone/MobileNetworkSettings$TabState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->UPDATE:Lcom/android/phone/MobileNetworkSettings$TabState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/phone/MobileNetworkSettings$TabState;->DO_NOTHING:Lcom/android/phone/MobileNetworkSettings$TabState;

    aput-object v1, v0, v4

    sput-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->$VALUES:[Lcom/android/phone/MobileNetworkSettings$TabState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 98
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/phone/MobileNetworkSettings$TabState;
    .locals 1

    .prologue
    .line 98
    const-class v0, Lcom/android/phone/MobileNetworkSettings$TabState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/phone/MobileNetworkSettings$TabState;

    return-object v0
.end method

.method public static values()[Lcom/android/phone/MobileNetworkSettings$TabState;
    .locals 1

    .prologue
    .line 98
    sget-object v0, Lcom/android/phone/MobileNetworkSettings$TabState;->$VALUES:[Lcom/android/phone/MobileNetworkSettings$TabState;

    return-object v0
.end method
