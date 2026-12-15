.class final synthetic Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private final synthetic -$f0:I

.field private final synthetic -$f1:Ljava/lang/Object;


# direct methods
.method private final synthetic $m$0(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    iget-object v0, p0, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;->-$f1:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/Phone;

    iget v1, p0, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;->-$f0:I

    check-cast p1, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;

    check-cast p2, Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;

    invoke-static {v0, v1, p1, p2}, Lcom/android/services/telephony/TelephonyConnectionService;->lambda$-com_android_services_telephony_TelephonyConnectionService_59392(Lcom/android/internal/telephony/Phone;ILcom/android/services/telephony/TelephonyConnectionService$SlotStatus;Lcom/android/services/telephony/TelephonyConnectionService$SlotStatus;)I

    move-result v0

    return v0
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;->-$f0:I

    iput-object p2, p0, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;->-$f1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/services/telephony/-$Lambda$Njr3YxkjEOpkgwwRMCF9rAaEy74;->$m$0(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
