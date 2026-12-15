.class Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;
.super Landroid/content/AsyncQueryHandler;
.source "EditFdnContactScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/settings/fdn/EditFdnContactScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;


# direct methods
.method public constructor <init>(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Landroid/content/ContentResolver;)V
    .locals 0

    .prologue
    .line 458
    iput-object p1, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    .line 459
    invoke-direct {p0, p2}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    .line 460
    return-void
.end method


# virtual methods
.method protected onDeleteComplete(ILjava/lang/Object;I)V
    .locals 0

    .prologue
    .line 482
    return-void
.end method

.method protected onInsertComplete(ILjava/lang/Object;Landroid/net/Uri;)V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 469
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Z)V

    .line 470
    iget-object v2, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    if-eqz p3, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v2, v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;ZZ)V

    .line 471
    return-void

    :cond_0
    move v0, v1

    .line 470
    goto :goto_0
.end method

.method protected onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .locals 0

    .prologue
    .line 464
    return-void
.end method

.method protected onUpdateComplete(ILjava/lang/Object;I)V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 476
    iget-object v0, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-static {v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap3(Lcom/android/phone/settings/fdn/EditFdnContactScreen;Z)V

    .line 477
    iget-object v2, p0, Lcom/android/phone/settings/fdn/EditFdnContactScreen$QueryHandler;->this$0:Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    if-lez p3, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v2, v0, v1}, Lcom/android/phone/settings/fdn/EditFdnContactScreen;->-wrap4(Lcom/android/phone/settings/fdn/EditFdnContactScreen;ZZ)V

    .line 478
    return-void

    :cond_0
    move v0, v1

    .line 477
    goto :goto_0
.end method
