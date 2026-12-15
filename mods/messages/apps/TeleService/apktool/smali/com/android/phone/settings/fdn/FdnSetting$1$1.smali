.class Lcom/android/phone/settings/fdn/FdnSetting$1$1;
.super Ljava/lang/Object;
.source "FdnSetting.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/settings/fdn/FdnSetting$1;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/settings/fdn/FdnSetting$1;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/FdnSetting$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/FdnSetting$1$1;->this$1:Lcom/android/phone/settings/fdn/FdnSetting$1;

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 305
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting$1$1;->this$1:Lcom/android/phone/settings/fdn/FdnSetting$1;

    iget-object v0, v0, Lcom/android/phone/settings/fdn/FdnSetting$1;->this$0:Lcom/android/phone/settings/fdn/FdnSetting;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/FdnSetting;->-wrap4(Lcom/android/phone/settings/fdn/FdnSetting;)V

    .line 306
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnSetting$1$1;->this$1:Lcom/android/phone/settings/fdn/FdnSetting$1;

    iget-object v0, v0, Lcom/android/phone/settings/fdn/FdnSetting$1;->this$0:Lcom/android/phone/settings/fdn/FdnSetting;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/android/phone/settings/fdn/FdnSetting;->-wrap2(Lcom/android/phone/settings/fdn/FdnSetting;IZ)V

    .line 307
    return-void
.end method
