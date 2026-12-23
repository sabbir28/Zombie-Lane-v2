.class Lcom/dchoc/AllJoynService$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/AllJoynService;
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

    iput-object p1, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): APPLICATION_QUIT_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->leaveSession()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->cancelAdvertise()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->unbindSession()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->releaseName()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->exit()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService;->stopSelf()V

    goto :goto_0

    :pswitch_1
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): USE_JOIN_CHANNEL_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->joinSession()V

    goto :goto_0

    :pswitch_2
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): USE_LEAVE_CHANNEL_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->leaveSession()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->cancelAdvertise()V

    goto :goto_0

    :pswitch_3
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): HOST_INIT_CHANNEL_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :pswitch_4
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): HOST_START_CHANNEL_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->requestName()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->bindSession()V

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->advertise()V

    goto/16 :goto_0

    :pswitch_6
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): HOST_STOP_CHANNEL_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$100(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$HostChannelState;

    move-result-object v0

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->cancelAdvertise()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->unbindSession()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->releaseName()V

    goto/16 :goto_0

    :pswitch_7
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mHandler.handleMessage(): OUTBOUND_CHANGED_EVENT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$1;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessages()V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_6
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method
