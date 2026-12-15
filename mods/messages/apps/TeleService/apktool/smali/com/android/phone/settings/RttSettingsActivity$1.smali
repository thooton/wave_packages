.class Lcom/android/phone/settings/RttSettingsActivity$1;
.super Ljava/lang/Object;
.source "RttSettingsActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/settings/RttSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/RttSettingsActivity;

.field final synthetic val$radioGroup:Landroid/widget/RadioGroup;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/RttSettingsActivity;Landroid/widget/RadioGroup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/RttSettingsActivity$1;->this$0:Lcom/android/phone/settings/RttSettingsActivity;

    iput-object p2, p0, Lcom/android/phone/settings/RttSettingsActivity$1;->val$radioGroup:Landroid/widget/RadioGroup;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 3

    .prologue
    .line 54
    iget-object v0, p0, Lcom/android/phone/settings/RttSettingsActivity$1;->val$radioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v0, p2}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/android/phone/settings/RttSettingsActivity$1;->val$radioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 56
    iget-object v1, p0, Lcom/android/phone/settings/RttSettingsActivity$1;->this$0:Lcom/android/phone/settings/RttSettingsActivity;

    invoke-static {v1}, Lcom/android/phone/settings/RttSettingsActivity;->-get0(Lcom/android/phone/settings/RttSettingsActivity;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 57
    const-string/jumbo v2, "rtt_calling_mode"

    .line 56
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 58
    return-void
.end method
