.class Lcom/android/services/telephony/sip/SipConnectionService$2;
.super Ljava/lang/Object;
.source "SipConnectionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/services/telephony/sip/SipConnectionService;->findProfile(Ljava/lang/String;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/sip/SipConnectionService;

.field final synthetic val$callback:Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;

.field final synthetic val$profileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/sip/SipConnectionService;Ljava/lang/String;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->this$0:Lcom/android/services/telephony/sip/SipConnectionService;

    iput-object p2, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->val$profileName:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->val$callback:Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 214
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->this$0:Lcom/android/services/telephony/sip/SipConnectionService;

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipConnectionService;->-get1(Lcom/android/services/telephony/sip/SipConnectionService;)Lcom/android/services/telephony/sip/SipProfileDb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/services/telephony/sip/SipProfileDb;->retrieveSipProfileList()Ljava/util/List;

    move-result-object v0

    .line 215
    if-eqz v0, :cond_1

    .line 216
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/sip/SipProfile;

    .line 217
    iget-object v3, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->val$profileName:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/sip/SipProfile;->getProfileName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 225
    :goto_0
    iget-object v1, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->this$0:Lcom/android/services/telephony/sip/SipConnectionService;

    invoke-static {v1}, Lcom/android/services/telephony/sip/SipConnectionService;->-get0(Lcom/android/services/telephony/sip/SipConnectionService;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/services/telephony/sip/SipConnectionService$2$1;

    iget-object v3, p0, Lcom/android/services/telephony/sip/SipConnectionService$2;->val$callback:Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;

    invoke-direct {v2, p0, v3, v0}, Lcom/android/services/telephony/sip/SipConnectionService$2$1;-><init>(Lcom/android/services/telephony/sip/SipConnectionService$2;Lcom/android/services/telephony/sip/SipConnectionService$IProfileFinderCallback;Landroid/net/sip/SipProfile;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 231
    return-void

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method
