.class public Lorg/alljoyn/bus/alljoyn/BundleDaemonService;
.super Landroid/app/Service;
.source "BundleDaemonService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BundleDaemonService"


# instance fields
.field private mArgv:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mConfig:Ljava/lang/String;

.field private thread:Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "daemon-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$100(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mConfig:Ljava/lang/String;

    return-object v0
.end method

.method public static native runDaemon([Ljava/lang/Object;Ljava/lang/String;)I
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    const-string v1, "ConnectSpec"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "BundleDaemonService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mThread.run() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    const-string v2, "BundleDaemon"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    const-string v2, "--config-service"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    const-string v2, "--nofork"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mArgv:Ljava/util/ArrayList;

    const-string v2, "--no-bt"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<busconfig>  <type>alljoyn</type>  <listen> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "</listen>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <listen>tcp:addr=0.0.0.0,port=0</listen>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <policy context=\"default\">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow send_interface=\"*\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow receive_interface=\"*\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow own=\"*\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow user=\"*\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow send_requested_reply=\"true\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <allow receive_requested_reply=\"true\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  </policy>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <limit name=\"auth_timeout\">32768</limit>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <limit name=\"max_incomplete_connections_tcp\">16</limit>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <limit name=\"max_completed_connections_tcp\">64</limit>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  <alljoyn module=\"ipns\">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    <property interfaces=\"*\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  </alljoyn>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "</busconfig>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->mConfig:Ljava/lang/String;

    const-string v1, "BundleDaemonService"

    const-string v2, "mThread.run(): returned from runDaemon().  Self-immolating."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;

    invoke-direct {v1, p0}, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;-><init>(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)V

    iput-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->thread:Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;

    iget-object v1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->thread:Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;

    invoke-virtual {v1}, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;->start()V

    const/4 v1, 0x2

    return v1
.end method
