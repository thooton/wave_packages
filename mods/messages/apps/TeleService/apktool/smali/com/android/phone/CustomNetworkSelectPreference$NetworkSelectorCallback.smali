.class public interface abstract Lcom/android/phone/CustomNetworkSelectPreference$NetworkSelectorCallback;
.super Ljava/lang/Object;
.source "CustomNetworkSelectPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/CustomNetworkSelectPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NetworkSelectorCallback"
.end annotation


# virtual methods
.method public abstract onManualNetworkSelectDialogCancelled()V
.end method

.method public abstract onManualNetworkSelectDialogShown()V
.end method

.method public abstract onNetworkQueryDone(Z)V
.end method

.method public abstract setManualNetworkSelectionStarted()V
.end method
