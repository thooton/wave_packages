.class Lcom/android/phone/GsmUmtsCallForwardOptions$2;
.super Ljava/lang/Object;
.source "GsmUmtsCallForwardOptions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/phone/GsmUmtsCallForwardOptions;->showSwitchDdsDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/phone/GsmUmtsCallForwardOptions;


# direct methods
.method constructor <init>(Lcom/android/phone/GsmUmtsCallForwardOptions;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/phone/GsmUmtsCallForwardOptions$2;->this$0:Lcom/android/phone/GsmUmtsCallForwardOptions;

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .prologue
    .line 295
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 296
    iget-object v0, p0, Lcom/android/phone/GsmUmtsCallForwardOptions$2;->this$0:Lcom/android/phone/GsmUmtsCallForwardOptions;

    invoke-virtual {v0}, Lcom/android/phone/GsmUmtsCallForwardOptions;->finish()V

    .line 297
    return-void
.end method
