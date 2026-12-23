.class public Lcom/dchoc/AlljoynBridge;
.super Ljava/lang/Object;


# static fields
.field public static final ALLJOYN_CONNECTING_SUB_STATE_DISPLAYING_LIST:I = 0x2

.field public static final ALLJOYN_CONNECTING_SUB_STATE_NONE:I = -0x1

.field public static final ALLJOYN_CONNECTING_SUB_STATE_OTHER_USER_DECLINED:I = 0x5

.field public static final ALLJOYN_CONNECTING_SUB_STATE_REQUESTING_CONFIRMATION:I = 0x4

.field public static final ALLJOYN_CONNECTING_SUB_STATE_STARTING_SERVICE:I = 0x0

.field public static final ALLJOYN_CONNECTING_SUB_STATE_WAITING_FOR_OTHER_PLAYERS:I = 0x1

.field public static final ALLJOYN_CONNECTING_SUB_STATE_WAITING_FOR_OTHER_USER_RESPONSE:I = 0x3

.field public static final APPLICATION_QUIT_EVENT:Ljava/lang/String; = "APPLICATION_QUIT_EVENT"

.field public static final ERROR_CODE_ADVERTISE:I = 0x69

.field public static final ERROR_CODE_BIND_SESSION:I = 0x68

.field public static final ERROR_CODE_CANCEL_ADVERTISE:I = 0x6a

.field public static final ERROR_CODE_CONNECTION:I = 0x65

.field public static final ERROR_CODE_JOIN_SESSION:I = 0x6c

.field public static final ERROR_CODE_REQUEST_NAME:I = 0x67

.field public static final ERROR_CODE_SEND_MESSAGES:I = 0x6d

.field public static final ERROR_CODE_SESSION_LOST:I = 0x6b

.field public static final ERROR_CODE_START_DISCOVERY:I = 0x66

.field public static final HOST_ADVERTISE_CHANNEL_EVENT:Ljava/lang/String; = "HOST_ADVERTISE_CHANNEL_EVENT"

.field public static final HOST_INIT_CHANNEL_EVENT:Ljava/lang/String; = "HOST_INIT_CHANNEL_EVENT"

.field public static final HOST_START_CHANNEL_EVENT:Ljava/lang/String; = "HOST_START_CHANNEL_EVENT"

.field public static final HOST_STOP_CHANNEL_EVENT:Ljava/lang/String; = "HOST_STOP_CHANNEL_EVENT"

.field public static final OUTBOUND_CHANGED_EVENT:Ljava/lang/String; = "OUTBOUND_CHANGED_EVENT"

.field public static final OUTBOUND_MAX:I = 0x5

.field public static final USE_JOIN_CHANNEL_EVENT:Ljava/lang/String; = "USE_JOIN_CHANNEL_EVENT"

.field public static final USE_LEAVE_CHANNEL_EVENT:Ljava/lang/String; = "USE_LEAVE_CHANNEL_EVENT"

.field private static addNeighbourToHUD:Z

.field public static channelStarted:Z

.field private static instance:Lcom/dchoc/AlljoynBridge;


# instance fields
.field private alljoynServiceInstance:Lcom/dchoc/AllJoynService;

.field private clientChannelName:Ljava/lang/String;

.field private connectingSubState:I

.field private connectionState:I

.field private hostChannelName:Ljava/lang/String;

.field private mChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

.field private mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mOutbound:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field private mRunningService:Landroid/content/ComponentName;

.field private mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/AlljoynBridge;->instance:Lcom/dchoc/AlljoynBridge;

    sput-boolean v1, Lcom/dchoc/AlljoynBridge;->channelStarted:Z

    sput-boolean v1, Lcom/dchoc/AlljoynBridge;->addNeighbourToHUD:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->IDLE:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v1, p0, Lcom/dchoc/AlljoynBridge;->mRunningService:Landroid/content/ComponentName;

    iput-object v1, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/AlljoynBridge;->connectingSubState:I

    return-void
.end method

