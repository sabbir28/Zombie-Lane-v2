.class public final Lcom/dchoc/amagicbox/AMagicBox;
.super Ljava/lang/Object;
.source "AMagicBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/amagicbox/AMagicBox$3;,
        Lcom/dchoc/amagicbox/AMagicBox$EnQueueFederalJobTask;,
        Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;,
        Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;,
        Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;,
        Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;
    }
.end annotation


# static fields
.field private static final DEFAULT_TIMEOUT:I = 0x1388

.field public static final TAG:Ljava/lang/String; = "aMagicBox"

.field private static aMB:Lcom/dchoc/amagicbox/AMagicBox; = null

.field public static logEnabled:Z = true

.field private static maxBatchDelay:I = 0x0

.field private static maxBatchSize:I = 0x0

.field private static maxTrackAttempts:I = 0x0

.field private static minRetryDelay:I = 0x0

.field private static final pId:I = 0x3


# instance fields
.field private appId:Ljava/lang/String;

.field private appUid:Ljava/lang/String;

.field private crmSignature:Lcom/dchoc/amagicbox/CRMSignature;

.field private final ctx:Landroid/content/Context;

.field private enqueuFedEventHandlerThread:Landroid/os/HandlerThread;

.field private enqueueFedHandler:Landroid/os/Handler;

.field private env:Lcom/dchoc/amagicbox/Constants$Env;

.field private eventSender:Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;

.field private eventsQueue:Lcom/dchoc/amagicbox/EventsQueue;

.field private fedJobsProcessor:Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;

.field private federalQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue",
            "<",
            "Lcom/dchoc/amagicbox/FederalJob;",
            ">;"
        }
    .end annotation
.end field

.field private hasGoodOffset:Z

.field private isHttps:Z

.field private offsetTime:I

.field private pUid:Ljava/lang/String;

.field private storeCRMEventHandlerThread:Landroid/os/HandlerThread;

.field private storeCRMHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    const/4 v0, 0x4

    sput v0, Lcom/dchoc/amagicbox/AMagicBox;->maxTrackAttempts:I

    const/16 v0, 0x64

    sput v0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchSize:I

    const v0, 0x927c0

    sput v0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchDelay:I

    const v0, 0x493e0

    sput v0, Lcom/dchoc/amagicbox/AMagicBox;->minRetryDelay:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    invoke-static {p2}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p3}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p6, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid arguments: check pUid:%s, appId:%s, appUid:%s, crmSession:%s "

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const/4 v3, 0x2

    aput-object p3, v2, v3

    const/4 v3, 0x3

    aput-object p6, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {p1}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/amagicbox/AMagicBox;->appId:Ljava/lang/String;

    iput-object p3, p0, Lcom/dchoc/amagicbox/AMagicBox;->appUid:Ljava/lang/String;

    iput-object p4, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox;->ctx:Landroid/content/Context;

    new-instance v0, Lcom/dchoc/amagicbox/EventsQueue;

    iget-object v1, p0, Lcom/dchoc/amagicbox/AMagicBox;->ctx:Landroid/content/Context;

    sget v2, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchSize:I

    invoke-direct {v0, v1, v2}, Lcom/dchoc/amagicbox/EventsQueue;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->eventsQueue:Lcom/dchoc/amagicbox/EventsQueue;

    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->federalQueue:Ljava/util/concurrent/BlockingQueue;

    iput-boolean p5, p0, Lcom/dchoc/amagicbox/AMagicBox;->isHttps:Z

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->startEventSenderThread()V

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->startFederalJobsProcessor()V

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->startStoreThread()V

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->startFedEnqueueThread()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;-><init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/AMagicBox$1;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    invoke-virtual {p0, p6}, Lcom/dchoc/amagicbox/AMagicBox;->trackCRMSessionStarted(Lcom/dchoc/amagicbox/CRMSession;)Z

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox;->startFederalSession()V

    return-void
.end method

