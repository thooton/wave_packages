.class final synthetic Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/Function;


# static fields
.field public static final synthetic $INST$0:Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;


# direct methods
.method private final synthetic $m$0(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroid/telecom/Conferenceable;

    invoke-static {p1}, Lcom/android/services/telephony/ImsConferenceController;->lambda$-com_android_services_telephony_ImsConferenceController_11690(Landroid/telecom/Conferenceable;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;

    invoke-direct {v0}, Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;-><init>()V

    sput-object v0, Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;->$INST$0:Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/services/telephony/-$Lambda$L-cyLbKwhIywlBT-Y0545_oueiA;->$m$0(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
