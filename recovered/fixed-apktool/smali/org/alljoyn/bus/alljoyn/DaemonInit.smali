.class public Lorg/alljoyn/bus/alljoyn/DaemonInit;
.super Ljava/lang/Object;
.source "DaemonInit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DaemonInit"

.field private static sContext:Landroid/content/Context;

.field private static sDaemonInited:Z

.field private static sInitThread:Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;

.field private static sIniting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sIniting:Z

    sput-boolean v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static IsDaemonInited()Z
    .locals 1

    sget-boolean v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z

    return v0
.end method

.method public static PrepareDaemon(Landroid/content/Context;)Z
    .locals 15

    const/16 v1, 0x64

    const/16 v0, 0xa

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v4, Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Receive:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    invoke-direct {v4, v12, v13}, Lorg/alljoyn/bus/BusAttachment;-><init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V

    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->connect()Lorg/alljoyn/bus/Status;

    move-result-object v11

    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->release()V

    sget-object v12, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v12, v11, :cond_0

    const-string v12, "DaemonInit"

    const-string v13, "Daemon Service is already Running."

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v12, 0x1

    sput-boolean v12, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z

    const/4 v12, 0x1

    :goto_0
    return v12

    :cond_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v12, "org.alljoyn.bus.START_DAEMON"

    invoke-virtual {v2, v12}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v9, 0x1

    invoke-virtual {p0, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v12

    if-nez v12, :cond_1

    const/4 v9, 0x0

    :cond_1
    move v6, v0

    move-object v5, v4

    :goto_1
    if-eqz v9, :cond_2

    if-lez v6, :cond_2

    int-to-long v12, v1

    :try_start_0
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v6, v6, -0x1

    new-instance v4, Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Receive:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    invoke-direct {v4, v12, v13}, Lorg/alljoyn/bus/BusAttachment;-><init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->connect()Lorg/alljoyn/bus/Status;

    move-result-object v11

    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->release()V

    sget-object v12, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v12, v11, :cond_6

    const-string v12, "DaemonInit"

    const-string v13, "APK daemon service is running."

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v12, 0x1

    sput-boolean v12, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3

    const/4 v12, 0x1

    goto :goto_0

    :cond_2
    move-object v4, v5

    :goto_2
    new-instance v3, Landroid/content/Intent;

    const-class v12, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;

    invoke-direct {v3, p0, v12}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "unix:abstract=alljoyn-"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v12, "ConnectSpec"

    invoke-virtual {v3, v12, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v12

    if-nez v12, :cond_3

    const/4 v9, 0x0

    :goto_3
    move v6, v0

    move-object v5, v4

    :goto_4
    if-eqz v9, :cond_4

    if-lez v6, :cond_4

    int-to-long v12, v1

    :try_start_2
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v6, v6, -0x1

    new-instance v4, Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Receive:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    invoke-direct {v4, v12, v13}, Lorg/alljoyn/bus/BusAttachment;-><init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->connect()Lorg/alljoyn/bus/Status;

    move-result-object v11

    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->release()V

    sget-object v12, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v12, v11, :cond_5

    const-string v12, "DaemonInit"

    const-string v13, "Bundled daemon service is running."

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Lorg/alljoyn/bus/BusAttachment;->disconnect()V

    const/4 v12, 0x1

    sput-boolean v12, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    const/4 v12, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v7

    move-object v4, v5

    :goto_5
    const-string v12, "DaemonInit"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "PrepareDaemon: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v7}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    const/4 v9, 0x1

    goto :goto_3

    :cond_4
    move-object v4, v5

    :goto_6
    const-string v12, "DaemonInit"

    const-string v13, "No daemon service is available."

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v12, 0x1

    sput-boolean v12, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sDaemonInited:Z

    const/4 v12, 0x0

    goto/16 :goto_0

    :catch_1
    move-exception v7

    move-object v4, v5

    :goto_7
    const-string v12, "DaemonInit"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "PrepareDaemon: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v7}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :catch_2
    move-exception v7

    goto :goto_7

    :catch_3
    move-exception v7

    goto :goto_5

    :cond_5
    move-object v5, v4

    goto/16 :goto_4

    :cond_6
    move-object v5, v4

    goto/16 :goto_1
.end method

.method public static PrepareDaemonAsync(Landroid/content/Context;)V
    .locals 1

    sget-boolean v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sIniting:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;

    invoke-direct {v0}, Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;-><init>()V

    sput-object v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sInitThread:Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sContext:Landroid/content/Context;

    sget-object v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sInitThread:Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;

    invoke-virtual {v0}, Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;->start()V

    const/4 v0, 0x1

    sput-boolean v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sIniting:Z

    goto :goto_0
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    sget-object v0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    sput-boolean p0, Lorg/alljoyn/bus/alljoyn/DaemonInit;->sIniting:Z

    return p0
.end method
