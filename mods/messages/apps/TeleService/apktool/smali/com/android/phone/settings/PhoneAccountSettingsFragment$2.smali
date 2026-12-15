.class Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;
.super Ljava/lang/Object;
.source "PhoneAccountSettingsFragment.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/settings/PhoneAccountSettingsFragment;->initAccountList(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Landroid/telecom/PhoneAccount;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;


# direct methods
.method constructor <init>(Lcom/android/phone/settings/PhoneAccountSettingsFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public compare(Landroid/telecom/PhoneAccount;Landroid/telecom/PhoneAccount;)I
    .locals 5

    .prologue
    const/4 v4, 0x4

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 352
    invoke-virtual {p1, v4}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v3

    .line 353
    invoke-virtual {p2, v4}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v4

    .line 354
    if-eq v3, v4, :cond_0

    .line 355
    if-eqz v3, :cond_5

    move v0, v1

    .line 358
    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-static {v3}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-get1(Lcom/android/phone/settings/PhoneAccountSettingsFragment;)Landroid/telephony/TelephonyManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/telephony/TelephonyManager;->getSubIdForPhoneAccount(Landroid/telecom/PhoneAccount;)I

    move-result v3

    .line 359
    iget-object v4, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-static {v4}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-get1(Lcom/android/phone/settings/PhoneAccountSettingsFragment;)Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/telephony/TelephonyManager;->getSubIdForPhoneAccount(Landroid/telecom/PhoneAccount;)I

    move-result v4

    .line 360
    if-eq v3, v1, :cond_1

    .line 361
    if-eq v4, v1, :cond_1

    .line 362
    iget-object v0, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-static {v0}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-get0(Lcom/android/phone/settings/PhoneAccountSettingsFragment;)Landroid/telephony/SubscriptionManager;

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 363
    iget-object v3, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-static {v3}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-get0(Lcom/android/phone/settings/PhoneAccountSettingsFragment;)Landroid/telephony/SubscriptionManager;

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v3

    .line 362
    if-ge v0, v3, :cond_6

    move v0, v1

    .line 367
    :cond_1
    :goto_1
    if-nez v0, :cond_2

    .line 368
    invoke-virtual {p1}, Landroid/telecom/PhoneAccount;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-virtual {p2}, Landroid/telecom/PhoneAccount;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 374
    :cond_2
    if-nez v0, :cond_3

    .line 375
    iget-object v0, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-virtual {p1}, Landroid/telecom/PhoneAccount;->getLabel()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-wrap0(Lcom/android/phone/settings/PhoneAccountSettingsFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 376
    iget-object v1, p0, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->this$0:Lcom/android/phone/settings/PhoneAccountSettingsFragment;

    invoke-virtual {p2}, Landroid/telecom/PhoneAccount;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/phone/settings/PhoneAccountSettingsFragment;->-wrap0(Lcom/android/phone/settings/PhoneAccountSettingsFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 377
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 381
    :cond_3
    if-nez v0, :cond_4

    .line 382
    invoke-virtual {p1}, Landroid/telecom/PhoneAccount;->hashCode()I

    move-result v0

    invoke-virtual {p2}, Landroid/telecom/PhoneAccount;->hashCode()I

    move-result v1

    sub-int/2addr v0, v1

    .line 384
    :cond_4
    return v0

    :cond_5
    move v0, v2

    .line 355
    goto :goto_0

    :cond_6
    move v0, v2

    .line 363
    goto :goto_1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 347
    check-cast p1, Landroid/telecom/PhoneAccount;

    check-cast p2, Landroid/telecom/PhoneAccount;

    invoke-virtual {p0, p1, p2}, Lcom/android/phone/settings/PhoneAccountSettingsFragment$2;->compare(Landroid/telecom/PhoneAccount;Landroid/telecom/PhoneAccount;)I

    move-result v0

    return v0
.end method
