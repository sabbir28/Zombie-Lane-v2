.class public Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IHTTPResponseListener;


# static fields
.field private static smGotResponse:Z

.field private static smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

.field private static smReachedCorrectServer:Z


# instance fields
.field final TIME_OUT_PERIOD_MS:I

.field private mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smReachedCorrectServer:Z

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smGotResponse:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    iput v0, p0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->TIME_OUT_PERIOD_MS:I

    return-void
.end method

.method public static getInstance()Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    invoke-direct {v0}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;-><init>()V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->init()V

    :cond_0
    sget-object v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    return-object v0
.end method

.method public static gotResponse()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smGotResponse:Z

    return v0
.end method

.method public static reachedCorrectServer()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smReachedCorrectServer:Z

    return v0
.end method


# virtual methods
.method public init()V
    .locals 0

    return-void
.end method

.method public percentageDataReceived(I)V
    .locals 0

    return-void
.end method

.method public responseCodeReceived(I)V
    .locals 0

    return-void
.end method

.method public responseReceived(Lcom/dchoc/toolkit/HTTPResponse;)V
    .locals 4

    const/4 v3, 0x1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/16 v2, 0x42

    if-ne v1, v2, :cond_0

    aget-byte v1, v0, v3

    const/16 v2, 0x55

    if-ne v1, v2, :cond_0

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    const/16 v2, 0x4e

    if-ne v1, v2, :cond_0

    const/4 v1, 0x3

    aget-byte v1, v0, v1

    const/16 v2, 0x44

    if-ne v1, v2, :cond_0

    const/4 v1, 0x4

    aget-byte v1, v0, v1

    const/16 v2, 0x4c

    if-ne v1, v2, :cond_0

    const/4 v1, 0x5

    aget-byte v0, v0, v1

    const/16 v1, 0x45

    if-ne v0, v1, :cond_0

    sput-boolean v3, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smReachedCorrectServer:Z

    :cond_0
    sput-boolean v3, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smGotResponse:Z

    return-void
.end method

.method public testConnection()Z
    .locals 4

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smGotResponse:Z

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smReachedCorrectServer:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getAssetServerURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "bundle_data.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v2}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    iput-object v2, p0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    iget-object v2, p0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    sget-object v3, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->smInstance:Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    invoke-virtual {v2, v3}, Lcom/dchoc/toolkit/DChocHTTPConnection;->setResponseListener(Lcom/dchoc/toolkit/IHTTPResponseListener;)V

    new-instance v2, Lcom/dchoc/toolkit/HTTPRequest;

    invoke-direct {v2, v1}, Lcom/dchoc/toolkit/HTTPRequest;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v1, v2}, Lcom/dchoc/toolkit/DChocHTTPConnection;->sendRequest(Lcom/dchoc/toolkit/HTTPRequest;)V

    :goto_0
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->gotResponse()Z

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x2710

    if-ge v0, v1, :cond_0

    const-wide/16 v1, 0xc8

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit16 v0, v0, 0xc8

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->reachedCorrectServer()Z

    move-result v0

    return v0

    :catch_0
    move-exception v1

    goto :goto_1
.end method
