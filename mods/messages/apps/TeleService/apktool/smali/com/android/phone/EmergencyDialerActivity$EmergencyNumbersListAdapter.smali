.class Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;
.super Landroid/widget/BaseAdapter;
.source "EmergencyDialerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EmergencyDialerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EmergencyNumbersListAdapter"
.end annotation


# instance fields
.field private mEmergencyNumbers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;",
            ">;"
        }
    .end annotation
.end field

.field private mQuerry:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;


# direct methods
.method public constructor <init>(Lcom/android/phone/EmergencyDialerActivity;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 484
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 483
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mQuerry:Ljava/lang/String;

    .line 485
    iput-object p2, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    .line 486
    return-void
.end method

.method private getSearchHighlightedNumber(Ljava/lang/String;Ljava/lang/String;)Landroid/text/Spannable;
    .locals 6

    .prologue
    const/16 v5, 0x21

    .line 528
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 529
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 530
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    .line 531
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    const/high16 v4, -0x10000

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-interface {v0, v3, v1, v2, v5}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 532
    new-instance v3, Landroid/text/style/UnderlineSpan;

    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-interface {v0, v3, v1, v2, v5}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 533
    return-object v0
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .prologue
    .line 519
    const/4 v0, 0x0

    return v0
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 496
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 509
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 538
    int-to-long v0, p1

    return-wide v0
.end method

.method public getSelectedNumber()Ljava/lang/String;
    .locals 2

    .prologue
    .line 500
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v0}, Lcom/android/phone/EmergencyDialerActivity;->-get2(Lcom/android/phone/EmergencyDialerActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    .line 501
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 502
    const/4 v0, 0x0

    return-object v0

    .line 504
    :cond_0
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .prologue
    const v4, 0x7f04002c

    const v3, 0x7f0d00a0

    const/4 v2, 0x0

    .line 544
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    sget-object v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->HEADER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    if-ne v0, v1, :cond_0

    .line 545
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->itemView:Landroid/view/View;

    return-object v0

    .line 546
    :cond_0
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    sget-object v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->NUMBER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    if-ne v0, v1, :cond_5

    .line 547
    if-eqz p2, :cond_1

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    .line 548
    :cond_1
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 550
    :cond_2
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 551
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mQuerry:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 552
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v1, v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mQuerry:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->getSearchHighlightedNumber(Ljava/lang/String;Ljava/lang/String;)Landroid/text/Spannable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 563
    :cond_3
    :goto_0
    return-object p2

    .line 554
    :cond_4
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v1, v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 556
    :cond_5
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    sget-object v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->CONTACT:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    if-ne v0, v1, :cond_3

    .line 557
    if-eqz p2, :cond_6

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_7

    .line 558
    :cond_6
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-virtual {v0}, Lcom/android/phone/EmergencyDialerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 560
    :cond_7
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 561
    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v1, v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public getViewTypeCount()I
    .locals 1

    .prologue
    .line 514
    const/4 v0, 0x3

    return v0
.end method

.method public isEnabled(I)Z
    .locals 2

    .prologue
    .line 524
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;

    iget-object v0, v0, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;->type:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    sget-object v1, Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;->HEADER:Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem$TYPE;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setNumbers(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/phone/EmergencyDialerActivity$EmergencyListItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 489
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mEmergencyNumbers:Ljava/util/ArrayList;

    .line 490
    iput-object p2, p0, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->mQuerry:Ljava/lang/String;

    .line 491
    invoke-virtual {p0}, Lcom/android/phone/EmergencyDialerActivity$EmergencyNumbersListAdapter;->notifyDataSetChanged()V

    .line 492
    return-void
.end method
