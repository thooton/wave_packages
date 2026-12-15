.class Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;
.super Ljava/lang/Object;
.source "TelephonyConnectionService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/services/telephony/TelephonyConnectionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SlotStatus"
.end annotation


# instance fields
.field public capabilities:I

.field public isLocked:Z

.field public slotId:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    .prologue
    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->isLocked:Z

    .line 151
    iput p1, p0, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->slotId:I

    .line 152
    iput p2, p0, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;->capabilities:I

    .line 153
    return-void
.end method
