.class public final Lcom/dchoc/AllJoynService$BackgroundHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/AllJoynService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "BackgroundHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/AllJoynService;


# direct methods
.method public constructor <init>(Lcom/dchoc/AllJoynService;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public advertise()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.advertise()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public bindSession()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.bindSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public cancelAdvertise()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.cancelAdvertise()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public cancelDiscovery()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.stopDiscovery()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public connect()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.connect()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public disconnect()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.disconnect()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public exit()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.exit()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$200(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$300(Lcom/dchoc/AllJoynService;)Z

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$400(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$500(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$600(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$700(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_6
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$800(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_7
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$900(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_8
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1000(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_9
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1100(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_a
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1200(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_b
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1300(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_c
    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$1400(Lcom/dchoc/AllJoynService;)V

    goto :goto_0

    :pswitch_d
    invoke-virtual {p0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
    .end packed-switch
.end method

.method public joinSession()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.joinSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public leaveSession()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.leaveSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public releaseName()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.releaseName()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public requestName()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.requestName()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessages()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.sendMessages()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public startDiscovery()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.startDiscovery()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public unbindSession()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "mBackgroundHandler.unbindSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v0}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BackgroundHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService$BackgroundHandler;->this$0:Lcom/dchoc/AllJoynService;

    invoke-static {v1}, Lcom/dchoc/AllJoynService;->access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
