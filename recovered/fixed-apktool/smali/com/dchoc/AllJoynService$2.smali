.class Lcom/dchoc/AllJoynService$2;
.super Lorg/alljoyn/bus/SessionPortListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/AllJoynService;->doBindSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/AllJoynService;


# direct methods
.method constructor <init>(Lcom/dchoc/AllJoynService;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    invoke-direct {p0}, Lorg/alljoyn/bus/SessionPortListener;-><init>()V

    return-void
.end method


# virtual methods
.method public acceptSessionJoiner(SLjava/lang/String;Lorg/alljoyn/bus/SessionOpts;)Z
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SessionPortListener.acceptSessionJoiner("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Lorg/alljoyn/bus/SessionOpts;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x1b

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "acceptSessionJoiner FALSE sessionJoined WON\'T be called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public sessionJoined(SILjava/lang/String;)V
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SessionPortListener.sessionJoined("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SessionPortListener.sessionJoined("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {v0, v1}, Lcom/dchoc/AllJoynService;->access$102(Lcom/dchoc/AllJoynService;Lcom/dchoc/AllJoynService$HostChannelState;)Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$100(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$HostChannelState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    iput p2, v0, Lcom/dchoc/AllJoynService;->mHostSessionId:I

    new-instance v0, Lorg/alljoyn/bus/SignalEmitter;

    iget-object v1, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$1600(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$SyncService;

    move-result-object v1

    sget-object v2, Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;->Off:Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;

    invoke-direct {v0, v1, p2, v2}, Lorg/alljoyn/bus/SignalEmitter;-><init>(Lorg/alljoyn/bus/BusObject;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V

    iget-object v1, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    const-class v2, Lcom/dchoc/AlljoynSyncInterface;

    invoke-virtual {v0, v2}, Lorg/alljoyn/bus/SignalEmitter;->getInterface(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/AlljoynSyncInterface;

    iput-object v0, v1, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    iget-object v0, p0, Lcom/dchoc/AllJoynService$2;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1700(Lcom/dchoc/AllJoynService;)Lorg/alljoyn/bus/BusAttachment;

    move-result-object v0

    new-instance v1, Lcom/dchoc/AllJoynService$2$1;

    invoke-direct {v1, p0}, Lcom/dchoc/AllJoynService$2$1;-><init>(Lcom/dchoc/AllJoynService$2;)V

    invoke-virtual {v0, p2, v1}, Lorg/alljoyn/bus/BusAttachment;->setSessionListener(ILorg/alljoyn/bus/SessionListener;)Lorg/alljoyn/bus/Status;

    return-void
.end method
