.class Lcom/android/phone/CallFeaturesSetting$6;
.super Landroid/telephony/PhoneStateListener;
.source "CallFeaturesSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/CallFeaturesSetting;->registerPhoneStateListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/CallFeaturesSetting;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/android/phone/CallFeaturesSetting;Ljava/lang/Integer;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/CallFeaturesSetting$6;->this$0:Lcom/android/phone/CallFeaturesSetting;

    iput p3, p0, Lcom/android/phone/CallFeaturesSetting$6;->val$phoneId:I

    .line 525
    invoke-direct {p0, p2}, Landroid/telephony/PhoneStateListener;-><init>(Ljava/lang/Integer;)V

    .line 1
    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 2

    .prologue
    .line 530
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting$6;->this$0:Lcom/android/phone/CallFeaturesSetting;

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->-get0(Lcom/android/phone/CallFeaturesSetting;)[I

    move-result-object v0

    iget v1, p0, Lcom/android/phone/CallFeaturesSetting$6;->val$phoneId:I

    aput p1, v0, v1

    .line 531
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting$6;->this$0:Lcom/android/phone/CallFeaturesSetting;

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->-get1(Lcom/android/phone/CallFeaturesSetting;)Landroid/preference/SwitchPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 532
    iget-object v0, p0, Lcom/android/phone/CallFeaturesSetting$6;->this$0:Lcom/android/phone/CallFeaturesSetting;

    invoke-static {v0}, Lcom/android/phone/CallFeaturesSetting;->-get1(Lcom/android/phone/CallFeaturesSetting;)Landroid/preference/SwitchPreference;

    move-result-object v0

    iget-object v1, p0, Lcom/android/phone/CallFeaturesSetting$6;->this$0:Lcom/android/phone/CallFeaturesSetting;

    invoke-static {v1}, Lcom/android/phone/CallFeaturesSetting;->-wrap0(Lcom/android/phone/CallFeaturesSetting;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/preference/SwitchPreference;->setEnabled(Z)V

    .line 534
    :cond_0
    return-void
.end method
