.class Lcom/android/phone/MobileDataPreference$1;
.super Lcom/android/phone/MobileDataPreference$DataStateListener;
.source "MobileDataPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/MobileDataPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/MobileDataPreference;


# direct methods
.method constructor <init>(Lcom/android/phone/MobileDataPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/MobileDataPreference$1;->this$0:Lcom/android/phone/MobileDataPreference;

    .line 240
    invoke-direct {p0}, Lcom/android/phone/MobileDataPreference$DataStateListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    .prologue
    .line 243
    iget-object v0, p0, Lcom/android/phone/MobileDataPreference$1;->this$0:Lcom/android/phone/MobileDataPreference;

    invoke-static {v0}, Lcom/android/phone/MobileDataPreference;->-wrap0(Lcom/android/phone/MobileDataPreference;)V

    .line 244
    return-void
.end method
