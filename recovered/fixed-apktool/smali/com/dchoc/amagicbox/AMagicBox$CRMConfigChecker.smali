.class Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;
.super Ljava/lang/Object;
.source "AMagicBox.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/AMagicBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CRMConfigChecker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/amagicbox/AMagicBox;


# direct methods
.method private constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/AMagicBox$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;-><init>(Lcom/dchoc/amagicbox/AMagicBox;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/AMagicBox;->getProtocol()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    iget-object v7, p0, Lcom/dchoc/amagicbox/AMagicBox$CRMConfigChecker;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v7}, Lcom/dchoc/amagicbox/AMagicBox;->access$300(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/dchoc/amagicbox/AMagicBox;->access$400(Lcom/dchoc/amagicbox/Constants$Service;Lcom/dchoc/amagicbox/Constants$Env;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/event/config"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/dchoc/amagicbox/AMBHttpClient;

    invoke-direct {v5}, Lcom/dchoc/amagicbox/AMBHttpClient;-><init>()V

    const/16 v6, 0x1388

    const-string v7, "CRM Config check"

    invoke-virtual {v5, v4, v6, v7}, Lcom/dchoc/amagicbox/AMBHttpClient;->httpGet(Ljava/lang/String;ILjava/lang/String;)Lcom/dchoc/amagicbox/HttpResult;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/HttpResult;->getStatusCode()I

    move-result v5

    const/16 v6, 0xc8

    if-eq v5, v6, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {v3}, Lcom/dchoc/amagicbox/HttpResult;->getBody()Ljava/lang/String;

    move-result-object v2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "max_batch_delay"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    mul-int/lit16 v5, v5, 0x3e8

    invoke-static {v5}, Lcom/dchoc/amagicbox/AMagicBox;->access$702(I)I

    const-string v5, "max_batch_size"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lcom/dchoc/amagicbox/AMagicBox;->access$602(I)I

    const-string v5, "min_retry_delay"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    mul-int/lit16 v5, v5, 0x3e8

    invoke-static {v5}, Lcom/dchoc/amagicbox/AMagicBox;->access$1102(I)I

    const-string v5, "max_track_attempts"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lcom/dchoc/amagicbox/AMagicBox;->access$1002(I)I

    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_2

    const-string v5, "aMagicBox"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CRM config received from server: max_track_attempts: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "max_track_attempts"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", min_retry_delay: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "min_retry_delay"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    mul-int/lit16 v7, v7, 0x3e8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", max_batch_delay: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "max_batch_delay"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    mul-int/lit16 v7, v7, 0x3e8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", max_batch_size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "max_batch_size"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_0

    const-string v5, "aMagicBox"

    const-string v6, "Completed checking for preferred CRM config."

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :catch_0
    move-exception v1

    sget-boolean v5, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v5, :cond_0

    const-string v5, "aMagicBox"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to parse response from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0
.end method
