.class Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;
.super Ljava/lang/Object;
.source "WifiTracker.java"

# interfaces
.implements Lcom/android/settingslib/wifi/AccessPoint$AccessPointListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settingslib/wifi/WifiTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AccessPointListenerAdapter"
.end annotation


# instance fields
.field final mPendingNotifications:Landroid/util/SparseIntArray;


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 1050
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1054
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;->mPendingNotifications:Landroid/util/SparseIntArray;

    .line 1050
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccessPointChanged(Lcom/android/settingslib/wifi/AccessPoint;)V
    .locals 3

    .prologue
    .line 1058
    iget-object v0, p0, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;->mPendingNotifications:Landroid/util/SparseIntArray;

    iget v1, p1, Lcom/android/settingslib/wifi/AccessPoint;->mId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 1059
    iget-object v1, p0, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;->mPendingNotifications:Landroid/util/SparseIntArray;

    iget v2, p1, Lcom/android/settingslib/wifi/AccessPoint;->mId:I

    or-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 1060
    return-void
.end method

.method public onLevelChanged(Lcom/android/settingslib/wifi/AccessPoint;)V
    .locals 3

    .prologue
    .line 1064
    iget-object v0, p0, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;->mPendingNotifications:Landroid/util/SparseIntArray;

    iget v1, p1, Lcom/android/settingslib/wifi/AccessPoint;->mId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 1065
    iget-object v1, p0, Lcom/android/settingslib/wifi/WifiTracker$AccessPointListenerAdapter;->mPendingNotifications:Landroid/util/SparseIntArray;

    iget v2, p1, Lcom/android/settingslib/wifi/AccessPoint;->mId:I

    or-int/lit8 v0, v0, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 1066
    return-void
.end method