.method static synthetic access$100(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/os/HandlerThread;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMEventHandlerThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method static synthetic access$1000()I
    .locals 1

    sget v0, Lcom/dchoc/amagicbox/AMagicBox;->maxTrackAttempts:I

    return v0
.end method

.method static synthetic access$1002(I)I
    .locals 0

    sput p0, Lcom/dchoc/amagicbox/AMagicBox;->maxTrackAttempts:I

    return p0
.end method

.method static synthetic access$1100()I
    .locals 1

    sget v0, Lcom/dchoc/amagicbox/AMagicBox;->minRetryDelay:I

    return v0
.end method

.method static synthetic access$1102(I)I
    .locals 0

    sput p0, Lcom/dchoc/amagicbox/AMagicBox;->minRetryDelay:I

    return p0
.end method

.method static synthetic access$1200(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/util/concurrent/BlockingQueue;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->federalQueue:Ljava/util/concurrent/BlockingQueue;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->appId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/os/HandlerThread;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueuFedEventHandlerThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method static synthetic access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    return-object v0
.end method

.method static synthetic access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/dchoc/amagicbox/AMagicBox;->getHost(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->eventsQueue:Lcom/dchoc/amagicbox/EventsQueue;

    return-object v0
.end method

.method static synthetic access$600()I
    .locals 1

    sget v0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchSize:I

    return v0
.end method

.method static synthetic access$602(I)I
    .locals 0

    sput p0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchSize:I

    return p0
.end method

.method static synthetic access$700()I
    .locals 1

    sget v0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchDelay:I

    return v0
.end method

.method static synthetic access$702(I)I
    .locals 0

    sput p0, Lcom/dchoc/amagicbox/AMagicBox;->maxBatchDelay:I

    return p0
.end method

.method static synthetic access$800(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$900(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/CRMSignature;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->crmSignature:Lcom/dchoc/amagicbox/CRMSignature;

    return-object v0
.end method

.method private static getHost(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Service:[I

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/Constants$Service;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    :goto_0
    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " Host can\'t be determined for the given service["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "], env ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    :goto_1
    return-object v0

    :pswitch_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/Constants$Env;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    const-string v0, "crm-dev.digitalchocolate.online"

    goto :goto_1

    :pswitch_2
    const-string v0, "crm-stage.digitalchocolate.online"

    goto :goto_1

    :pswitch_3
    const-string v0, "192.168.1.36:80"

    goto :goto_1

    :pswitch_4
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/Constants$Env;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2

    goto :goto_0

    :pswitch_5
    const-string v0, "192.168.1.36:80"

    goto :goto_1

    :pswitch_6
    const-string v0, "192.168.1.36:80"

    goto :goto_1

    :pswitch_7
    const-string v0, "192.168.1.36:80"

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)Lcom/dchoc/amagicbox/AMagicBox;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-class v7, Lcom/dchoc/amagicbox/AMagicBox;

    monitor-enter v7

    :try_start_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {p0}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/amagicbox/AMagicBox;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)V

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;

    :cond_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)Lcom/dchoc/amagicbox/AMagicBox;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-class v7, Lcom/dchoc/amagicbox/AMagicBox;

    monitor-enter v7

    :try_start_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/amagicbox/AMagicBox;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/amagicbox/AMagicBox;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)V

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;

    :cond_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0
.end method

.method private setHasGoodOffsetNOffsetTime()V
    .locals 8

    const/4 v7, 0x0

    const/4 v2, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-static {v5, v6}, Lcom/dchoc/amagicbox/AMagicBox;->getHost(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/time/current"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v4}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    const/16 v5, 0x1388

    const-string v6, "Get time from Federal"

    invoke-virtual {v4, v3, v5, v6}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpGet(Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v4

    const/16 v5, 0xc8

    if-eq v4, v5, :cond_1

    iput-boolean v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->hasGoodOffset:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    invoke-virtual {v1}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    :goto_1
    if-nez v2, :cond_3

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_2

    const-string v4, "aMagicBox"

    const-string v5, "Failed to recieve proper time from federal"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iput-boolean v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->hasGoodOffset:Z

    goto :goto_0

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v0, v4

    sub-int v4, v2, v0

    iput v4, p0, Lcom/dchoc/amagicbox/AMagicBox;->offsetTime:I

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/dchoc/amagicbox/AMagicBox;->hasGoodOffset:Z

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_0

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Time recieved from federal is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " and current-client time is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", hence offsetTime is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->offsetTime:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception v4

    goto :goto_1
.end method

.method private startEventSenderThread()V
    .locals 1

    new-instance v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;

    invoke-direct {v0, p0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;-><init>(Lcom/dchoc/amagicbox/AMagicBox;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->eventSender:Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->eventSender:Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->start()V

    return-void
.end method

.method private startFedEnqueueThread()V
    .locals 2

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Federal-Enqueue-Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueuFedEventHandlerThread:Landroid/os/HandlerThread;

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueuFedEventHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueuFedEventHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueueFedHandler:Landroid/os/Handler;

    return-void
.end method

.method private startFederalJobsProcessor()V
    .locals 1

    new-instance v0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;

    invoke-direct {v0, p0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;-><init>(Lcom/dchoc/amagicbox/AMagicBox;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->fedJobsProcessor:Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->fedJobsProcessor:Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->start()V

    return-void
.end method

.method private startStoreThread()V
    .locals 2

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Store-Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMEventHandlerThread:Landroid/os/HandlerThread;

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMEventHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMEventHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMHandler:Landroid/os/Handler;

    return-void
.end method

.method private stopFedEnqueueThread()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueueFedHandler:Landroid/os/Handler;

    new-instance v1, Lcom/dchoc/amagicbox/AMagicBox$2;

    invoke-direct {v1, p0}, Lcom/dchoc/amagicbox/AMagicBox$2;-><init>(Lcom/dchoc/amagicbox/AMagicBox;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopStoreThread()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMHandler:Landroid/os/Handler;

    new-instance v1, Lcom/dchoc/amagicbox/AMagicBox$1;

    invoke-direct {v1, p0}, Lcom/dchoc/amagicbox/AMagicBox$1;-><init>(Lcom/dchoc/amagicbox/AMagicBox;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->stopStoreThread()V

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->stopFedEnqueueThread()V

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->eventSender:Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->stopEventSender()V

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->fedJobsProcessor:Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->stopProcessor()V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox;->aMB:Lcom/dchoc/amagicbox/AMagicBox;

    return-void
.end method

.method protected getCrmSignature()Lcom/dchoc/amagicbox/CRMSignature;
    .locals 9

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->crmSignature:Lcom/dchoc/amagicbox/CRMSignature;

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->crmSignature:Lcom/dchoc/amagicbox/CRMSignature;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/CRMSignature;->hasExprired()Z

    move-result v6

    if-eqz v6, :cond_3

    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v6

    const-string v7, "3"

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/dchoc/amagicbox/AMagicBox;->appId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->appUid:Ljava/lang/String;

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v8, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-static {v7, v8}, Lcom/dchoc/amagicbox/AMagicBox;->getHost(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/user/renew"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "?"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMBHelper;->getQueryURLFromParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v6}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    const/16 v7, 0x1388

    const-string v8, "Renewing Session"

    invoke-virtual {v6, v4, v7, v8}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpGet(Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v6

    const/16 v7, 0xc8

    if-eq v6, v7, :cond_2

    sget-boolean v6, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v6, :cond_1

    const-string v6, "aMagicBox"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error occurred getting the CRM Signature: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-object v5

    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/dchoc/amagicbox/CRMSignature;

    const-string v7, "key"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "ttl"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v6, v7, v8}, Lcom/dchoc/amagicbox/CRMSignature;-><init>(Ljava/lang/String;I)V

    iput-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->crmSignature:Lcom/dchoc/amagicbox/CRMSignature;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    iget-object v5, p0, Lcom/dchoc/amagicbox/AMagicBox;->crmSignature:Lcom/dchoc/amagicbox/CRMSignature;

    goto :goto_0

    :catch_0
    move-exception v0

    sget-boolean v6, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v6, :cond_1

    const-string v6, "aMagicBox"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error occured while getting the CRM Signature, Cause:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method protected getCustomizerData(Lcom/dchoc/amagicbox/Constants$ContentType;Z)Ljava/lang/String;
    .locals 8

    const-string v0, ""

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox;->getCrmSignature()Lcom/dchoc/amagicbox/CRMSignature;

    move-result-object v5

    if-eqz v5, :cond_4

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    const-string v6, "3"

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->appId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->appUid:Ljava/lang/String;

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->LOCALE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/amagicbox/Utils;->getUserLocale()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->TYPE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/Constants$ContentType;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->NOT_SHOWN:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "true"

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-static {v6, v7}, Lcom/dchoc/amagicbox/AMagicBox;->getHost(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/customizer"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox;->getCrmSignature()Lcom/dchoc/amagicbox/CRMSignature;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/CRMSignature;->getKey()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/dchoc/amagicbox/AMBHelper;->getSignedQueryURL(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v5}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    const/16 v6, 0x1388

    const-string v7, "Calling Customizer"

    invoke-virtual {v5, v4, v6, v7}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpGet(Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v5

    const/16 v6, 0xc8

    if-eq v5, v6, :cond_2

    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_1

    const-string v5, "aMagicBox"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error occurred calling the customizer API: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1

    :cond_2
    invoke-virtual {v3}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_1
    move-object v1, v0

    goto :goto_0

    :cond_4
    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_3

    const-string v5, "aMagicBox"

    const-string v6, "No custom content since unable to get CRM Signature"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method protected declared-synchronized getOffsetTime()I
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->hasGoodOffset:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/dchoc/amagicbox/Utils;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox;->setHasGoodOffsetNOffsetTime()V

    :cond_0
    iget v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->offsetTime:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getProtocol()Ljava/lang/String;
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox;->isHttps:Z

    if-eqz v0, :cond_0

    const-string v0, "http://"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "http://"

    goto :goto_0
.end method

.method protected startFederalSession()V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-int v4, v4

    div-int/lit16 v3, v4, 0x3e8

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v1, Lcom/dchoc/amagicbox/FederalJob;

    invoke-direct {v1}, Lcom/dchoc/amagicbox/FederalJob;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/FederalJob$Command;->START_SESSION:Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v1, v4}, Lcom/dchoc/amagicbox/FederalJob;->setCommand(Lcom/dchoc/amagicbox/FederalJob$Command;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/dchoc/amagicbox/FederalJob;->setJsonInput(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueueFedHandler:Landroid/os/Handler;

    new-instance v5, Lcom/dchoc/amagicbox/AMagicBox$EnQueueFederalJobTask;

    invoke-direct {v5, p0, v1}, Lcom/dchoc/amagicbox/AMagicBox$EnQueueFederalJobTask;-><init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/FederalJob;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_0

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ERROR in startFederalSession() cause: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public trackAppInstalled(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Lcom/dchoc/amagicbox/Constants$EventParameter;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/dchoc/amagicbox/AMBHelper;->sanitizeOrCreateParameterMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->APP_INSTALL_INSTALLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$UserAction;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventGroup;->LEVEL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->APP_INSTALLED:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    return-void
.end method

.method protected trackCRMSessionStarted(Lcom/dchoc/amagicbox/CRMSession;)Z
    .locals 5

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getParams()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMBHelper;->sanitizeOrCreateParameterMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->ON_CLIENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->FRIENDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getFriends()I

    move-result v1

    if-gez v1, :cond_0

    move v1, v2

    :goto_0
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_FRIENDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getAppFriends()I

    move-result v4

    if-gez v4, :cond_1

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_NEIGHBORS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getAppNeighbors()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventGroup;->LEVEL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->SESSION_STARTED:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v1

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getFriends()I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/amagicbox/CRMSession;->getFriends()I

    move-result v2

    goto :goto_1
.end method

.method public trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Lcom/dchoc/amagicbox/Constants$EventParameter;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {p1}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-static {p2}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    :cond_0
    sget-boolean v6, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v6, :cond_1

    const-string v6, "aMagicBox"

    const-string v7, "Invalid arguments: check group:%s, type:%s"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    aput-object p1, v8, v5

    aput-object p2, v8, v4

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    move v4, v5

    :goto_0
    return v4

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    long-to-int v3, v5

    invoke-static {p3}, Lcom/dchoc/amagicbox/AMBHelper;->sanitizeOrCreateParameterMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p3

    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_3

    const-string v5, "aMagicBox"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "timestamp "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-static {p3}, Lcom/dchoc/amagicbox/AMBHelper;->convertMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->ENV:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->env:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-virtual {v7}, Lcom/dchoc/amagicbox/Constants$Env;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    const-string v6, "3"

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PLATFORM_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox;->appId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, p0, Lcom/dchoc/amagicbox/AMagicBox;->appUid:Ljava/lang/String;

    if-eqz v5, :cond_4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->APP_USER_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox;->appUid:Ljava/lang/String;

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->GROUP:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->TYPE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    new-instance v0, Lcom/dchoc/amagicbox/Event;

    invoke-direct {v0}, Lcom/dchoc/amagicbox/Event;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/dchoc/amagicbox/Event;->setParams(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/dchoc/amagicbox/Event;->setTimestamp(I)V

    iget-object v5, p0, Lcom/dchoc/amagicbox/AMagicBox;->storeCRMHandler:Landroid/os/Handler;

    new-instance v6, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;

    invoke-direct {v6, p0, v0}, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;-><init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/Event;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_0
.end method

.method public trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z
    .locals 10

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->validate()Z

    move-result v4

    if-nez v4, :cond_1

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_0

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid arguments check the input :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v4, 0x0

    :goto_0
    return v4

    :cond_1
    :try_start_0
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v4, "#.##"

    invoke-direct {v0, v4}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AD_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/amagicbox/AMagicBox;->pUid:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PAYMENT_TYPE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getPaymentType()Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->getValue()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->TRANSACTION_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getTransactionId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AMOUNT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getAmount()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getRealPrice()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE_CURRENCY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getCurrencyCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CURRENCY_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getGameCurrencyId()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/FederalPayment;->getCreatedAt()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lcom/dchoc/amagicbox/FederalJob;

    invoke-direct {v2}, Lcom/dchoc/amagicbox/FederalJob;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/FederalJob$Command;->TRACK_PURCHASE:Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v2, v4}, Lcom/dchoc/amagicbox/FederalJob;->setCommand(Lcom/dchoc/amagicbox/FederalJob$Command;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/dchoc/amagicbox/FederalJob;->setJsonInput(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/dchoc/amagicbox/AMagicBox;->enqueueFedHandler:Landroid/os/Handler;

    new-instance v5, Lcom/dchoc/amagicbox/AMagicBox$EnQueueFederalJobTask;

    invoke-direct {v5, p0, v2}, Lcom/dchoc/amagicbox/AMagicBox$EnQueueFederalJobTask;-><init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/FederalJob;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    const/4 v4, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v1

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_2

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error in trackPurchase() cause: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1
.end method
