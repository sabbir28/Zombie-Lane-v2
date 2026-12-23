.class public Lcom/dchoc/toolkit/HTTPRequest;
.super Ljava/lang/Object;


# instance fields
.field private data:Lcom/dchoc/toolkit/DChocByteArray;

.field private headers:Ljava/util/Hashtable;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/HTTPRequest;->url:Ljava/lang/String;

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/dchoc/toolkit/HTTPRequest;->headers:Ljava/util/Hashtable;

    return-void
.end method


# virtual methods
.method public getData()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/HTTPRequest;->data:Lcom/dchoc/toolkit/DChocByteArray;

    return-object v0
.end method

.method public getHeaders()Ljava/util/Hashtable;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/HTTPRequest;->headers:Ljava/util/Hashtable;

    return-object v0
.end method

.method public getURL()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/HTTPRequest;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/HTTPRequest;->data:Lcom/dchoc/toolkit/DChocByteArray;

    return-void
.end method

.method public setHeaderField(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/HTTPRequest;->headers:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
