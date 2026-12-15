.class Lcom/android/settingslib/graph/BluetoothDeviceLayerDrawable$BatteryMeterDrawable;
.super Lcom/android/settingslib/graph/BatteryMeterDrawableBase;
.source "BluetoothDeviceLayerDrawable.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation


# instance fields
.field private final mAspectRatio:F

.field mFrameColor:I
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation
.end field


# virtual methods
.method protected getAspectRatio()F
    .locals 1

    .prologue
    .line 128
    iget v0, p0, Lcom/android/settingslib/graph/BluetoothDeviceLayerDrawable$BatteryMeterDrawable;->mAspectRatio:F

    return v0
.end method

.method protected getRadiusRatio()F
    .locals 1

    .prologue
    .line 134
    const/4 v0, 0x0

    return v0
.end method
