.class public abstract Lcom/android/mms/ui/BaseAttachmentViewActivity;
.super Landroid/app/Activity;
.source "BaseAttachmentViewActivity.java"

# interfaces
.implements Lcom/android/mms/ui/multipleviews/IAttachmentSelection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/BaseAttachmentViewActivity$GetDataAsyncTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mNoSpace:Z


# instance fields
.field public mActualNumberOfSlides:I

.field private mCurrentMediaPosition:I

.field private mEditSlideShowMode:Z

.field public mMediaWithTextModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/model/MediaWithTextModel;",
            ">;"
        }
    .end annotation
.end field

.field public mNumberOfSlidesLoaded:I

.field private mPlayAllMode:Z

.field public mSelectedAttachmentContainer:Landroid/widget/LinearLayout;

.field private mSingleSlideMode:Z


# direct methods
.method static synthetic -get0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/BaseAttachmentViewActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->markAsReadIfNeed()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 71
    const-class v0, Lcom/android/mms/ui/BaseAttachmentViewActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    .line 75
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mNoSpace:Z

    .line 69
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 69
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 87
    iput-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mSingleSlideMode:Z

    .line 88
    iput-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mPlayAllMode:Z

    .line 89
    iput-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mEditSlideShowMode:Z

    .line 90
    iput v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mCurrentMediaPosition:I

    .line 69
    return-void
.end method

