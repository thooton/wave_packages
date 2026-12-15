.class Lcom/android/phone/EmergencyDialerActivity$1;
.super Ljava/lang/Object;
.source "EmergencyDialerActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/phone/EmergencyDialerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/EmergencyDialerActivity;


# direct methods
.method constructor <init>(Lcom/android/phone/EmergencyDialerActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .prologue
    .line 301
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {p2}, Lcom/android/emergency/IEmergencyContactsProviderService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/emergency/IEmergencyContactsProviderService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyDialerActivity;->-set2(Lcom/android/phone/EmergencyDialerActivity;Lcom/android/emergency/IEmergencyContactsProviderService;)Lcom/android/emergency/IEmergencyContactsProviderService;

    .line 303
    :try_start_0
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v0}, Lcom/android/phone/EmergencyDialerActivity;->-wrap2(Lcom/android/phone/EmergencyDialerActivity;)V

    .line 304
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    iget-object v1, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    invoke-static {v1}, Lcom/android/phone/EmergencyDialerActivity;->-get3(Lcom/android/phone/EmergencyDialerActivity;)Lcom/android/emergency/IEmergencyContactsProviderService;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/emergency/IEmergencyContactsProviderService;->isEmergencyInfoAvailable()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyDialerActivity;->-set1(Lcom/android/phone/EmergencyDialerActivity;Z)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    :goto_0
    return-void

    .line 305
    :catch_0
    move-exception v0

    .line 306
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_0
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .prologue
    .line 312
    iget-object v0, p0, Lcom/android/phone/EmergencyDialerActivity$1;->this$0:Lcom/android/phone/EmergencyDialerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/phone/EmergencyDialerActivity;->-set2(Lcom/android/phone/EmergencyDialerActivity;Lcom/android/emergency/IEmergencyContactsProviderService;)Lcom/android/emergency/IEmergencyContactsProviderService;

    .line 313
    return-void
.end method
