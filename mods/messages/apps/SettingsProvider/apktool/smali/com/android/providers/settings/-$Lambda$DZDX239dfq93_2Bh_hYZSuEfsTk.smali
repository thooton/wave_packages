.class final synthetic Lcom/android/providers/settings/-$Lambda$DZDX239dfq93_2Bh_hYZSuEfsTk;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/UserManagerInternal$UserRestrictionsListener;


# instance fields
.field private final synthetic -$f0:Ljava/lang/Object;


# direct methods
.method private final synthetic $m$0(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/-$Lambda$DZDX239dfq93_2Bh_hYZSuEfsTk;->-$f0:Ljava/lang/Object;

    check-cast v0, Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/providers/settings/SettingsProvider;->lambda$-com_android_providers_settings_SettingsProvider_30356(ILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/providers/settings/-$Lambda$DZDX239dfq93_2Bh_hYZSuEfsTk;->-$f0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onUserRestrictionsChanged(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/providers/settings/-$Lambda$DZDX239dfq93_2Bh_hYZSuEfsTk;->$m$0(ILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method
