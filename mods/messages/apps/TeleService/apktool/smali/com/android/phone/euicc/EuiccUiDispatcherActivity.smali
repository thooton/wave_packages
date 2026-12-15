.class public Lcom/android/phone/euicc/EuiccUiDispatcherActivity;
.super Landroid/app/Activity;
.source "EuiccUiDispatcherActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method findBestActivity(Landroid/content/Intent;)Landroid/content/pm/ActivityInfo;
    .locals 1

    .prologue
    .line 124
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/internal/telephony/euicc/EuiccConnector;->findBestActivity(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    return-object v0
.end method

.method protected getEuiccUiIntent()Landroid/content/Intent;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 90
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 92
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 93
    const-string/jumbo v2, "android.telephony.euicc.action.MANAGE_EMBEDDED_SUBSCRIPTIONS"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 95
    const-string/jumbo v0, "android.service.euicc.action.MANAGE_EMBEDDED_SUBSCRIPTIONS"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    :goto_0
    return-object v1

    .line 93
    :cond_0
    const-string/jumbo v2, "android.telephony.euicc.action.PROVISION_EMBEDDED_SUBSCRIPTION"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 98
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->isDeviceProvisioned()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    const-string/jumbo v0, "EuiccUiDispatcher"

    const-string/jumbo v1, "Cannot perform eUICC provisioning once device is provisioned"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    return-object v4

    .line 102
    :cond_1
    const-string/jumbo v0, "android.service.euicc.action.PROVISION_EMBEDDED_SUBSCRIPTION"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 104
    const-string/jumbo v0, "android.telephony.euicc.extra.FORCE_PROVISION"

    .line 105
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string/jumbo v3, "android.telephony.euicc.extra.FORCE_PROVISION"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 103
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    .line 108
    :cond_2
    const-string/jumbo v1, "EuiccUiDispatcher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Unsupported action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    return-object v4
.end method

.method isDeviceProvisioned()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 117
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 118
    const-string/jumbo v2, "device_provisioned"

    .line 117
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 38
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    :try_start_0
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->resolveEuiccUiIntent()Landroid/content/Intent;

    move-result-object v0

    .line 41
    if-nez v0, :cond_0

    .line 42
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->setResult(I)V

    .line 43
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->onDispatchFailure()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->finish()V

    .line 44
    return-void

    .line 47
    :cond_0
    const/high16 v1, 0x2000000

    :try_start_1
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 48
    invoke-virtual {p0, v0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->finish()V

    .line 53
    return-void

    .line 49
    :catchall_0
    move-exception v0

    .line 51
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->finish()V

    .line 49
    throw v0
.end method

.method protected onDispatchFailure()V
    .locals 0

    .prologue
    .line 82
    return-void
.end method

.method resolveEuiccUiIntent()Landroid/content/Intent;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 58
    const-string/jumbo v0, "euicc_service"

    invoke-virtual {p0, v0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/euicc/EuiccManager;

    .line 59
    invoke-virtual {v0}, Landroid/telephony/euicc/EuiccManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    const-string/jumbo v0, "EuiccUiDispatcher"

    const-string/jumbo v1, "eUICC not enabled"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    return-object v4

    .line 64
    :cond_0
    invoke-virtual {p0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->getEuiccUiIntent()Landroid/content/Intent;

    move-result-object v0

    .line 65
    if-nez v0, :cond_1

    .line 66
    const-string/jumbo v0, "EuiccUiDispatcher"

    const-string/jumbo v1, "Unable to handle intent"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return-object v4

    .line 70
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/phone/euicc/EuiccUiDispatcherActivity;->findBestActivity(Landroid/content/Intent;)Landroid/content/pm/ActivityInfo;

    move-result-object v1

    .line 71
    if-nez v1, :cond_2

    .line 72
    const-string/jumbo v1, "EuiccUiDispatcher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Could not resolve activity for intent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    return-object v4

    .line 76
    :cond_2
    invoke-virtual {v1}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 77
    return-object v0
.end method
