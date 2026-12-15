.class Lcom/android/services/telephony/CdmaConferenceController$2;
.super Ljava/lang/Object;
.source "CdmaConferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/services/telephony/CdmaConferenceController;->add(Lcom/android/services/telephony/CdmaConnection;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/services/telephony/CdmaConferenceController;

.field final synthetic val$connection:Lcom/android/services/telephony/CdmaConnection;

.field final synthetic val$connectionsToReset:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/android/services/telephony/CdmaConferenceController;Lcom/android/services/telephony/CdmaConnection;Ljava/util/List;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->this$0:Lcom/android/services/telephony/CdmaConferenceController;

    iput-object p2, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->val$connection:Lcom/android/services/telephony/CdmaConnection;

    iput-object p3, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->val$connectionsToReset:Ljava/util/List;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 117
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->val$connection:Lcom/android/services/telephony/CdmaConnection;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/services/telephony/CdmaConnection;->forceAsDialing(Z)V

    .line 118
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->this$0:Lcom/android/services/telephony/CdmaConferenceController;

    iget-object v1, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->val$connection:Lcom/android/services/telephony/CdmaConnection;

    invoke-static {v0, v1}, Lcom/android/services/telephony/CdmaConferenceController;->-wrap0(Lcom/android/services/telephony/CdmaConferenceController;Lcom/android/services/telephony/CdmaConnection;)V

    .line 119
    iget-object v0, p0, Lcom/android/services/telephony/CdmaConferenceController$2;->val$connectionsToReset:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/services/telephony/CdmaConnection;

    .line 120
    invoke-virtual {v0}, Lcom/android/services/telephony/CdmaConnection;->resetStateForConference()V

    goto :goto_0

    .line 122
    :cond_0
    return-void
.end method
