.class Lcom/android/services/telephony/sip/SipSettings$1;
.super Ljava/lang/Thread;
.source "SipSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/services/telephony/sip/SipSettings;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/sip/SipSettings;

.field final synthetic val$intent:Landroid/content/Intent;

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/android/services/telephony/sip/SipSettings;Landroid/content/Intent;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    iput-object p2, p0, Lcom/android/services/telephony/sip/SipSettings$1;->val$intent:Landroid/content/Intent;

    iput p3, p0, Lcom/android/services/telephony/sip/SipSettings$1;->val$resultCode:I

    .line 159
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipSettings;->-get0(Lcom/android/services/telephony/sip/SipSettings;)Landroid/net/sip/SipProfile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    iget-object v1, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    invoke-static {v1}, Lcom/android/services/telephony/sip/SipSettings;->-get0(Lcom/android/services/telephony/sip/SipSettings;)Landroid/net/sip/SipProfile;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/sip/SipSettings;->deleteProfile(Landroid/net/sip/SipProfile;)V

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipSettings$1;->val$intent:Landroid/content/Intent;

    const-string/jumbo v1, "sip_profile"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/sip/SipProfile;

    .line 169
    iget v1, p0, Lcom/android/services/telephony/sip/SipSettings$1;->val$resultCode:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 171
    iget-object v1, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    invoke-static {v1, v0}, Lcom/android/services/telephony/sip/SipSettings;->-wrap2(Lcom/android/services/telephony/sip/SipSettings;Landroid/net/sip/SipProfile;)V

    .line 173
    :cond_1
    iget-object v0, p0, Lcom/android/services/telephony/sip/SipSettings$1;->this$0:Lcom/android/services/telephony/sip/SipSettings;

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipSettings;->-wrap8(Lcom/android/services/telephony/sip/SipSettings;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    :goto_0
    return-void

    .line 174
    :catch_0
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onActivityResult, can not handle the profile:  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/services/telephony/sip/SipSettings;->-wrap4(Ljava/lang/String;)V

    goto :goto_0
.end method
