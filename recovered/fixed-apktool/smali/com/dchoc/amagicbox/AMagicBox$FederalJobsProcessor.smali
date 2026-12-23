.class Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;
.super Ljava/lang/Thread;
.source "AMagicBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/AMagicBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FederalJobsProcessor"
.end annotation


# static fields
.field private static final timeDelay4Polling:I = 0x7530


# instance fields
.field private federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

.field private isAlive:Z

.field private isSending:Z

.field final synthetic this$0:Lcom/dchoc/amagicbox/AMagicBox;


# direct methods
.method public constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isAlive:Z

    const-string v0, "Federal-Jobs-Processor"

    invoke-virtual {p0, v0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isSending:Z

    return-void
.end method

.method private getFederalConfiguration()Lcom/dchoc/amagicbox/FederalConfig;
    .locals 10

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    if-nez v0, :cond_1

    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CRM_PROJ_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$1400(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v3, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/account/get_mobile_tracking_config"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v0}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/json"

    const/16 v4, 0x1388

    const-string v5, "get_mobile_tracking_config"

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v9

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/amagicbox/FederalConfig;

    invoke-direct {v0}, Lcom/dchoc/amagicbox/FederalConfig;-><init>()V

    iput-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/amagicbox/FederalConfig;->setGameId(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CURRENCY_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/amagicbox/FederalConfig;->setCurrencyId(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->KEY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/amagicbox/FederalConfig;->setKey(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    return-object v0

    :catch_0
    move-exception v6

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to make startSessionInFederal cause: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private sendPurchase(Ljava/lang/String;)V
    .locals 12

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    const-string v2, "About to send federal event....."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/FederalConfig;->getGameId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/AMagicBox;->getOffsetTime()I

    move-result v2

    add-int/2addr v2, v11

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->HASH:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/FederalConfig;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/dchoc/amagicbox/AMBHelper;->generateHash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v3, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/payment/track_mobile_purchase"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v0}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/json"

    const/16 v4, 0x1388

    const-string/jumbo v5, "sending Federal event"

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v9

    const-string v10, "-1"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "retc"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v10

    :goto_0
    :try_start_2
    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_3

    const-string v0, "0"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    const-string v2, "Events successfully sent to %s the response is %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v4, 0x1

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void

    :cond_2
    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    const-string v2, "Server %s failed to process the data, response is : %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v4, 0x1

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error occured :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :cond_3
    :try_start_3
    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    const-string v2, "%s sent response code %s, so giving up.."

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v4, 0x1

    invoke-virtual {v9}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_1
    move-exception v0

    goto/16 :goto_0
.end method

.method private sendSessionStarted(Ljava/lang/String;)V
    .locals 10

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    const-string v2, "About to send federal session started event....."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AD_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$1300(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/FederalConfig;->getGameId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/AMagicBox;->getOffsetTime()I

    move-result v2

    add-int/2addr v2, v9

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->HASH:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->federalConfig:Lcom/dchoc/amagicbox/FederalConfig;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/FederalConfig;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/dchoc/amagicbox/AMBHelper;->generateHash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v3, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dchoc/amagicbox/AMagicBox;->access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/account/track_start_mobile_session"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v0}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/json"

    const/16 v4, 0x1388

    const-string/jumbo v5, "start federal session"

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v7

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    invoke-virtual {v7}, Lcom/dchoc/amagicbox/HttpResult;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception v6

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in sendSessionStarted cause: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 5

    return-void

    :cond_0
    :goto_0
    :try_start_0
    iget-boolean v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isAlive:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isSending:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$800(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/Utils;->isConnected(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    :try_start_1
    iput-boolean v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isSending:Z

    invoke-direct {p0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->getFederalConfiguration()Lcom/dchoc/amagicbox/FederalConfig;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$1200(Lcom/dchoc/amagicbox/AMagicBox;)Ljava/util/concurrent/BlockingQueue;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/amagicbox/FederalJob;

    sget-object v2, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$FederalJob$Command:[I

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/FederalJob;->getCommand()Lcom/dchoc/amagicbox/FederalJob$Command;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/FederalJob$Command;->ordinal()I

    move-result v3

    aget v2, v2, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    packed-switch v2, :pswitch_data_0

    :cond_1
    :goto_1
    const/4 v2, 0x0

    :try_start_2
    iput-boolean v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isSending:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-boolean v2, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v2, :cond_2

    const-string v2, "aMagicBox"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " might have been shutdown.."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-boolean v2, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isAlive:Z

    if-nez v2, :cond_3

    sget-boolean v2, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v2, :cond_3

    const-string v2, "aMagicBox"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is quitting...."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    :pswitch_0
    :try_start_3
    invoke-virtual {v1}, Lcom/dchoc/amagicbox/FederalJob;->getJsonInput()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->sendSessionStarted(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    const/4 v3, 0x0

    :try_start_4
    iput-boolean v3, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isSending:Z

    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :pswitch_1
    :try_start_5
    invoke-virtual {v1}, Lcom/dchoc/amagicbox/FederalJob;->getJsonInput()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->sendPurchase(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :cond_4
    :try_start_6
    sget-boolean v2, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v2, :cond_5

    const-string v2, "aMagicBox"

    const-string v3, "No internet connectivity, so sleeping for 30 seconds "

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    const-wide/16 v2, 0x7530

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public stopProcessor()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/amagicbox/AMagicBox$FederalJobsProcessor;->isAlive:Z

    return-void
.end method
