.class Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;
.super Landroid/widget/PopupMenu;
.source "FdnList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/FdnList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelectionPopupMenu"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;
    }
.end annotation


# instance fields
.field private mMenuItemListener:Landroid/widget/PopupMenu$OnMenuItemClickListener;

.field private final position:I

.field final synthetic this$0:Lcom/android/phone/settings/fdn/FdnList;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)I
    .locals 1

    iget v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->position:I

    return v0
.end method

.method public constructor <init>(Lcom/android/phone/settings/fdn/FdnList;Landroid/content/Context;Landroid/view/View;I)V
    .locals 1

    .prologue
    .line 80
    iput-object p1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    .line 81
    const/4 v0, 0x5

    invoke-direct {p0, p2, p3, v0}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    .line 63
    new-instance v0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu$1;-><init>(Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->mMenuItemListener:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    .line 82
    iput p4, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->position:I

    .line 83
    invoke-static {p1, p4}, Lcom/android/phone/settings/fdn/FdnList;->-set0(Lcom/android/phone/settings/fdn/FdnList;I)I

    .line 84
    return-void
.end method


# virtual methods
.method public showPopUp()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 87
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    const v2, 0x7f0b041c

    invoke-virtual {v1, v2}, Lcom/android/phone/settings/fdn/FdnList;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v0, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 88
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    const v2, 0x7f0b041d

    invoke-virtual {v1, v2}, Lcom/android/phone/settings/fdn/FdnList;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {v0, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 89
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    invoke-static {v0}, Lcom/android/phone/settings/fdn/FdnList;->-get1(Lcom/android/phone/settings/fdn/FdnList;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->this$0:Lcom/android/phone/settings/fdn/FdnList;

    const v2, 0x7f0b041e

    invoke-virtual {v1, v2}, Lcom/android/phone/settings/fdn/FdnList;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v0, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->mMenuItemListener:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 93
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->show()V

    .line 94
    return-void
.end method
