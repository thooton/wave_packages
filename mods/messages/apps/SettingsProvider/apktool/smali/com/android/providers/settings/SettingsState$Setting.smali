.class Lcom/android/providers/settings/SettingsState$Setting;
.super Ljava/lang/Object;
.source "SettingsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Setting"
.end annotation


# instance fields
.field private defaultFromSystem:Z

.field private defaultValue:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private tag:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/providers/settings/SettingsState;

.field private value:Ljava/lang/String;


# direct methods
.method static synthetic -get0(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    return-object v0
.end method

.method public constructor <init>(Lcom/android/providers/settings/SettingsState;Lcom/android/providers/settings/SettingsState$Setting;)V
    .locals 1

    .prologue
    .line 838
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 839
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    .line 840
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    .line 841
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    .line 842
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    .line 843
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->id:Ljava/lang/String;

    .line 844
    iget-boolean v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    iput-boolean v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    .line 845
    iget-object v0, p2, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    .line 846
    return-void
.end method

.method public constructor <init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 8

    .prologue
    .line 854
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 856
    invoke-static {p1}, Lcom/android/providers/settings/SettingsState;->-get1(Lcom/android/providers/settings/SettingsState;)J

    move-result-wide v0

    invoke-static/range {p8 .. p8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/providers/settings/SettingsState;->-set0(Lcom/android/providers/settings/SettingsState;J)J

    .line 857
    const-string/jumbo v0, "null"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 858
    const/4 v2, 0x0

    :goto_0
    move-object v0, p0

    move-object v1, p2

    move-object v3, p6

    move-object v4, p4

    move-object v5, p5

    move v6, p7

    move-object/from16 v7, p8

    .line 860
    invoke-direct/range {v0 .. v7}, Lcom/android/providers/settings/SettingsState$Setting;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 861
    return-void

    :cond_0
    move-object v2, p3

    goto :goto_0
.end method

.method public constructor <init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 6

    .prologue
    .line 848
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 850
    iput-object p2, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    .line 851
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move-object v3, p5

    move-object v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState$Setting;->update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z)Z

    .line 852
    return-void
.end method

.method private init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .prologue
    .line 865
    iput-object p1, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    .line 866
    iput-object p2, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    .line 867
    iput-object p3, p0, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    .line 868
    iput-object p4, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    .line 869
    iput-object p5, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    .line 870
    iput-object p7, p0, Lcom/android/providers/settings/SettingsState$Setting;->id:Ljava/lang/String;

    .line 871
    iput-boolean p6, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    .line 872
    return-void
.end method


# virtual methods
.method public getDefaultValue()Ljava/lang/String;
    .locals 1

    .prologue
    .line 891
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 903
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getKey()I
    .locals 1

    .prologue
    .line 879
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    iget v0, v0, Lcom/android/providers/settings/SettingsState;->mKey:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 875
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 895
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .prologue
    .line 887
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .prologue
    .line 883
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    return-object v0
.end method

.method public isDefaultFromSystem()Z
    .locals 1

    .prologue
    .line 899
    iget-boolean v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    return v0
.end method

.method public isNull()Z
    .locals 1

    .prologue
    .line 907
    const/4 v0, 0x0

    return v0
.end method

.method public reset()Z
    .locals 6

    .prologue
    .line 912
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/android/providers/settings/SettingsState$Setting;->update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 964
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Setting{name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 965
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, " default="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 964
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 966
    const-string/jumbo v1, " packageName="

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 966
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 966
    const-string/jumbo v1, " tag="

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 966
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 967
    const-string/jumbo v1, " defaultFromSystem="

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 967
    iget-boolean v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 967
    const-string/jumbo v1, "}"

    .line 964
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 965
    :cond_0
    const-string/jumbo v0, ""

    goto :goto_0
.end method

.method public update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z)Z
    .locals 12

    .prologue
    .line 917
    const-string/jumbo v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 918
    const/4 v2, 0x0

    .line 921
    :goto_0
    if-nez p5, :cond_3

    .line 922
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 921
    if-eqz v0, :cond_3

    .line 922
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState;->-get0(Lcom/android/providers/settings/SettingsState;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/android/providers/settings/SettingsState;->isSystemPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 924
    :goto_1
    if-eqz v0, :cond_0

    .line 925
    const/4 p2, 0x1

    .line 928
    :cond_0
    iget-object v4, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    .line 929
    iget-boolean v6, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    .line 930
    if-eqz p2, :cond_8

    .line 931
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    invoke-static {v2, v1}, Llibcore/util/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 932
    if-eqz v6, :cond_1

    .line 931
    if-eqz v0, :cond_7

    .line 937
    :cond_1
    if-nez v2, :cond_6

    .line 938
    const/16 p4, 0x0

    .line 939
    const/4 v6, 0x0

    move-object v4, v2

    move-object/from16 v3, p4

    .line 942
    :goto_2
    if-nez v6, :cond_2

    if-eqz v2, :cond_2

    .line 943
    if-eqz v0, :cond_2

    .line 944
    const/4 v6, 0x1

    .line 950
    :cond_2
    :goto_3
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->value:Ljava/lang/String;

    invoke-static {v2, v0}, Llibcore/util/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 951
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultValue:Ljava/lang/String;

    invoke-static {v4, v0}, Llibcore/util/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 950
    if-eqz v0, :cond_5

    .line 952
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->packageName:Ljava/lang/String;

    invoke-static {p3, v0}, Llibcore/util/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 950
    if-eqz v0, :cond_5

    .line 953
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->tag:Ljava/lang/String;

    invoke-static {v3, v0}, Llibcore/util/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 950
    if-eqz v0, :cond_5

    .line 954
    iget-boolean v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->defaultFromSystem:Z

    if-ne v6, v0, :cond_5

    .line 955
    const/4 v0, 0x0

    return v0

    .line 921
    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    move-object/from16 v3, p4

    .line 932
    goto :goto_2

    .line 958
    :cond_5
    iget-object v1, p0, Lcom/android/providers/settings/SettingsState$Setting;->name:Ljava/lang/String;

    .line 959
    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState;->-get1(Lcom/android/providers/settings/SettingsState;)J

    move-result-wide v8

    const-wide/16 v10, 0x1

    add-long/2addr v10, v8

    invoke-static {v0, v10, v11}, Lcom/android/providers/settings/SettingsState;->-set0(Lcom/android/providers/settings/SettingsState;J)J

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    move-object v0, p0

    move-object v5, p3

    .line 958
    invoke-direct/range {v0 .. v7}, Lcom/android/providers/settings/SettingsState$Setting;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 960
    const/4 v0, 0x1

    return v0

    :cond_6
    move-object v4, v2

    move-object/from16 v3, p4

    goto :goto_2

    :cond_7
    move-object/from16 v3, p4

    goto :goto_2

    :cond_8
    move-object/from16 v3, p4

    goto :goto_3

    :cond_9
    move-object v2, p1

    goto/16 :goto_0
.end method
