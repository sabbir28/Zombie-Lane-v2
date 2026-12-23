.class Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;
.super Ljava/lang/Thread;
.source "AMagicBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/AMagicBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CRMEventSender"
.end annotation


# static fields
.field private static final EVENTS_PARAM:Ljava/lang/String; = "events"

.field private static final timeDelay4Polling:I = 0x7530


# instance fields
.field private isAlive:Z

.field private isSending:Z

.field private lastTimeChecked:J

.field final synthetic this$0:Lcom/dchoc/amagicbox/AMagicBox;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;)V
    .locals 3

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isAlive:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->lastTimeChecked:J

    const-string v0, "Event-Sender"

    invoke-virtual {p0, v0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->setName(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->lastTimeChecked:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    invoke-static {p1}, Lcom/dchoc/amagicbox/AMagicBox;->access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/event/track"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->url:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    return-void
.end method

.method private doSendEvents()V
    .locals 18

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_0

    const-string v1, "aMagicBox"

    const-string v2, "About to send events....."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v1, 0x1

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    const/4 v9, 0x0

    const/4 v3, 0x0

    :try_start_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/AMagicBox;->getCrmSignature()Lcom/dchoc/amagicbox/CRMSignature;

    move-result-object v1

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_1

    const-string v1, "aMagicBox"

    const-string v2, "Unable to get CRMSignature, so no events are not sent ATM, retrying after 30 secs"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-eqz v9, :cond_2

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/EventsQueue;->deleteBatch()V

    :cond_2
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    :goto_0
    return-void

    :cond_3
    :try_start_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/AMagicBox;->getOffsetTime()I

    move-result v14

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/EventsQueue;->peekBatch()Ljava/util/List;

    move-result-object v9

    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/dchoc/amagicbox/Event;

    new-instance v13, Lorg/json/JSONObject;

    invoke-virtual {v8}, Lcom/dchoc/amagicbox/Event;->getParams()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v13, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/dchoc/amagicbox/Event;->getTimestamp()I

    move-result v1

    add-int v17, v1, v14

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->TIME_STAMP:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->CLIENT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "%s_%s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->SIG:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventParameter;->getId()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$900(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/CRMSignature;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/CRMSignature;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Lcom/dchoc/amagicbox/AMBHelper;->generateHash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v7

    :try_start_2
    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_4

    const-string v1, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error occured :"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_4
    if-eqz v9, :cond_5

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_5

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/EventsQueue;->deleteBatch()V

    :cond_5
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    goto/16 :goto_0

    :cond_6
    :try_start_3
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_7

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "events"

    invoke-virtual {v12, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_7
    if-eqz v3, :cond_8

    const/16 v16, 0x1

    :goto_2
    invoke-static {}, Lcom/dchoc/amagicbox/AMagicBox;->access$1000()I

    move-result v1

    move/from16 v0, v16

    if-gt v0, v1, :cond_8

    new-instance v1, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v1}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->url:Ljava/lang/String;

    const-string v4, "application/json"

    const/16 v5, 0x1388

    const-string/jumbo v6, "sending batch events"

    invoke-virtual/range {v1 .. v6}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v15

    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_a

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_8

    const-string v1, "aMagicBox"

    const-string v2, "Events successfully sent to %s the response is %s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->url:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_8
    :goto_3
    if-eqz v9, :cond_9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_9

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/EventsQueue;->deleteBatch()V

    :cond_9
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    goto/16 :goto_0

    :cond_a
    :try_start_4
    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v1

    const/16 v2, 0x190

    if-lt v1, v2, :cond_c

    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v1

    const/16 v2, 0x1f4

    if-ge v1, v2, :cond_c

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_8

    const-string v1, "aMagicBox"

    const-string v2, "%s sent response code %s, so giving up.."

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->url:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    if-eqz v9, :cond_b

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/EventsQueue;->deleteBatch()V

    :cond_b
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    throw v1

    :cond_c
    :try_start_5
    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_d

    const-string v1, "aMagicBox"

    const-string v2, "%s sent response code %s, so retrying after %s seconds.."

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->url:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v15}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-static {}, Lcom/dchoc/amagicbox/AMagicBox;->access$1100()I

    move-result v6

    div-int/lit16 v6, v6, 0x3e8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    invoke-static {}, Lcom/dchoc/amagicbox/AMagicBox;->access$1100()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_e

    const-string v1, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "About to retry attepmt ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "]"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_e
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_2
.end method


# virtual methods
.method public run()V
    .locals 10

    :goto_0
    :try_start_0
    iget-boolean v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isAlive:Z

    if-eqz v4, :cond_3

    iget-boolean v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isSending:Z

    if-nez v4, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/EventsQueue;->size()I

    move-result v3

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_0

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "timeDiff: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v6, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->lastTimeChecked:J

    sub-long v6, v1, v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "s; eventsQueue.size:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/dchoc/amagicbox/AMagicBox;->access$600()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-wide v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->lastTimeChecked:J

    sub-long v4, v1, v4

    invoke-static {}, Lcom/dchoc/amagicbox/AMagicBox;->access$700()I

    move-result v6

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-ltz v4, :cond_2

    :cond_1
    iput-wide v1, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->lastTimeChecked:J

    if-lez v3, :cond_2

    iget-object v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMagicBox;->access$800(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/Utils;->isConnected(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->doSendEvents()V

    :cond_2
    const-wide/16 v4, 0x7530

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_3

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " might have been shutdown.."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-boolean v4, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isAlive:Z

    if-nez v4, :cond_4

    sget-boolean v4, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v4, :cond_4

    const-string v4, "aMagicBox"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is quitting...."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method public stopEventSender()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMEventSender;->isAlive:Z

    return-void
.end method
