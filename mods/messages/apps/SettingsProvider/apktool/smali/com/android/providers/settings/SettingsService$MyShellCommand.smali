.class final Lcom/android/providers/settings/SettingsService$MyShellCommand;
.super Landroid/os/ShellCommand;
.source "SettingsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MyShellCommand"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;
    }
.end annotation


# static fields
.field private static final synthetic -com-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues:[I


# instance fields
.field final mDumping:Z

.field mKey:Ljava/lang/String;

.field mMakeDefault:Z

.field mPackageName:Ljava/lang/String;

.field final mProvider:Lcom/android/providers/settings/SettingsProvider;

.field mResetMode:I

.field mTable:Ljava/lang/String;

.field mTag:Ljava/lang/String;

.field mUser:I

.field mValue:Ljava/lang/String;

.field mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;


# direct methods
.method private static synthetic -getcom-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues()[I
    .locals 3

    sget-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->-com-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues:[I

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->-com-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues:[I

    return-object v0

    :cond_0
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->values()[Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_5

    :goto_0
    :try_start_1
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_4

    :goto_1
    :try_start_2
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_3

    :goto_2
    :try_start_3
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->PUT:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_2

    :goto_3
    :try_start_4
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_1

    :goto_4
    :try_start_5
    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_0

    :goto_5
    sput-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->-com-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues:[I

    return-object v0

    :catch_0
    move-exception v1

    goto :goto_5

    :catch_1
    move-exception v1

    goto :goto_4

    :catch_2
    move-exception v1

    goto :goto_3

    :catch_3
    move-exception v1

    goto :goto_2

    :catch_4
    move-exception v1

    goto :goto_1

    :catch_5
    move-exception v1

    goto :goto_0
.end method

.method constructor <init>(Lcom/android/providers/settings/SettingsProvider;Z)V
    .locals 3

    .prologue
    const/4 v2, -0x1

    const/4 v1, 0x0

    .line 120
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 110
    iput v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    .line 111
    sget-object v0, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    .line 112
    iput-object v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    .line 113
    iput-object v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    .line 114
    iput-object v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mValue:Ljava/lang/String;

    .line 115
    iput-object v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mPackageName:Ljava/lang/String;

    .line 116
    iput-object v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    .line 117
    iput v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    .line 121
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mProvider:Lcom/android/providers/settings/SettingsProvider;

    .line 122
    iput-boolean p2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mDumping:Z

    .line 123
    return-void
.end method

.method static dumpHelp(Ljava/io/PrintWriter;Z)V
    .locals 1

    .prologue
    .line 461
    if-eqz p1, :cond_0

    .line 462
    const-string/jumbo v0, "Settings provider dump options:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 463
    const-string/jumbo v0, "  [-h] [--proto]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 464
    const-string/jumbo v0, "  -h: print this help."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 465
    const-string/jumbo v0, "  --proto: dump as protobuf."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 485
    :goto_0
    return-void

    .line 467
    :cond_0
    const-string/jumbo v0, "Settings provider (settings) commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 468
    const-string/jumbo v0, "  help"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 469
    const-string/jumbo v0, "      Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 470
    const-string/jumbo v0, "  get [--user <USER_ID> | current] NAMESPACE KEY"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 471
    const-string/jumbo v0, "      Retrieve the current value of KEY."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 472
    const-string/jumbo v0, "  put [--user <USER_ID> | current] NAMESPACE KEY VALUE [TAG] [default]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 473
    const-string/jumbo v0, "      Change the contents of KEY to VALUE."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 474
    const-string/jumbo v0, "      TAG to associate with the setting."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 475
    const-string/jumbo v0, "      {default} to set as the default, case-insensitive only for global/secure namespace"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 476
    const-string/jumbo v0, "  delete NAMESPACE KEY"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 477
    const-string/jumbo v0, "      Delete the entry for KEY."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 478
    const-string/jumbo v0, "  reset [--user <USER_ID> | current] NAMESPACE {PACKAGE_NAME | RESET_MODE}"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 479
    const-string/jumbo v0, "      Reset the global/secure table for a package with mode."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 480
    const-string/jumbo v0, "      RESET_MODE is one of {untrusted_defaults, untrusted_clear, trusted_defaults}, case-insensitive"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 481
    const-string/jumbo v0, "  list NAMESPACE"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 482
    const-string/jumbo v0, "      Print all defined keys."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 483
    const-string/jumbo v0, "      NAMESPACE is one of {system, secure, global}, case-insensitive"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private listForUser(Landroid/content/IContentProvider;ILjava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/IContentProvider;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 308
    const-string/jumbo v0, "system"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v2, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    .line 312
    :cond_0
    :goto_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 313
    if-nez v2, :cond_3

    .line 314
    return-object v6

    .line 309
    :cond_1
    const-string/jumbo v0, "secure"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v2, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_0

    .line 310
    :cond_2
    const-string/jumbo v0, "global"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v2, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_0

    .line 317
    :cond_3
    :try_start_0
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resolveCallingPackage()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 318
    const/4 v5, 0x0

    move-object v0, p1

    .line 317
    invoke-interface/range {v0 .. v5}, Landroid/content/IContentProvider;->query(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 320
    :goto_1
    if-eqz v1, :cond_5

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 323
    :catchall_0
    move-exception v0

    .line 324
    if-eqz v1, :cond_4

    .line 325
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 323
    :cond_4
    throw v0
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 329
    :catch_0
    move-exception v0

    .line 330
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 324
    :cond_5
    if-eqz v1, :cond_6

    .line 325
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 328
    :cond_6
    invoke-static {v6}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 332
    return-object v6
.end method

.method public static resolveCallingPackage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 439
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 449
    const/4 v0, 0x0

    return-object v0

    .line 441
    :sswitch_0
    const-string/jumbo v0, "root"

    return-object v0

    .line 445
    :sswitch_1
    const-string/jumbo v0, "com.android.shell"

    return-object v0

    .line 439
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x7d0 -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method deleteForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)I
    .locals 4

    .prologue
    .line 396
    const-string/jumbo v0, "system"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 406
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resolveCallingPackage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {p1, v1, v0, v2, v3}, Landroid/content/IContentProvider;->delete(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 410
    return v0

    .line 397
    :cond_0
    const-string/jumbo v0, "secure"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p4}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    .line 398
    :cond_1
    const-string/jumbo v0, "global"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p4}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    .line 400
    :cond_2
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string/jumbo v1, "Invalid table; no delete performed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 401
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid table "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 407
    :catch_0
    move-exception v0

    .line 408
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method getForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 338
    const-string/jumbo v0, "system"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "GET_system"

    .line 348
    :goto_0
    :try_start_0
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 349
    const-string/jumbo v3, "_user"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 350
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resolveCallingPackage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v0, p4, v2}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 351
    if-eqz v0, :cond_3

    .line 352
    invoke-virtual {v0}, Landroid/os/Bundle;->getPairValue()Ljava/lang/String;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 357
    :goto_1
    return-object v0

    .line 339
    :cond_0
    const-string/jumbo v0, "secure"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string/jumbo v0, "GET_secure"

    goto :goto_0

    .line 340
    :cond_1
    const-string/jumbo v0, "global"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, "GET_global"

    goto :goto_0

    .line 342
    :cond_2
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string/jumbo v1, "Invalid table; no put performed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 343
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid table "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 354
    :catch_0
    move-exception v0

    .line 355
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_3
    move-object v0, v1

    goto :goto_1
.end method

.method public onCommand(Ljava/lang/String;)I
    .locals 9

    .prologue
    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v1, 0x1

    const/4 v6, -0x1

    const/4 v5, 0x0

    .line 127
    if-nez p1, :cond_0

    .line 128
    invoke-virtual {p0, p1}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    move v0, v8

    .line 136
    :cond_1
    const-string/jumbo v3, "--user"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 137
    iget v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    if-eq v3, v6, :cond_3

    move v1, v0

    .line 254
    :cond_2
    :goto_0
    if-nez v1, :cond_1c

    .line 255
    const-string/jumbo v0, "Bad arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 256
    return v6

    .line 141
    :cond_3
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 142
    const-string/jumbo v4, "current"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string/jumbo v4, "cur"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 143
    :cond_4
    iput v7, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    .line 252
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    move v1, v0

    goto :goto_0

    .line 145
    :cond_6
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    goto :goto_1

    .line 147
    :cond_7
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v4, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->UNSPECIFIED:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-ne v3, v4, :cond_d

    .line 148
    const-string/jumbo v3, "get"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 149
    sget-object v3, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    goto :goto_1

    .line 150
    :cond_8
    const-string/jumbo v3, "put"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 151
    sget-object v3, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->PUT:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    goto :goto_1

    .line 152
    :cond_9
    const-string/jumbo v3, "delete"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 153
    sget-object v3, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    goto :goto_1

    .line 154
    :cond_a
    const-string/jumbo v3, "list"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 155
    sget-object v3, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    goto :goto_1

    .line 156
    :cond_b
    const-string/jumbo v3, "reset"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 157
    sget-object v3, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    goto :goto_1

    .line 160
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Invalid command: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 161
    return v6

    .line 163
    :cond_d
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    if-nez v3, :cond_f

    .line 164
    const-string/jumbo v3, "system"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 165
    const-string/jumbo v3, "secure"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    .line 164
    if-eqz v3, :cond_e

    .line 166
    const-string/jumbo v3, "global"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    .line 164
    if-eqz v3, :cond_e

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Invalid namespace \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 168
    return v6

    .line 170
    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    .line 171
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v4, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-ne v3, v4, :cond_5

    goto/16 :goto_0

    .line 175
    :cond_f
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v4, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->RESET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-ne v3, v4, :cond_14

    .line 176
    const-string/jumbo v0, "untrusted_defaults"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 177
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    .line 198
    :goto_2
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_13

    move v0, v1

    .line 199
    goto/16 :goto_1

    .line 178
    :cond_10
    const-string/jumbo v0, "untrusted_clear"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 179
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    goto :goto_2

    .line 180
    :cond_11
    const-string/jumbo v0, "trusted_defaults"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 181
    const/4 v0, 0x4

    iput v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    goto :goto_2

    .line 183
    :cond_12
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mPackageName:Ljava/lang/String;

    .line 184
    iput v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    .line 185
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 188
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    .line 189
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 192
    const-string/jumbo v0, "Too many arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 193
    return v6

    .line 201
    :cond_13
    const-string/jumbo v0, "Too many arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 202
    return v6

    .line 204
    :cond_14
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v4, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->GET:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-eq v3, v4, :cond_15

    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v4, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-ne v3, v4, :cond_16

    .line 205
    :cond_15
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    .line 206
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 209
    const-string/jumbo v0, "Too many arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 210
    return v6

    .line 213
    :cond_16
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    if-nez v3, :cond_17

    .line 214
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    goto/16 :goto_1

    .line 216
    :cond_17
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mValue:Ljava/lang/String;

    if-nez v3, :cond_18

    .line 217
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mValue:Ljava/lang/String;

    move v0, v1

    .line 219
    goto/16 :goto_1

    .line 221
    :cond_18
    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    if-nez v3, :cond_1a

    .line 222
    iput-object p1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    .line 223
    const-string/jumbo v3, "default"

    iget-object v4, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 224
    iput-object v5, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    .line 225
    iput-boolean v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mMakeDefault:Z

    .line 226
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 229
    const-string/jumbo v0, "Too many arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 230
    return v6

    .line 234
    :cond_19
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    goto/16 :goto_0

    .line 239
    :cond_1a
    const-string/jumbo v0, "default"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 240
    const-string/jumbo v0, "Argument expected to be \'default\'"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 241
    return v6

    .line 243
    :cond_1b
    iput-boolean v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mMakeDefault:Z

    .line 244
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 247
    const-string/jumbo v0, "Too many arguments"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 248
    return v6

    .line 259
    :cond_1c
    iget v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    if-ne v0, v7, :cond_1d

    .line 261
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/app/IActivityManager;->getCurrentUser()Landroid/content/pm/UserInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    iput v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    :cond_1d
    iget v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    if-gez v0, :cond_1f

    .line 267
    iput v8, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    .line 272
    :cond_1e
    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mProvider:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    .line 273
    iget v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    if-nez v0, :cond_21

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "Invalid user: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 275
    return v6

    .line 262
    :catch_0
    move-exception v0

    .line 263
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 268
    :cond_1f
    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->DELETE:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-eq v0, v1, :cond_20

    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    sget-object v1, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->LIST:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    if-ne v0, v1, :cond_1e

    .line 269
    :cond_20
    const-string/jumbo v0, "--user not supported for delete and list."

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 270
    return v6

    .line 278
    :cond_21
    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mProvider:Lcom/android/providers/settings/SettingsProvider;

    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsProvider;->getIContentProvider()Landroid/content/IContentProvider;

    move-result-object v1

    .line 279
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    .line 280
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->-getcom-android-providers-settings-SettingsService$MyShellCommand$CommandVerbSwitchesValues()[I

    move-result-object v0

    iget-object v4, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mVerb:Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;

    invoke-virtual {v4}, Lcom/android/providers/settings/SettingsService$MyShellCommand$CommandVerb;->ordinal()I

    move-result v4

    aget v0, v0, v4

    packed-switch v0, :pswitch_data_0

    .line 300
    const-string/jumbo v0, "Unspecified command"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    return v6

    .line 282
    :pswitch_0
    iget v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    iget-object v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2, v4}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 304
    :cond_22
    :goto_3
    return v8

    .line 285
    :pswitch_1
    iget v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mValue:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mMakeDefault:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->putForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_3

    .line 288
    :pswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Deleted "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 289
    iget v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    iget-object v4, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mKey:Ljava/lang/String;

    invoke-virtual {p0, v1, v2, v4, v5}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->deleteForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 288
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 289
    const-string/jumbo v1, " rows"

    .line 288
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_3

    .line 292
    :pswitch_3
    iget v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    iget-object v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    invoke-direct {p0, v1, v0, v2}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->listForUser(Landroid/content/IContentProvider;ILjava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 293
    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 297
    :pswitch_4
    iget v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mUser:I

    iget-object v2, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTable:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mTag:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resetForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 280
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_1
        :pswitch_4
    .end packed-switch
.end method

.method public onHelp()V
    .locals 2

    .prologue
    .line 456
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 457
    iget-boolean v1, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mDumping:Z

    invoke-static {v0, v1}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->dumpHelp(Ljava/io/PrintWriter;Z)V

    .line 458
    return-void
.end method

.method putForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    .prologue
    .line 363
    const-string/jumbo v0, "system"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 364
    const-string/jumbo v0, "PUT_system"

    .line 365
    if-eqz p7, :cond_0

    .line 366
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    const-string/jumbo v2, "Ignored makeDefault - doesn\'t apply to system settings"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 368
    const/4 p7, 0x0

    .line 378
    :cond_0
    :goto_0
    :try_start_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 379
    const-string/jumbo v2, "value"

    invoke-virtual {v1, v2, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    const-string/jumbo v2, "_user"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 381
    if-eqz p6, :cond_1

    .line 382
    const-string/jumbo v2, "_tag"

    invoke-virtual {v1, v2, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    :cond_1
    if-eqz p7, :cond_2

    .line 385
    const-string/jumbo v2, "_make_default"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 387
    :cond_2
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resolveCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v0, p4, v1}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 391
    return-void

    .line 370
    :cond_3
    const-string/jumbo v0, "secure"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string/jumbo v0, "PUT_secure"

    goto :goto_0

    .line 371
    :cond_4
    const-string/jumbo v0, "global"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string/jumbo v0, "PUT_global"

    goto :goto_0

    .line 373
    :cond_5
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string/jumbo v1, "Invalid table; no put performed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 374
    return-void

    .line 388
    :catch_0
    move-exception v0

    .line 389
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method resetForUser(Landroid/content/IContentProvider;ILjava/lang/String;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 416
    const-string/jumbo v0, "secure"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string/jumbo v0, "RESET_secure"

    move-object v1, v0

    .line 424
    :goto_0
    :try_start_0
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 425
    const-string/jumbo v0, "_user"

    invoke-virtual {v2, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 426
    const-string/jumbo v0, "_reset_mode"

    iget v3, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mResetMode:I

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 427
    if-eqz p4, :cond_0

    .line 428
    const-string/jumbo v0, "_tag"

    invoke-virtual {v2, v0, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    :cond_0
    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mPackageName:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/providers/settings/SettingsService$MyShellCommand;->mPackageName:Ljava/lang/String;

    .line 431
    :goto_1
    const-string/jumbo v3, "_user"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 432
    const/4 v3, 0x0

    invoke-interface {p1, v0, v1, v3, v2}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 436
    return-void

    .line 417
    :cond_1
    const-string/jumbo v0, "global"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, "RESET_global"

    move-object v1, v0

    goto :goto_0

    .line 419
    :cond_2
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string/jumbo v1, "Invalid table; no reset performed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    return-void

    .line 430
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/android/providers/settings/SettingsService$MyShellCommand;->resolveCallingPackage()Ljava/lang/String;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_1

    .line 433
    :catch_0
    move-exception v0

    .line 434
    new-instance v1, Ljava/lang/RuntimeException;

    const-string/jumbo v2, "Failed in IPC"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