.method static synthetic access$000(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removeWaitingForDevicesDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removePlayerListDialog()V

    return-void
.end method

.method static synthetic access$200(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removeWaitingForOtherPlayerResponseDialog()V

    return-void
.end method

.method static synthetic access$300(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removeRequestConfirmationDialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removeOtherPlayerDeclinedDialog()V

    return-void
.end method

.method private addAsNeighbour(Ljava/lang/String;)V
    .locals 8

    const/4 v7, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "AB$addAsNeighbor return channel == null || hostChannelName == null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return-void

    :cond_3
    const/16 v0, 0x5f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-static {v3}, Lcom/dchoc/AlljoynBridge;->setAddNeighbourToHUD(Z)V

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/dchoc/windows/WindowSocial;

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x786

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    invoke-virtual {v6, v0}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getGifts()Ljava/util/Vector;

    move-result-object v2

    move v1, v7

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0, v7}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/idead/player/NeighborGift;->setCountdown(J)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static getAddNeighbourToHUD()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/AlljoynBridge;->addNeighbourToHUD:Z

    return v0
.end method

.method private getHandler()Landroid/os/Handler;
    .locals 1

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/dchoc/DCiDead;

    invoke-virtual {v0}, Lcom/dchoc/DCiDead;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/dchoc/AlljoynBridge;
    .locals 1

    sget-object v0, Lcom/dchoc/AlljoynBridge;->instance:Lcom/dchoc/AlljoynBridge;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/AlljoynBridge;

    invoke-direct {v0}, Lcom/dchoc/AlljoynBridge;-><init>()V

    sput-object v0, Lcom/dchoc/AlljoynBridge;->instance:Lcom/dchoc/AlljoynBridge;

    :cond_0
    sget-object v0, Lcom/dchoc/AlljoynBridge;->instance:Lcom/dchoc/AlljoynBridge;

    return-object v0
.end method

.method private initConnection()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->isServiceStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostStartChannel()V

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V

    goto :goto_0
.end method

.method private isNeighbour(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private removeOtherPlayerDeclinedDialog()V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private removePlayerListDialog()V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private removeRequestConfirmationDialog()V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private removeWaitingForDevicesDialog()V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private removeWaitingForOtherPlayerResponseDialog()V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public static setAddNeighbourToHUD(Z)V
    .locals 0

    sput-boolean p0, Lcom/dchoc/AlljoynBridge;->addNeighbourToHUD:Z

    return-void
.end method

.method private setConnectingSubState(I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/AlljoynBridge;->connectingSubState:I

    return-void

    :pswitch_0
    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->startService()V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :pswitch_2
    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :pswitch_3
    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendConfirmationRequest()V

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :pswitch_4
    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :pswitch_5
    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public declared-synchronized addFoundChannel(Ljava/lang/String;)V
    .locals 8

    const/4 v5, 0x1

    monitor-enter p0

    const/16 v0, 0x8

    const/16 v1, 0x5f

    :try_start_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/16 v2, 0x5f

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/16 v3, 0x2e

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const-string v4, ""

    const-string v4, ""

    const-string v4, ""

    const-string v4, ""

    if-eq v1, v2, :cond_3

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "(first_ != last_) channel.substring(last_ + 1) "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " hostChannelName "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v2, 0x1

    add-int v5, v2, v0

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    iget-object v6, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    const/16 v7, 0x5f

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p1, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DEMO.AllJoynService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "trimmedChannelHost "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " DCiDead.getNeighboursNames() "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighboursNames()Ljava/util/HashMap;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighboursNames()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    add-int/lit8 v0, v3, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "gift"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x74

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Gift"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AB$AddFoundChannel giftId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0, v1, v6}, Lcom/dchoc/AlljoynBridge;->showNeighbourSendGift(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    const-string v1, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Lcom/dchoc/AlljoynBridge;->showNeighbourVisit(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighborCharacter(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    :try_start_2
    invoke-virtual {p0, v0, v2}, Lcom/dchoc/AlljoynBridge;->showNeighbourHelp(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Lcom/dchoc/AlljoynBridge;->queueAddNeighbourRequest(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p1}, Lcom/dchoc/AlljoynBridge;->useSetChannelName(Ljava/lang/String;)V

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    if-ne v0, v5, :cond_0

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectingSubState:I

    if-ne v0, v5, :cond_0

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public declared-synchronized addOutboundItem([B)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "OUTBOUND_CHANGED_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public alljoynError(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    return-void

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public askConfirmation()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V

    return-void
.end method

.method public declared-synchronized checkForAvailablePlayersAndSetSubState()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public connectionAccepted()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->removeWaitingForOtherPlayerResponseDialog()V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectionState(I)V

    return-void
.end method

.method public connectionRejected()V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V

    return-void
.end method

.method public createOtherPlayerDeclinedDialog()Landroid/app/Dialog;
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    const-string v1, " createOtherPlayerDeclinedDialog "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f03000f

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f050027

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, " has declined your request."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f050028

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/AlljoynBridge$7;

    invoke-direct {v2, p0, v0}, Lcom/dchoc/AlljoynBridge$7;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method public createPlayerListDialog()Landroid/app/Dialog;
    .locals 6

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createPlayerListDialog()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v1, 0x7f030013

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->setContentView(I)V

    new-instance v3, Landroid/widget/ArrayAdapter;

    const v1, 0x7f030012

    const v4, 0x7f05002e

    invoke-direct {v3, v0, v1, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II)V

    const v0, 0x7f050030

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->getFoundChannels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v5, 0x2e

    invoke-virtual {v1, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    if-ltz v5, :cond_0

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    new-instance v1, Lcom/dchoc/AlljoynBridge$2;

    invoke-direct {v1, p0, v0}, Lcom/dchoc/AlljoynBridge$2;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f050031

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/dchoc/AlljoynBridge$3;

    invoke-direct {v1, p0}, Lcom/dchoc/AlljoynBridge$3;-><init>(Lcom/dchoc/AlljoynBridge;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v2
.end method

.method public createRequestConfirmationDialog()Landroid/app/Dialog;
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    const-string v1, " createRequestConfirmationDialog "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030011

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f05002b

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, " want to initiate playing session"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f05002d

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/AlljoynBridge$5;

    invoke-direct {v2, p0, v0}, Lcom/dchoc/AlljoynBridge$5;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f05002c

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/AlljoynBridge$6;

    invoke-direct {v2, p0, v0}, Lcom/dchoc/AlljoynBridge$6;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method public createWaitingForDevicesDialog()Landroid/app/Dialog;
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    const-string v1, " createWaitingForDevicesDialog "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030014

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f050034

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/AlljoynBridge$1;

    invoke-direct {v2, p0, v0}, Lcom/dchoc/AlljoynBridge$1;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method public createWaitingForOtherPlayerResponseDialog()Landroid/app/Dialog;
    .locals 4

    const-string v0, "DEMO.AllJoynService"

    const-string v1, " createWaitingForOtherPlayerResponseDialog "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030015

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f050035

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Waiting for response from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->useGetChannelName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f050036

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/AlljoynBridge$4;

    invoke-direct {v2, p0, v0}, Lcom/dchoc/AlljoynBridge$4;-><init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method public getAllJoynServiceInstance()Lcom/dchoc/AllJoynService;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    return-object v0
.end method

.method public getConnectionState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    return v0
.end method

.method public declared-synchronized getFoundChannels()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_0
    monitor-exit p0

    return-object v1
.end method

.method public declared-synchronized getOutboundItem()[B
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mOutbound:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized hostAdvertiseChannel()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "HOST_ADVERTISE_CHANNEL_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostGetChannelName()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostGetChannelState()Lcom/dchoc/AllJoynService$HostChannelState;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostSetChannelName(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AB$hostSetChannelName name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge;->hostChannelName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/dchoc/AlljoynBridge;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/AlljoynBridge;->useSetChannelName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->useJoinChannel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostStartChannel()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    sput-boolean v0, Lcom/dchoc/AlljoynBridge;->channelStarted:Z

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "HOST_START_CHANNEL_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hostStopChannel()V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostGetChannelState()Lcom/dchoc/AllJoynService$HostChannelState;

    move-result-object v0

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostGetChannelState()Lcom/dchoc/AllJoynService$HostChannelState;

    move-result-object v0

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "HOST_STOP_CHANNEL_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isAnyRequestPending()V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->isNeighbour(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->addAsNeighbour(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public isServiceStarted()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mRunningService:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public killConnection()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectionState(I)V

    return-void
.end method

.method public declared-synchronized newRemoteUserMessage(Ljava/lang/String;[B)V
    .locals 1

    monitor-enter p0

    :try_start_0
    array-length v0, p2

    invoke-static {p2, v0}, Lcom/dchoc/AlljoynConnection;->receivedData([BI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public queueAddNeighbourRequest(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mNeighbourChannels:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized removeChannel(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_1
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized removeFoundChannel(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/dchoc/AlljoynBridge;->removeChannel(Ljava/lang/String;)V

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectingSubState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->checkForAvailablePlayersAndSetSubState()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public requestCancelled()V
    .locals 0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->checkForAvailablePlayersAndSetSubState()V

    return-void
.end method

.method public sessionQuit()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "APPLICATION_QUIT_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService;->onDestroy()V

    return-void
.end method

.method public setAlljoynServiceInstance(Lcom/dchoc/AllJoynService;)V
    .locals 2

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectingSubState:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->initConnection()V

    :cond_0
    return-void
.end method

.method public setConnectionState(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    return-void

    :pswitch_0
    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostStopChannel()V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0}, Lcom/dchoc/AlljoynBridge;->initConnection()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public showNeighbourHelp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/dchoc/DCiDead;->getAlljoynHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "name"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "action"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public showNeighbourSendGift(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/dchoc/DCiDead;->getAlljoynHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "name"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "giftId"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "neighborID"

    invoke-virtual {v2, v3, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public showNeighbourVisit(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/dchoc/DCiDead;->getAlljoynHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "name"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public showNewNeighbourToast(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/dchoc/AlljoynBridge;->setAddNeighbourToHUD(Z)V

    invoke-static {}, Lcom/dchoc/DCiDead;->getAlljoynHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "name"

    invoke-virtual {v2, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "dcgid"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public startService()V
    .locals 3

    invoke-static {}, Lcom/dchoc/compat/Compat;->isAllJoynAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mRunningService:Landroid/content/ComponentName;

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/IFAndroidHelper;->getCurrentApplicationInstance()Landroid/app/Application;

    move-result-object v1

    const-class v2, Lcom/dchoc/AllJoynService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/IFAndroidHelper;->getCurrentApplicationInstance()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Application;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/AlljoynBridge;->mRunningService:Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mRunningService:Landroid/content/ComponentName;

    if-nez v0, :cond_0

    :cond_0
    return-void
.end method

.method public declared-synchronized useGetChannelName()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->clientChannelName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized useGetChannelState()Lcom/dchoc/AllJoynService$UseChannelState;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized useJoinChannel()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "USE_JOIN_CHANNEL_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized useLeaveChannel()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/AlljoynBridge;->alljoynServiceInstance:Lcom/dchoc/AllJoynService;

    const-string v1, "USE_LEAVE_CHANNEL_EVENT"

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService;->update(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized useSetChannelName(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AB$useSetChannelName name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge;->clientChannelName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized useSetChannelState(Lcom/dchoc/AllJoynService$UseChannelState;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/dchoc/AlljoynBridge;->connectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->JOINED:Lcom/dchoc/AllJoynService$UseChannelState;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->useGetChannelName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "In join session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/AlljoynBridge;->setConnectingSubState(I)V

    :cond_0
    iput-object p1, p0, Lcom/dchoc/AlljoynBridge;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
