.class public Lorg/codeaurora/ims/QtiVideoCallDataUsage;
.super Ljava/lang/Object;
.source "QtiVideoCallDataUsage.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/codeaurora/ims/QtiVideoCallDataUsage$1;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lorg/codeaurora/ims/QtiVideoCallDataUsage;",
            ">;"
        }
    .end annotation
.end field

.field private static final TEXT:[Ljava/lang/String;


# instance fields
.field private mDataUsage:[J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 46
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string/jumbo v1, "LteDataUsage = "

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string/jumbo v1, " WlanDataUsage = "

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->TEXT:[Ljava/lang/String;

    .line 90
    new-instance v0, Lorg/codeaurora/ims/QtiVideoCallDataUsage$1;

    invoke-direct {v0}, Lorg/codeaurora/ims/QtiVideoCallDataUsage$1;-><init>()V

    .line 89
    sput-object v0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 40
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-virtual {p0, p1}, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->readFromParcel(Landroid/os/Parcel;)V

    .line 57
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .prologue
    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .prologue
    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v0

    iput-object v0, p0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->mDataUsage:[J

    .line 82
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 104
    iget-object v0, p0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->mDataUsage:[J

    if-eqz v0, :cond_1

    .line 105
    const-string/jumbo v1, ""

    .line 106
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->mDataUsage:[J

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 107
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->TEXT:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->mDataUsage:[J

    aget-wide v2, v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 106
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 109
    :cond_0
    return-object v1

    .line 111
    :cond_1
    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lorg/codeaurora/ims/QtiVideoCallDataUsage;->mDataUsage:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 78
    return-void
.end method
