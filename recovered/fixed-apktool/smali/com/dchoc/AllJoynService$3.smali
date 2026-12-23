.class Lcom/dchoc/AllJoynService$3;
.super Lorg/alljoyn/bus/SessionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/AllJoynService;->doJoinSession()V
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

    iput-object p1, p0, Lcom/dchoc/AllJoynService$3;->this$0:Lcom/dchoc/AllJoynService;

    invoke-direct {p0}, Lorg/alljoyn/bus/SessionListener;-><init>()V

    return-void
.end method


# virtual methods
.method public sessionLost(I)V
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BusListener.sessionLost("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x6b

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$3;->this$0:Lcom/dchoc/AllJoynService;

    sget-object v1, Lcom/dchoc/AllJoynService$UseChannelState;->IDLE:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-static {v0, v1}, Lcom/dchoc/AllJoynService;->access$1802(Lcom/dchoc/AllJoynService;Lcom/dchoc/AllJoynService$UseChannelState;)Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$3;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$1800(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$UseChannelState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->useSetChannelState(Lcom/dchoc/AllJoynService$UseChannelState;)V

    return-void
.end method
