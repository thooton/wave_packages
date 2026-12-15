.class Lcom/android/phone/settings/fdn/EditFdnContactScreen$3;
.super Ljava/lang/Object;
.source "EditFdnContactScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/settings/fdn/EditFdnContactScreen;->handleResult(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$3;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 413
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$3;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->finish()V

    .line 414
    return-void
.end method
