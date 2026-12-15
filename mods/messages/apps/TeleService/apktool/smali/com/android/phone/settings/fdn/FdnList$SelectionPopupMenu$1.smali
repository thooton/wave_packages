.class Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;
.super Ljava/lang/Object;
.source "FdnList.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 67
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 68
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    iget-object v0, v0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->-get0(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/FdnList;->-wrap2(Lcom/android/phone/settings/fdn/FdnList;I)V

    .line 74
    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 69
    :cond_1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 70
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    iget-object v0, v0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->-get0(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/FdnList;->-wrap0(Lcom/android/phone/settings/fdn/FdnList;I)V

    goto :goto_0

    .line 71
    :cond_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 72
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    iget-object v0, v0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;->this$1:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->-get0(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/FdnList;->-wrap1(Lcom/android/phone/settings/fdn/FdnList;I)V

    goto :goto_0
.end method
