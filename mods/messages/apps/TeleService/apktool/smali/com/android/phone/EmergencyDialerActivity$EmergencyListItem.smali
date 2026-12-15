.class Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EmergencyDialerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EmergencyListItem"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;
    }
.end annotation


# instance fields
.field public itemView:Landroid/view/View;

.field public name:Ljava/lang/String;

.field public number:Ljava/lang/String;

.field public type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 471
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 472
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->name:Ljava/lang/String;

    .line 473
    iput-object p2, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    .line 474
    iput-object p3, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    .line 475
    iput-object p4, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->itemView:Landroid/view/View;

    .line 476
    return-void
.end method
