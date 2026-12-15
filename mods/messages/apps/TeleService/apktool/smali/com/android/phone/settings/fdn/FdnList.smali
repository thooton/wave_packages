.class public Lcom/android/phone/settings/fdn/FdnList;
.super Lcom/android/phone/ADNList;
.source "FdnList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/settings/fdn/FdnList$1;,
        Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;
    }
.end annotation


# static fields
.field private static final FDN_CONTENT_URI:Landroid/net/Uri;


# instance fields
.field private mDbQueryComplete:Lcom/android/phone/ADNList$DbQueryComplete;

.field private mFdnDialDirectlySupported:Z

.field private mPopup:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

.field private mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;


# direct methods
.method static synthetic -get0(Lcom/android/phone/settings/fdn/FdnList;)Landroid/database/Cursor;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/phone/settings/fdn/FdnList;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mFdnDialDirectlySupported:Z

    return v0
.end method

.method static synthetic -get2(Lcom/android/phone/settings/fdn/FdnList;)I
    .locals 1

    iget v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    return v0
.end method

.method static synthetic -set0(Lcom/android/phone/settings/fdn/FdnList;I)I
    .locals 0

    iput p1, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/phone/settings/fdn/FdnList;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/FdnList;->deleteSelected(I)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/phone/settings/fdn/FdnList;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/FdnList;->dialSelected(I)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/phone/settings/fdn/FdnList;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/settings/fdn/FdnList;->editSelected(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 105
    const-string/jumbo v0, "content://icc/fdn"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/phone/settings/fdn/FdnList;->FDN_CONTENT_URI:Landroid/net/Uri;

    .line 47
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 47
    invoke-direct {p0}, Lcom/android/phone/ADNList;-><init>()V

    .line 49
    new-instance v0, Lcom/android/phone/settings/fdn/FdnList$1;

    invoke-direct {v0, p0}, Lcom/android/phone/settings/fdn/FdnList$1;-><init>(Lcom/android/phone/settings/fdn/FdnList;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mDbQueryComplete:Lcom/android/phone/ADNList$DbQueryComplete;

    .line 109
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mFdnDialDirectlySupported:Z

    .line 47
    return-void
.end method

.method private addContact()V
    .locals 2

    .prologue
    .line 219
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v1, Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-virtual {v0, v1}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    .line 220
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->startActivity(Landroid/content/Intent;)V

    .line 221
    return-void
.end method

.method private deleteSelected()V
    .locals 1

    .prologue
    .line 250
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getSelectedItemPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->deleteSelected(I)V

    .line 251
    return-void
.end method

.method private deleteSelected(I)V
    .locals 4

    .prologue
    .line 254
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 255
    iput p1, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    .line 256
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 257
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 259
    iget-object v2, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v3, Lcom/android/phone/settings/fdn/DeleteFdnContactScreen;

    invoke-virtual {v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v2

    .line 260
    const-string/jumbo v3, "name"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 261
    const-string/jumbo v0, "number"

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    invoke-virtual {p0, v2}, Lcom/android/phone/settings/fdn/FdnList;->startActivity(Landroid/content/Intent;)V

    .line 264
    :cond_0
    return-void
.end method

.method private dialSelected()V
    .locals 1

    .prologue
    .line 267
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getSelectedItemPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->dialSelected(I)V

    .line 268
    return-void
.end method

.method private dialSelected(I)V
    .locals 3

    .prologue
    .line 271
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    iput p1, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    .line 273
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 274
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 275
    const-string/jumbo v1, "tel"

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 276
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.CALL_PRIVILEGED"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 277
    invoke-virtual {p0, v1}, Lcom/android/phone/settings/fdn/FdnList;->startActivity(Landroid/content/Intent;)V

    .line 280
    :cond_0
    return-void
.end method

.method private editSelected()V
    .locals 1

    .prologue
    .line 230
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getSelectedItemPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->editSelected(I)V

    .line 231
    return-void
.end method

.method private editSelected(I)V
    .locals 4

    .prologue
    .line 237
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    iput p1, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    .line 239
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 240
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList;->mCursor:Landroid/database/Cursor;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 242
    iget-object v2, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v3, Lcom/android/phone/settings/fdn/EditFdnContactScreen;

    invoke-virtual {v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v2

    .line 243
    const-string/jumbo v3, "name"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    const-string/jumbo v0, "number"

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 245
    invoke-virtual {p0, v2}, Lcom/android/phone/settings/fdn/FdnList;->startActivity(Landroid/content/Intent;)V

    .line 247
    :cond_0
    return-void
.end method

.method public static getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;
    .locals 2

    .prologue
    .line 286
    invoke-virtual {p0}, Lcom/android/phone/SubscriptionInfoHelper;->hasSubId()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "content://icc/fdn/subId/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/phone/SubscriptionInfoHelper;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 286
    :goto_0
    return-object v0

    .line 288
    :cond_0
    sget-object v0, Lcom/android/phone/settings/fdn/FdnList;->FDN_CONTENT_URI:Landroid/net/Uri;

    goto :goto_0
.end method

.method private getFdnDialDirectlySupported()Z
    .locals 2

    .prologue
    .line 298
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->hasSubId()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {v0}, Lcom/android/phone/SubscriptionInfoHelper;->getSubId()I

    move-result v0

    .line 302
    :goto_0
    invoke-static {}, Lcom/android/phone/PhoneGlobals;->getInstance()Lcom/android/phone/PhoneGlobals;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/phone/PhoneGlobals;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 303
    const-string/jumbo v1, "support_direct_fdn_dialing_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 300
    :cond_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    goto :goto_0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    .line 114
    invoke-super {p0, p1}, Lcom/android/phone/ADNList;->onCreate(Landroid/os/Bundle;)V

    .line 116
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 117
    if-eqz v0, :cond_0

    .line 119
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 122
    :cond_0
    new-instance v0, Lcom/android/phone/SubscriptionInfoHelper;

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/phone/SubscriptionInfoHelper;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 123
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    .line 124
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b0408

    .line 123
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/phone/SubscriptionInfoHelper;->setActionBarTitle(Landroid/app/ActionBar;Landroid/content/res/Resources;I)V

    .line 126
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mDbQueryComplete:Lcom/android/phone/ADNList$DbQueryComplete;

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->setDbListener(Lcom/android/phone/ADNList$DbQueryComplete;)V

    .line 127
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 152
    invoke-super {p0, p1}, Lcom/android/phone/ADNList;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    .line 154
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 157
    const v1, 0x7f0b041b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v3, v4, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    .line 158
    const v2, 0x1080033

    .line 157
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 159
    const v1, 0x7f0b041c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {p1, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    .line 160
    const v2, 0x108003e

    .line 159
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 161
    const v1, 0x7f0b041d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {p1, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    .line 162
    const v2, 0x108003c

    .line 161
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 163
    const v1, 0x7f0b041e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-interface {p1, v3, v1, v3, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 164
    return v4
.end method

.method public onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 1

    .prologue
    .line 213
    new-instance v0, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-direct {v0, p0, p0, p2, p3}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;-><init>(Lcom/android/phone/settings/fdn/FdnList;Landroid/content/Context;Landroid/view/View;I)V

    iput-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mPopup:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    .line 214
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mPopup:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->showPopUp()V

    .line 215
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 182
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 208
    invoke-super {p0, p1}, Lcom/android/phone/ADNList;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 184
    :sswitch_0
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    const-class v1, Lcom/android/phone/settings/fdn/FdnSetting;

    invoke-virtual {v0, v1}, Lcom/android/phone/SubscriptionInfoHelper;->getIntent(Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    .line 185
    const-string/jumbo v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 186
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 187
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/fdn/FdnList;->startActivity(Landroid/content/Intent;)V

    .line 188
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->finish()V

    .line 189
    return v2

    .line 192
    :sswitch_1
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnList;->addContact()V

    .line 193
    return v2

    .line 196
    :sswitch_2
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnList;->editSelected()V

    .line 197
    return v2

    .line 200
    :sswitch_3
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnList;->deleteSelected()V

    .line 201
    return v2

    .line 204
    :sswitch_4
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnList;->dialSelected()V

    .line 205
    return v2

    .line 182
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x2 -> :sswitch_2
        0x3 -> :sswitch_3
        0x4 -> :sswitch_4
        0x102002c -> :sswitch_0
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 169
    invoke-super {p0, p1}, Lcom/android/phone/ADNList;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 170
    iget v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mInitialSelection:I

    if-ltz v0, :cond_1

    move v0, v1

    .line 172
    :goto_0
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 173
    const/4 v3, 0x2

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 174
    const/4 v3, 0x3

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 175
    const/4 v3, 0x4

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Lcom/android/phone/settings/fdn/FdnList;->mFdnDialDirectlySupported:Z

    :cond_0
    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 177
    return v1

    :cond_1
    move v0, v2

    .line 170
    goto :goto_0
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 131
    invoke-super {p0}, Lcom/android/phone/ADNList;->onResume()V

    .line 132
    invoke-direct {p0}, Lcom/android/phone/settings/fdn/FdnList;->getFdnDialDirectlySupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mFdnDialDirectlySupported:Z

    .line 133
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 137
    invoke-super {p0}, Lcom/android/phone/ADNList;->onStop()V

    .line 138
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mPopup:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/android/phone/settings/fdn/FdnList;->mPopup:Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;

    invoke-virtual {v0}, Lcom/android/phone/settings/fdn/FdnList$SelectionPopupMenu;->dismiss()V

    .line 141
    :cond_0
    return-void
.end method

.method protected resolveIntent()Landroid/net/Uri;
    .locals 2

    .prologue
    .line 145
    invoke-virtual {p0}, Lcom/android/phone/settings/fdn/FdnList;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 146
    iget-object v1, p0, Lcom/android/phone/settings/fdn/FdnList;->mSubscriptionInfoHelper:Lcom/android/phone/SubscriptionInfoHelper;

    invoke-static {v1}, Lcom/android/phone/settings/fdn/FdnList;->getContentUri(Lcom/android/phone/SubscriptionInfoHelper;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 147
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
