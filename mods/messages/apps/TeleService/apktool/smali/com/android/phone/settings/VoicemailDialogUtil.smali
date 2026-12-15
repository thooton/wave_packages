.class public Lcom/android/phone/settings/VoicemailDialogUtil;
.super Ljava/lang/Object;
.source "VoicemailDialogUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDialog(Lcom/android/phone/settings/VoicemailSettingsActivity;I)Landroid/app/Dialog;
    .locals 6

    .prologue
    const v1, 0x7f0b0304

    const/16 v3, 0x25b

    const/16 v2, 0x259

    const/4 v5, 0x0

    const v4, 0x7f0b034c

    .line 40
    const/16 v0, 0x1f4

    if-eq p1, v0, :cond_0

    const/16 v0, 0x190

    if-ne p1, v0, :cond_1

    .line 44
    :cond_0
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 47
    const v2, 0x7f0b0340

    .line 48
    sparse-switch p1, :sswitch_data_0

    .line 85
    const v0, 0x7f0b0345

    .line 88
    invoke-virtual {v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move v1, v2

    .line 92
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 93
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 95
    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 96
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 101
    return-object v0

    .line 41
    :cond_1
    const/16 v0, 0x1f5

    if-eq p1, v0, :cond_0

    const/16 v0, 0x1f6

    if-eq p1, v0, :cond_0

    .line 42
    const/16 v0, 0x258

    if-eq p1, v0, :cond_0

    const/16 v0, 0x320

    if-eq p1, v0, :cond_0

    .line 102
    if-eq p1, v2, :cond_2

    const/16 v0, 0x25a

    if-ne p1, v0, :cond_3

    .line 104
    :cond_2
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 105
    const v0, 0x7f0b030a

    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 106
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 107
    invoke-virtual {v1, v5}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 109
    if-ne p1, v2, :cond_4

    const v0, 0x7f0b0342

    .line 108
    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/phone/settings/VoicemailSettingsActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 112
    return-object v1

    .line 50
    :sswitch_0
    const v0, 0x7f0b0350

    .line 53
    invoke-virtual {v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 58
    :sswitch_1
    const v0, 0x7f0b0354

    .line 61
    invoke-virtual {v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 64
    :sswitch_2
    const v0, 0x7f0b0351

    .line 66
    invoke-virtual {v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move v1, v2

    .line 67
    goto :goto_0

    .line 69
    :sswitch_3
    const v0, 0x7f0b0352

    .line 71
    invoke-virtual {v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move v1, v2

    .line 72
    goto :goto_0

    .line 74
    :sswitch_4
    const v0, 0x7f0b0353

    .line 75
    const v1, 0x7f0b04cd

    invoke-virtual {v3, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 76
    const v1, 0x7f0b04ce

    invoke-virtual {v3, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move v1, v2

    .line 77
    goto/16 :goto_0

    .line 79
    :sswitch_5
    const v1, 0x7f0b0416

    .line 80
    const v0, 0x7f0b041a

    .line 81
    const v2, 0x1010355

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    .line 82
    const v2, 0x7f0b02da

    invoke-virtual {v3, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto/16 :goto_0

    .line 103
    :cond_3
    if-eq p1, v3, :cond_2

    .line 115
    const/4 v0, 0x0

    return-object v0

    .line 110
    :cond_4
    if-ne p1, v3, :cond_5

    const v0, 0x7f0b0343

    goto :goto_1

    .line 111
    :cond_5
    const v0, 0x7f0b0341

    goto :goto_1

    .line 48
    :sswitch_data_0
    .sparse-switch
        0x190 -> :sswitch_1
        0x1f4 -> :sswitch_2
        0x1f5 -> :sswitch_3
        0x1f6 -> :sswitch_4
        0x258 -> :sswitch_0
        0x320 -> :sswitch_5
    .end sparse-switch
.end method
