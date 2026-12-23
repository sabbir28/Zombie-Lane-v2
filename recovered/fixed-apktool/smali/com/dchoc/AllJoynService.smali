.class public Lcom/dchoc/AllJoynService;
.super Landroid/app/Service;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final ADVERTISE:I = 0xa

.field private static final BIND_SESSION:I = 0x8

.field private static final CANCEL_ADVERTISE:I = 0xb

.field private static final CANCEL_DISCOVERY:I = 0x5

.field private static final CONNECT:I = 0x2

.field private static final CONTACT_PORT:S = 0x1bs

.field private static final DISCONNECT:I = 0x3

.field private static final EXIT:I = 0x1

.field private static final HANDLE_APPLICATION_QUIT_EVENT:I = 0x0

.field private static final HANDLE_HOST_ADVERTISE_CHANNEL_EVENT:I = 0x7

.field private static final HANDLE_HOST_INIT_CHANNEL_EVENT:I = 0x3

.field private static final HANDLE_HOST_START_CHANNEL_EVENT:I = 0x4

.field private static final HANDLE_HOST_STOP_CHANNEL_EVENT:I = 0x5

.field private static final HANDLE_OUTBOUND_CHANGED_EVENT:I = 0x6

.field private static final HANDLE_USE_JOIN_CHANNEL_EVENT:I = 0x1

.field private static final HANDLE_USE_LEAVE_CHANNEL_EVENT:I = 0x2

.field private static final JOIN_SESSION:I = 0xc

.field private static final LEAVE_SESSION:I = 0xd

.field public static final NAME_PREFIX:Ljava/lang/String; = "com.dchoc.adead"

.field private static final OBJECT_PATH:Ljava/lang/String; = "/adead"

.field private static final RELEASE_NAME:I = 0x7

.field private static final REQUEST_NAME:I = 0x6

.field private static final SEND_MESSAGES:I = 0xe

.field private static final START_DISCOVERY:I = 0x4

.field public static final TAG:Ljava/lang/String; = "DEMO.AllJoynService"

.field private static final UNBIND_SESSION:I = 0x9


# instance fields
.field private mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

.field private mBus:Lorg/alljoyn/bus/BusAttachment;

.field private mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

.field private mBusListener:Lcom/dchoc/AllJoynService$SyncBusListener;

.field private mHandler:Landroid/os/Handler;

.field private mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

.field mHostSessionId:I

.field mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

.field mJoinedToSelf:Z

.field mSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

.field private mSyncService:Lcom/dchoc/AllJoynService$SyncService;

.field private mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

