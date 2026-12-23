.class Lorg/alljoyn/bus/alljoyn/DaemonInit$InitThread;
.super Ljava/lang/Thread;
.source "DaemonInit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/alljoyn/DaemonInit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InitThread"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Lorg/alljoyn/bus/alljoyn/DaemonInit;->access$000()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/alljoyn/bus/alljoyn/DaemonInit;->PrepareDaemon(Landroid/content/Context;)Z

    const/4 v0, 0x0

    invoke-static {v0}, Lorg/alljoyn/bus/alljoyn/DaemonInit;->access$102(Z)Z

    return-void
.end method