.method private getUniqueDestination(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .prologue
    .line 474
    new-instance v1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 476
    const/4 v0, 0x2

    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 477
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 476
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 479
    :cond_0
    return-object v1
.end method

.method private markAsReadIfNeed()V
    .locals 7

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 99
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 100
    const-string/jumbo v1, "unread"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 101
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    .line 102
    if-eqz v1, :cond_0

    .line 103
    new-instance v3, Landroid/content/ContentValues;

    const/4 v0, 0x2

    invoke-direct {v3, v0}, Landroid/content/ContentValues;-><init>(I)V

    .line 104
    const-string/jumbo v0, "seen"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 105
    const-string/jumbo v0, "read"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 106
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    move-object v0, p0

    move-object v5, v4

    invoke-static/range {v0 .. v5}, Lcom/google/android/mms/util/SqliteWrapper;->update(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 110
    const-wide/16 v0, -0x2

    .line 109
    invoke-static {p0, v0, v1, v6}, Lcom/android/mms/transaction/MessagingNotification;->blockingUpdateNewMessageIndicator(Landroid/content/Context;JZ)V

    .line 113
    :cond_0
    return-void
.end method

.method private overrideContainer(Lcom/android/mms/model/MediaWithTextModel;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const v4, 0x7f0f0157

    .line 127
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->isDestroyed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 128
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 130
    invoke-virtual {p1}, Lcom/android/mms/model/MediaWithTextModel;->getMediaModel()Lcom/android/mms/model/MediaModel;

    move-result-object v1

    .line 132
    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getTag()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 135
    invoke-static {p1}, Lcom/android/mms/ui/multipleviews/ImageViewFragment;->newInstance(Lcom/android/mms/model/MediaWithTextModel;)Lcom/android/mms/ui/multipleviews/ImageViewFragment;

    move-result-object v1

    .line 134
    invoke-virtual {v0, v4, v1, v5}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 165
    :cond_0
    :goto_0
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 167
    :cond_1
    return-void

    .line 132
    :cond_2
    const-string/jumbo v3, "img"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 140
    invoke-static {p1}, Lcom/android/mms/ui/multipleviews/ImageViewFragment;->newInstance(Lcom/android/mms/model/MediaWithTextModel;)Lcom/android/mms/ui/multipleviews/ImageViewFragment;

    move-result-object v1

    .line 139
    invoke-virtual {v0, v4, v1, v5}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    goto :goto_0

    .line 132
    :cond_3
    const-string/jumbo v3, "audio"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 145
    invoke-static {p1}, Lcom/android/mms/ui/multipleviews/AudioViewFragment;->newInstance(Lcom/android/mms/model/MediaWithTextModel;)Lcom/android/mms/ui/multipleviews/AudioViewFragment;

    move-result-object v1

    .line 144
    invoke-virtual {v0, v4, v1, v5}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    goto :goto_0

    .line 132
    :cond_4
    const-string/jumbo v3, "video"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 150
    invoke-static {p1}, Lcom/android/mms/ui/multipleviews/VideoViewFragment;->newInstance(Lcom/android/mms/model/MediaWithTextModel;)Lcom/android/mms/ui/multipleviews/VideoViewFragment;

    move-result-object v1

    .line 149
    invoke-virtual {v0, v4, v1, v5}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    goto :goto_0

    .line 132
    :cond_5
    const-string/jumbo v3, "ref"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 154
    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text/x-vCard"

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 155
    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 156
    const-string/jumbo v2, "text/x-vCalendar"

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 155
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 154
    if-eqz v1, :cond_0

    .line 158
    :cond_6
    invoke-static {p1}, Lcom/android/mms/ui/multipleviews/VcardVcalViewFragment;->newInstance(Lcom/android/mms/model/MediaWithTextModel;)Lcom/android/mms/ui/multipleviews/VcardVcalViewFragment;

    move-result-object v1

    .line 157
    invoke-virtual {v0, v4, v1, v5}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    goto :goto_0

    .line 163
    :cond_7
    sget-object v1, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "default attachment type case"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private saveAllAttachment()V
    .locals 1

    # FIX(sd-downloads): export the viewer's loaded models through the card grant.
    iget-object v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mMediaWithTextModelList:Ljava/util/List;

    invoke-static {p0, v0}, Lcom/android/mms/ui/WaveIMessageSave;->saveSlides(Landroid/app/Activity;Ljava/util/List;)V

    return-void
.end method

.method private saveAttachment()V
    .locals 2

    # FIX(sd-downloads): export the selected model through the card grant.
    iget-object v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mMediaWithTextModelList:Ljava/util/List;

    iget v1, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mCurrentMediaPosition:I

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/WaveIMessageSave;->saveSlide(Landroid/app/Activity;Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method public getIAttachmentSelection()Lcom/android/mms/ui/multipleviews/IAttachmentSelection;
    .locals 0

    .prologue
    .line 253
    return-object p0
.end method

.method public isEditSlideShowMode()Z
    .locals 1

    .prologue
    .line 491
    iget-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mEditSlideShowMode:Z

    return v0
.end method

.method public isPlayAllMode()Z
    .locals 1

    .prologue
    .line 257
    iget-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mPlayAllMode:Z

    return v0
.end method

.method public isSingleSlideMode()Z
    .locals 1

    .prologue
    .line 170
    iget-boolean v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mSingleSlideMode:Z

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .prologue
    .line 95
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 96
    return-void
.end method

.method public onDataUpdate(Lcom/android/mms/model/SlideModel;I)V
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 221
    invoke-virtual {p1}, Lcom/android/mms/model/SlideModel;->getText()Lcom/android/mms/model/TextModel;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Lcom/android/mms/model/SlideModel;->getText()Lcom/android/mms/model/TextModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/TextModel;->getText()Ljava/lang/String;

    move-result-object v0

    .line 222
    :cond_0
    invoke-virtual {p1}, Lcom/android/mms/model/SlideModel;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    invoke-virtual {p1, v1}, Lcom/android/mms/model/SlideModel;->get(I)Lcom/android/mms/model/MediaModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/model/MediaModel;->isText()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 223
    iget v2, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mActualNumberOfSlides:I

    iget v3, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mNumberOfSlidesLoaded:I

    if-le v2, v3, :cond_2

    .line 224
    invoke-virtual {p1, v1}, Lcom/android/mms/model/SlideModel;->get(I)Lcom/android/mms/model/MediaModel;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->onDataUpdate(Lcom/android/mms/model/MediaModel;Ljava/lang/String;)V

    .line 244
    :cond_1
    :goto_0
    return-void

    .line 226
    :cond_2
    invoke-virtual {p1, v1}, Lcom/android/mms/model/SlideModel;->get(I)Lcom/android/mms/model/MediaModel;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->onDataInsert(Lcom/android/mms/model/MediaModel;Ljava/lang/String;)V

    goto :goto_0

    .line 229
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lcom/android/mms/model/SlideModel;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 230
    invoke-virtual {p1, v1}, Lcom/android/mms/model/SlideModel;->get(I)Lcom/android/mms/model/MediaModel;

    move-result-object v2

    .line 231
    sget-object v3, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Attachment prepareSlideData MediaModel contentType = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 232
    invoke-virtual {v2}, Lcom/android/mms/model/MediaModel;->getContentType()Ljava/lang/String;

    move-result-object v5

    .line 231
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/android/mms/model/MediaModel;->isText()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_4

    .line 234
    sget-object v3, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "Attachment prepareSlideData  adding MediaWithTextModel "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    iget v3, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mActualNumberOfSlides:I

    iget v4, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mNumberOfSlidesLoaded:I

    if-le v3, v4, :cond_5

    .line 237
    invoke-virtual {p0, v2, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->onDataUpdate(Lcom/android/mms/model/MediaModel;Ljava/lang/String;)V

    .line 229
    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 239
    :cond_5
    invoke-virtual {p0, v2, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->onDataInsert(Lcom/android/mms/model/MediaModel;Ljava/lang/String;)V

    goto :goto_2
.end method

.method public onLoadContainerView(I)V
    .locals 1

    .prologue
    .line 117
    iget-object v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mMediaWithTextModelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/model/MediaWithTextModel;

    .line 118
    invoke-direct {p0, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->overrideContainer(Lcom/android/mms/model/MediaWithTextModel;)V

    .line 119
    return-void
.end method

.method public onLoadContainerView(Lcom/android/mms/model/MediaWithTextModel;)V
    .locals 0

    .prologue
    .line 123
    invoke-direct {p0, p1}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->overrideContainer(Lcom/android/mms/model/MediaWithTextModel;)V

    .line 124
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    const v1, 0x7f0f0157

    .line 291
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 321
    :pswitch_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 293
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->onPlayAllMenuItemSelect()V

    .line 294
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/AttachmentPlayAllActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 295
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 296
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->startActivity(Landroid/content/Intent;)V

    .line 323
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 299
    :pswitch_2
    invoke-direct {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->saveAttachment()V

    goto :goto_0

    .line 302
    :pswitch_3
    invoke-direct {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->saveAllAttachment()V

    goto :goto_0

    .line 305
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->playMediaInFullView()V

    .line 306
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/multipleviews/BaseViewFragment;

    .line 308
    invoke-virtual {v0}, Lcom/android/mms/ui/multipleviews/BaseViewFragment;->onPlayMedia()V

    goto :goto_0

    .line 311
    :pswitch_5
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/multipleviews/BaseViewFragment;

    .line 313
    invoke-virtual {v0}, Lcom/android/mms/ui/multipleviews/BaseViewFragment;->onPauseMedia()V

    goto :goto_0

    .line 316
    :pswitch_6
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/multipleviews/BaseViewFragment;

    .line 318
    invoke-virtual {v0}, Lcom/android/mms/ui/multipleviews/BaseViewFragment;->onResumeMedia()V

    goto :goto_0

    .line 291
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public onPlayAllMenuItemSelect()V
    .locals 0

    .prologue
    .line 485
    return-void
.end method

.method public onPlayNextSlide()V
    .locals 0

    .prologue
    .line 266
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 270
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 271
    invoke-virtual {p0}, Lcom/android/mms/ui/BaseAttachmentViewActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    .line 272
    const v1, 0x7f0f0157

    .line 271
    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/multipleviews/BaseViewFragment;

    .line 273
    if-eqz v0, :cond_0

    .line 274
    invoke-virtual {v0, p1}, Lcom/android/mms/ui/multipleviews/BaseViewFragment;->onMenuUpdate(Landroid/view/Menu;)V

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mMediaWithTextModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v3, :cond_1

    .line 278
    const/4 v0, 0x4

    const v1, 0x7f07038b

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 280
    :cond_1
    const/4 v0, 0x6

    const v1, 0x7f07010d

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 281
    iget-object v0, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mMediaWithTextModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v3, :cond_2

    .line 282
    const/4 v0, 0x7

    const v1, 0x7f07038a

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 285
    :cond_2
    return v3
.end method

.method public playMediaInFullView()V
    .locals 0

    .prologue
    .line 488
    return-void
.end method

.method public setEditSlideShowMode(Z)V
    .locals 0

    .prologue
    .line 495
    iput-boolean p1, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mEditSlideShowMode:Z

    .line 496
    return-void
.end method

.method public setInitialSlideSize(I)V
    .locals 3

    .prologue
    .line 248
    sget-object v0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Attachment setSlideShowSize size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iput p1, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mActualNumberOfSlides:I

    .line 250
    return-void
.end method

.method public setPlayAllMode(Z)V
    .locals 0

    .prologue
    .line 261
    iput-boolean p1, p0, Lcom/android/mms/ui/BaseAttachmentViewActivity;->mPlayAllMode:Z

    .line 262
    return-void
.end method