.field mUseSessionId:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-class v0, Lcom/dchoc/AllJoynService;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "System.loadLibrary(\"alljoyn_java\") is started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "alljoyn_java"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "System.loadLibrary(\"alljoyn_java\") is completed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>()V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lcom/dchoc/AllJoynService$1;

    invoke-direct {v0, p0}, Lcom/dchoc/AllJoynService$1;-><init>(Lcom/dchoc/AllJoynService;)V

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->IDLE:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v3, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    new-instance v0, Lorg/alljoyn/bus/BusAttachment;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Receive:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    invoke-direct {v0, v1, v2}, Lorg/alljoyn/bus/BusAttachment;-><init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    new-instance v0, Lcom/dchoc/AllJoynService$SyncBusListener;

    invoke-direct {v0, p0, v3}, Lcom/dchoc/AllJoynService$SyncBusListener;-><init>(Lcom/dchoc/AllJoynService;Lcom/dchoc/AllJoynService$1;)V

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusListener:Lcom/dchoc/AllJoynService$SyncBusListener;

    iput v4, p0, Lcom/dchoc/AllJoynService;->mHostSessionId:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    iput-object v3, p0, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    iput-object v3, p0, Lcom/dchoc/AllJoynService;->mSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    iput v4, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    new-instance v0, Lcom/dchoc/AllJoynService$SyncService;

    invoke-direct {v0, p0}, Lcom/dchoc/AllJoynService$SyncService;-><init>(Lcom/dchoc/AllJoynService;)V

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mSyncService:Lcom/dchoc/AllJoynService$SyncService;

    return-void
.end method

.method static synthetic access$000(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$BackgroundHandler;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    return-object v0
.end method

.method static synthetic access$100(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$HostChannelState;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doAdvertise()V

    return-void
.end method

.method static synthetic access$102(Lcom/dchoc/AllJoynService;Lcom/dchoc/AllJoynService$HostChannelState;)Lcom/dchoc/AllJoynService$HostChannelState;
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doCancelAdvertise()V

    return-void
.end method

.method static synthetic access$1200(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doJoinSession()V

    return-void
.end method

.method static synthetic access$1300(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doLeaveSession()V

    return-void
.end method

.method static synthetic access$1400(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doSendMessages()V

    return-void
.end method

.method static synthetic access$1600(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$SyncService;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mSyncService:Lcom/dchoc/AllJoynService$SyncService;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/dchoc/AllJoynService;)Lorg/alljoyn/bus/BusAttachment;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/dchoc/AllJoynService;)Lcom/dchoc/AllJoynService$UseChannelState;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    return-object v0
.end method

.method static synthetic access$1802(Lcom/dchoc/AllJoynService;Lcom/dchoc/AllJoynService$UseChannelState;)Lcom/dchoc/AllJoynService$UseChannelState;
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    return-object p1
.end method

.method static synthetic access$200(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doConnect()V

    return-void
.end method

.method static synthetic access$300(Lcom/dchoc/AllJoynService;)Z
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doDisconnect()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doStartDiscovery()V

    return-void
.end method

.method static synthetic access$500(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doStopDiscovery()V

    return-void
.end method

.method static synthetic access$600(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doRequestName()V

    return-void
.end method

.method static synthetic access$700(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doReleaseName()V

    return-void
.end method

.method static synthetic access$800(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doBindSession()V

    return-void
.end method

.method static synthetic access$900(Lcom/dchoc/AllJoynService;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->doUnbindSession()V

    return-void
.end method

.method private doAdvertise()V
    .locals 4

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doAdvertise()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doAdvertise wellKnownName "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mBus.getUniqueName() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v3}, Lorg/alljoyn/bus/BusAttachment;->getUniqueName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/alljoyn/bus/BusAttachment;->advertiseName(Ljava/lang/String;S)Lorg/alljoyn/bus/Status;

    move-result-object v0

    const-string v1, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doAdvertise status "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x69

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0
.end method

.method private doBindSession()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, -0x1

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doBindSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lorg/alljoyn/bus/Mutable$ShortValue;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Lorg/alljoyn/bus/Mutable$ShortValue;-><init>(S)V

    new-instance v1, Lorg/alljoyn/bus/SessionOpts;

    invoke-direct {v1, v3, v3, v2, v2}, Lorg/alljoyn/bus/SessionOpts;-><init>(BZBS)V

    iget-object v2, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    new-instance v3, Lcom/dchoc/AllJoynService$2;

    invoke-direct {v3, p0}, Lcom/dchoc/AllJoynService$2;-><init>(Lcom/dchoc/AllJoynService;)V

    invoke-virtual {v2, v0, v1, v3}, Lorg/alljoyn/bus/BusAttachment;->bindSessionPort(Lorg/alljoyn/bus/Mutable$ShortValue;Lorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionPortListener;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->BOUND:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x68

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0
.end method

.method private doCancelAdvertise()V
    .locals 5

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doCancelAdvertise()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/alljoyn/bus/BusAttachment;->cancelAdvertiseName(Ljava/lang/String;S)Lorg/alljoyn/bus/Status;

    move-result-object v1

    const-string v2, "DEMO.AllJoynService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cancelling wellKnownName "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x6a

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->BOUND:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    goto :goto_0
.end method

.method private doConnect()V
    .locals 4

    const/16 v3, 0x65

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doConnect()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-static {v0}, Lorg/alljoyn/bus/alljoyn/DaemonInit;->PrepareDaemon(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->useOSLogging(Z)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const-string v1, "ALLJOYN_JAVA"

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lorg/alljoyn/bus/BusAttachment;->setDebugLevel(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBusListener:Lcom/dchoc/AllJoynService$SyncBusListener;

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->registerBusListener(Lorg/alljoyn/bus/BusListener;)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mSyncService:Lcom/dchoc/AllJoynService$SyncService;

    const-string v2, "/adead"

    invoke-virtual {v0, v1, v2}, Lorg/alljoyn/bus/BusAttachment;->registerBusObject(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v1, v0, :cond_1

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v0}, Lorg/alljoyn/bus/BusAttachment;->connect()Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_2

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v0, p0}, Lorg/alljoyn/bus/BusAttachment;->registerSignalHandlers(Ljava/lang/Object;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_3

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doConnect works fine"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doConnect error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private doDisconnect()Z
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doDisonnect()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBusListener:Lcom/dchoc/AllJoynService$SyncBusListener;

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->unregisterBusListener(Lorg/alljoyn/bus/BusListener;)V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v0}, Lorg/alljoyn/bus/BusAttachment;->disconnect()V

    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    const/4 v0, 0x1

    return v0
.end method

.method private doJoinSession()V
    .locals 7

    const/4 v5, 0x1

    const/4 v3, -0x1

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doJoinSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->useGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->JOINED:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->useSetChannelState(Lcom/dchoc/AllJoynService$UseChannelState;)V

    iput-boolean v5, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    :goto_0
    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->useGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1b

    new-instance v4, Lorg/alljoyn/bus/SessionOpts;

    const/4 v0, 0x0

    invoke-direct {v4, v5, v0, v3, v3}, Lorg/alljoyn/bus/SessionOpts;-><init>(BZBS)V

    new-instance v3, Lorg/alljoyn/bus/Mutable$IntegerValue;

    invoke-direct {v3}, Lorg/alljoyn/bus/Mutable$IntegerValue;-><init>()V

    const-string v0, "DEMO.AllJoynService"

    const-string v5, "doJoinSession ,Bus.joinSession params"

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "wellKnownName :: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "contactPort   :: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sessionId     :: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sessionOpts   :: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    new-instance v5, Lcom/dchoc/AllJoynService$3;

    invoke-direct {v5, p0}, Lcom/dchoc/AllJoynService$3;-><init>(Lcom/dchoc/AllJoynService;)V

    invoke-virtual/range {v0 .. v5}, Lorg/alljoyn/bus/BusAttachment;->joinSession(Ljava/lang/String;SLorg/alljoyn/bus/Mutable$IntegerValue;Lorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionListener;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_1

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlljoynService$doJoinSession 5 doJoinSession(): use sessionId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doJoinSession(): use sessionId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, v3, Lorg/alljoyn/bus/Mutable$IntegerValue;->value:I

    iput v0, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    new-instance v0, Lorg/alljoyn/bus/SignalEmitter;

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mSyncService:Lcom/dchoc/AllJoynService$SyncService;

    iget v2, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    sget-object v3, Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;->Off:Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/SignalEmitter;-><init>(Lorg/alljoyn/bus/BusObject;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V

    const-class v1, Lcom/dchoc/AlljoynSyncInterface;

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/SignalEmitter;->getInterface(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/AlljoynSyncInterface;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "AS$doJoinSession#mSyncInterface != NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->JOINED:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->useSetChannelState(Lcom/dchoc/AllJoynService$UseChannelState;)V

    goto/16 :goto_0

    :cond_1
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "ERROR :: ERROR_CODE_JOIN_SESSION doJoinSession"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x6c

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto/16 :goto_0
.end method

.method private doLeaveSession()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doLeaveSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    iget v1, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->leaveSession(I)Lorg/alljoyn/bus/Status;

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    sget-object v0, Lcom/dchoc/AllJoynService$UseChannelState;->IDLE:Lcom/dchoc/AllJoynService$UseChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mUseChannelState:Lcom/dchoc/AllJoynService$UseChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->useSetChannelState(Lcom/dchoc/AllJoynService$UseChannelState;)V

    return-void
.end method

.method private doReleaseName()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doReleaseName()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BusAttachmentState;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    sget-boolean v1, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCOVERING:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->NAMED:Lcom/dchoc/AllJoynService$HostChannelState;

    if-eq v0, v1, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v1, v0}, Lorg/alljoyn/bus/BusAttachment;->releaseName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    return-void
.end method

.method private doRequestName()V
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doRequestName()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AllJoynService$BusAttachmentState;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    sget-boolean v1, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.dchoc.adead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostGetChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const/4 v2, 0x4

    invoke-virtual {v1, v0, v2}, Lorg/alljoyn/bus/BusAttachment;->requestName(Ljava/lang/String;I)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->NAMED:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x67

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0
.end method

.method private doSendMessages()V
    .locals 4

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doSendMessages()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->getOutboundItem()[B

    move-result-object v1

    if-eqz v1, :cond_4

    const-string v0, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doSendMessages(): sending message \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doSendMessages(): sending message \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-boolean v0, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    if-eqz v0, :cond_2

    const-string v0, "DEMO.AllJoynService"

    const-string v2, "AJService$doSendMessages mJoinedToSelf"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "DEMO.AllJoynService"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mHostSyncInterface != null "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    invoke-interface {v0, v1}, Lcom/dchoc/AlljoynSyncInterface;->sync([B)V
    :try_end_0
    .catch Lorg/alljoyn/bus/BusException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x6d

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto/16 :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    if-eqz v0, :cond_3

    const-string v0, "DEMO.AllJoynService"

    const-string v2, "AJService$doSendMessages !!!!!!!!mJoinedToSelf"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    invoke-interface {v0, v1}, Lcom/dchoc/AlljoynSyncInterface;->sync([B)V

    goto/16 :goto_0

    :cond_3
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doSendMessages mSyncInterface is NULL, CANNONT SEND"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lorg/alljoyn/bus/BusException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private doStartDiscovery()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doStartDiscovery()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const-string v1, "com.dchoc.adead"

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->findAdvertisedName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCOVERING:Lcom/dchoc/AllJoynService$BusAttachmentState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    const/16 v1, 0x66

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->alljoynError(I)V

    goto :goto_0
.end method

.method private doStopDiscovery()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "doStopDiscovery()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lcom/dchoc/AllJoynService;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const-string v1, "com.dchoc.adead"

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->cancelFindAdvertisedName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mBusAttachmentState:Lcom/dchoc/AllJoynService$BusAttachmentState;

    return-void
.end method

.method private doUnbindSession()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    const/16 v1, 0x1b

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/BusAttachment;->unbindSessionPort(S)Lorg/alljoyn/bus/Status;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostSyncInterface:Lcom/dchoc/AlljoynSyncInterface;

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->NAMED:Lcom/dchoc/AllJoynService$HostChannelState;

    iput-object v0, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHostChannelState:Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelState(Lcom/dchoc/AllJoynService$HostChannelState;)V

    return-void
.end method

.method private startBusThread()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string/jumbo v1, "startBusThread"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BackgroundHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;-><init>(Lcom/dchoc/AllJoynService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    return-void
.end method

.method private stopBusThread()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->exit()V

    return-void
.end method


# virtual methods
.method public getBackgroundHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "onBind() "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->startBusThread()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->connect()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->startDiscovery()V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/AlljoynBridge;->setAlljoynServiceInstance(Lcom/dchoc/AllJoynService;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "onDestroy()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->cancelDiscovery()V

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBackgroundHandler:Lcom/dchoc/AllJoynService$BackgroundHandler;

    invoke-virtual {v0}, Lcom/dchoc/AllJoynService$BackgroundHandler;->disconnect()V

    invoke-direct {p0}, Lcom/dchoc/AllJoynService;->stopBusThread()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "onStartCommand()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public sync([B)V
    .locals 5
    .annotation runtime Lorg/alljoyn/bus/annotation/BusSignalHandler;
        iface = "com.dchoc.adead"
        signal = "sync"
    .end annotation

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "@BusSignalHandler$Sync"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v0}, Lorg/alljoyn/bus/BusAttachment;->getUniqueName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mBus:Lorg/alljoyn/bus/BusAttachment;

    invoke-virtual {v1}, Lorg/alljoyn/bus/BusAttachment;->getMessageContext()Lorg/alljoyn/bus/MessageContext;

    move-result-object v1

    const-string v2, "DEMO.AllJoynService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Chat(): use sessionId is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/AllJoynService;->mUseSessionId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "DEMO.AllJoynService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Chat(): message sessionId is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v1, Lorg/alljoyn/bus/MessageContext;->sender:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sync(): dropped our own signal received on session "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/AllJoynService;->mJoinedToSelf:Z

    if-nez v0, :cond_1

    iget v0, v1, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    iget v2, p0, Lcom/dchoc/AllJoynService;->mHostSessionId:I

    if-ne v0, v2, :cond_1

    const-string v0, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Chat(): dropped signal received on hosted session "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " when not joined-to-self"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Chat(): dropped signal received on hosted session "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " when not joined-to-self"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget-object v0, v1, Lorg/alljoyn/bus/MessageContext;->sender:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Chat(): signal received from nickname "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/dchoc/AlljoynBridge;->newRemoteUserMessage(Ljava/lang/String;[B)V

    goto :goto_0
.end method

.method public declared-synchronized update(Ljava/lang/Object;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast p1, Ljava/lang/String;

    const-string v0, "APPLICATION_QUIT_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    const-string v0, "USE_JOIN_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    const-string v0, "USE_LEAVE_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    const-string v0, "HOST_INIT_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    const-string v0, "HOST_START_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_4
    const-string v0, "HOST_ADVERTISE_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_5
    const-string v0, "HOST_STOP_CHANNEL_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_6
    const-string v0, "OUTBOUND_CHANGED_EVENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AllJoynService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
