.class Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;
.super Ljava/lang/Thread;
.source "BundleDaemonService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/alljoyn/BundleDaemonService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BundleDaemonThread"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/alljoyn/bus/alljoyn/BundleDaemonService;


# direct methods
.method constructor <init>(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)V
    .locals 0

    iput-object p1, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;->this$0:Lorg/alljoyn/bus/alljoyn/BundleDaemonService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v2, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;->this$0:Lorg/alljoyn/bus/alljoyn/BundleDaemonService;

    const-string/jumbo v3, "wifi"

    invoke-virtual {v2, v3}, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    const-string v2, "BundleDaemonService"

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    iget-object v2, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;->this$0:Lorg/alljoyn/bus/alljoyn/BundleDaemonService;

    invoke-static {v2}, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->access$000(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lorg/alljoyn/bus/alljoyn/BundleDaemonService$BundleDaemonThread;->this$0:Lorg/alljoyn/bus/alljoyn/BundleDaemonService;

    invoke-static {v3}, Lorg/alljoyn/bus/alljoyn/BundleDaemonService;->access$100(Lorg/alljoyn/bus/alljoyn/BundleDaemonService;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/alljoyn/bus/alljoyn/AllJoynDaemon;->runDaemon([Ljava/lang/Object;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    return-void
.end method
