.class Lcom/android/phone/settings/fdn/FdnList$1;
.super Ljava/lang/Object;
.source "FdnList.java"

# interfaces
.implements Lcom/android/phone/ADNList$DbQueryComplete;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/FdnList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/fdn/FdnList;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/FdnList;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/FdnList$1;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCursorLoaded()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, -0x1

    .line 52
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$1;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/FdnList;->-get2(Lcom/android/phone/settings/fdn/FdnList;)I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 53
    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$1;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/FdnList;->-get0(Lcom/android/phone/settings/fdn/FdnList;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 55
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$1;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    invoke-static {v0, v2}, Lcom/android/phone/settings/fdn/FdnList;->-set0(Lcom/android/phone/settings/fdn/FdnList;I)I

    .line 59
    :goto_0
    return-void

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$1;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/FdnList;->-set0(Lcom/android/phone/settings/fdn/FdnList;I)I

    goto :goto_0
.end method
