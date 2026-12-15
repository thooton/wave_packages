.class Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;
.super Landroid/widget/ArrayAdapter;
.source "EmergencyDialerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EmergencyDialerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CustomAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field mContext:Landroid/content/Context;

.field mSelectionOptions:[Ljava/lang/String;

.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;


# direct methods
.method public constructor <init>(Lcom/android/phone/EmergencyDialerActivity;Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 753
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    .line 754
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 755
    iput-object p4, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mSelectionOptions:[Ljava/lang/String;

    .line 756
    iput-object p2, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mContext:Landroid/content/Context;

    .line 757
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 762
    if-nez p2, :cond_0

    .line 763
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f04001d

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 764
    const v0, 0x7f0d006a

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 765
    const v1, 0x7f0d0069

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 766
    if-nez p1, :cond_1

    .line 767
    iget-object v2, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mSelectionOptions:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    const v0, 0x7f020084

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 777
    :cond_0
    :goto_0
    return-object p2

    .line 769
    :cond_1
    if-ne p1, v4, :cond_2

    .line 770
    iget-object v2, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mSelectionOptions:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 771
    const v0, 0x7f02007f

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 772
    :cond_2
    if-ne p1, v5, :cond_0

    .line 773
    iget-object v2, p0, Lcom/android/phone/EmergencyDialerActivity$CustomAdapter;->mSelectionOptions:[Ljava/lang/String;

    aget-object v2, v2, v5

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 774
    const v0, 0x7f02006a

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0
.end method
