.class Lcom/android/phone/NetworkSelectListPreference$SavedState;
.super Landroid/preference/Preference$BaseSavedState;
.source "NetworkSelectListPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/NetworkSelectListPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SavedState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/NetworkSelectListPreference$SavedState$1;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/android/phone/NetworkSelectListPreference$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field mDialogListEntries:[Ljava/lang/CharSequence;

.field mDialogListEntryValues:[Ljava/lang/CharSequence;

.field mOperatorInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/internal/telephony/OperatorInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 511
    new-instance v0, Lcom/android/phone/NetworkSelectListPreference$SavedState$1;

    invoke-direct {v0}, Lcom/android/phone/NetworkSelectListPreference$SavedState$1;-><init>()V

    .line 510
    sput-object v0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 485
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .prologue
    .line 491
    invoke-direct {p0, p1}, Landroid/preference/Preference$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 492
    const-class v0, Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 493
    invoke-virtual {p1}, Landroid/os/Parcel;->readCharSequenceArray()[Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntries:[Ljava/lang/CharSequence;

    .line 494
    invoke-virtual {p1}, Landroid/os/Parcel;->readCharSequenceArray()[Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntryValues:[Ljava/lang/CharSequence;

    .line 495
    iget-object v1, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    invoke-virtual {p1, v1, v0}, Landroid/os/Parcel;->readParcelableList(Ljava/util/List;Ljava/lang/ClassLoader;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    .line 496
    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .prologue
    .line 507
    invoke-direct {p0, p1}, Landroid/preference/Preference$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    .line 508
    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .prologue
    .line 500
    invoke-super {p0, p1, p2}, Landroid/preference/Preference$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 501
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntries:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeCharSequenceArray([Ljava/lang/CharSequence;)V

    .line 502
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mDialogListEntryValues:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeCharSequenceArray([Ljava/lang/CharSequence;)V

    .line 503
    iget-object v0, p0, Lcom/android/phone/NetworkSelectListPreference$SavedState;->mOperatorInfoList:Ljava/util/List;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelableList(Ljava/util/List;I)V

    .line 504
    return-void
.end method
