.class public Lcom/dchoc/toolkit/DChocHTTPConnection;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IHTTPConnection;
.implements Ljava/lang/Runnable;


# static fields
.field private static smCancelCurrentRequest:Z

.field private static sm_httpConnection:Lcom/dchoc/toolkit/IHTTPConnection;


# instance fields
.field private listener:Lcom/dchoc/toolkit/IHTTPResponseListener;

.field private request:Lcom/dchoc/toolkit/HTTPRequest;

.field private running:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelCurrentRequest()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    return-void
.end method

.method public static getHTTPConnection()Lcom/dchoc/toolkit/IHTTPConnection;
    .locals 1

    new-instance v0, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 12

    const/16 v4, 0xc8

    const/4 v5, -0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    :try_start_0
    sget-boolean v0, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPRequest;->getURL()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/microedition/io/Connector;->open(Ljava/lang/String;)Ljavax/microedition/io/Connection;

    move-result-object v0

    check-cast v0, Ljavax/microedition/io/HttpConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    :try_start_1
    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-interface {v0, v1, v2}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/HTTPRequest;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string v1, "POST"

    invoke-interface {v0, v1}, Ljavax/microedition/io/HttpConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-interface {v0, v1, v2}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Content-Length"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v7, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v7}, Lcom/dchoc/toolkit/HTTPRequest;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/toolkit/DChocByteArray;->getSize()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget-object v1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/HTTPRequest;->getHeaders()Ljava/util/Hashtable;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v8

    :cond_0
    :goto_1
    invoke-interface {v8}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v8}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1, v2}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v2, v3

    :goto_2
    move v1, v5

    move-object v11, v2

    move-object v2, v0

    move-object v0, v11

    :goto_3
    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :cond_1
    :goto_4
    if-eqz v2, :cond_2

    :try_start_3
    invoke-interface {v2}, Ljavax/microedition/io/HttpConnection;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :cond_2
    :goto_5
    invoke-static {}, Ljava/lang/System;->gc()V

    iput-boolean v6, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->running:Z

    sget-boolean v0, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->listener:Lcom/dchoc/toolkit/IHTTPResponseListener;

    new-instance v2, Lcom/dchoc/toolkit/HTTPResponse;

    invoke-direct {v2, v1, v3}, Lcom/dchoc/toolkit/HTTPResponse;-><init>(ILcom/dchoc/toolkit/DChocByteArray;)V

    invoke-interface {v0, v2}, Lcom/dchoc/toolkit/IHTTPResponseListener;->responseReceived(Lcom/dchoc/toolkit/HTTPResponse;)V

    :cond_3
    return-void

    :cond_4
    :try_start_4
    const-string v1, "GET"

    invoke-interface {v0, v1}, Ljavax/microedition/io/HttpConnection;->setRequestMethod(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/HTTPRequest;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->openDataOutputStream()Ljava/io/DataOutputStream;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/HTTPRequest;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :cond_6
    :goto_6
    :try_start_6
    sget-boolean v1, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->listener:Lcom/dchoc/toolkit/IHTTPResponseListener;

    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->getResponseCode()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/dchoc/toolkit/IHTTPResponseListener;->responseCodeReceived(I)V

    :cond_7
    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->getResponseCode()I

    move-result v1

    if-ne v1, v4, :cond_c

    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->getLength()J

    move-result-wide v1

    long-to-int v7, v1

    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->openInputStream()Ljava/io/InputStream;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move-result-object v2

    if-lez v7, :cond_a

    :try_start_7
    new-array v8, v7, [B

    move v1, v6

    :goto_7
    if-ge v1, v7, :cond_8

    sget-boolean v9, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v9, :cond_8

    sub-int v9, v7, v1

    invoke-virtual {v2, v8, v1, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    add-int/2addr v1, v9

    iget-object v9, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->listener:Lcom/dchoc/toolkit/IHTTPResponseListener;

    mul-int/lit8 v10, v1, 0x64

    div-int/2addr v10, v7

    invoke-interface {v9, v10}, Lcom/dchoc/toolkit/IHTTPResponseListener;->percentageDataReceived(I)V

    goto :goto_7

    :catch_1
    move-exception v1

    goto :goto_2

    :cond_8
    sget-boolean v1, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v1, :cond_e

    const/4 v1, 0x0

    invoke-static {v8, v1, v7}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    :goto_8
    move-object v3, v1

    :cond_9
    :goto_9
    sget-boolean v1, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v1, :cond_d

    move v1, v4

    :goto_a
    move-object v11, v2

    move-object v2, v0

    move-object v0, v11

    goto/16 :goto_3

    :cond_a
    invoke-static {}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v7

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_b
    if-eq v1, v5, :cond_b

    sget-boolean v8, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v8, :cond_b

    invoke-virtual {v7, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    goto :goto_b

    :cond_b
    sget-boolean v1, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    if-nez v1, :cond_9

    invoke-virtual {v7}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v1

    const/4 v8, 0x0

    invoke-virtual {v7}, Lcom/dchoc/toolkit/DChocByteArray;->getSize()I

    move-result v7

    invoke-static {v1, v8, v7}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    move-result-object v3

    goto :goto_9

    :cond_c
    :try_start_8
    invoke-interface {v0}, Ljavax/microedition/io/HttpConnection;->getResponseCode()I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-result v1

    move-object v2, v0

    move-object v0, v3

    goto/16 :goto_3

    :catch_2
    move-exception v0

    goto/16 :goto_4

    :catch_3
    move-exception v0

    goto/16 :goto_5

    :catch_4
    move-exception v0

    move-object v2, v3

    move-object v0, v3

    goto/16 :goto_2

    :catch_5
    move-exception v1

    goto/16 :goto_6

    :cond_d
    move v1, v5

    goto :goto_a

    :cond_e
    move-object v1, v3

    goto :goto_8

    :cond_f
    move v1, v5

    move-object v0, v3

    move-object v2, v3

    goto/16 :goto_3
.end method

.method public sendRequest(Lcom/dchoc/toolkit/HTTPRequest;)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->running:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/toolkit/DChocHTTPConnection;->smCancelCurrentRequest:Z

    iput-object p1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->request:Lcom/dchoc/toolkit/HTTPRequest;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->running:Z

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public setResponseListener(Lcom/dchoc/toolkit/IHTTPResponseListener;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/DChocHTTPConnection;->listener:Lcom/dchoc/toolkit/IHTTPResponseListener;

    return-void
.end method
