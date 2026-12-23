.class Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;
.super Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;
.source "BinaryDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/io/BinaryDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InputStreamByteSource"
.end annotation


# instance fields
.field private in:Ljava/io/InputStream;

.field protected isEof:Z


# direct methods
.method private constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public isEof()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    return v0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v3

    sub-int/2addr v2, v3

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_0
    return v1

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v2

    aget-byte v2, v2, v0

    and-int/lit16 v1, v2, 0xff

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    goto :goto_0
.end method

.method protected readRaw([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p3, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_0
    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected skipSourceBytes(J)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x1

    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    :goto_0
    cmp-long v3, p1, v4

    if-lez v3, :cond_3

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v3, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    cmp-long v3, v0, v4

    if-lez v3, :cond_0

    sub-long/2addr p1, v0

    goto :goto_0

    :cond_0
    cmp-long v3, v0, v4

    if-nez v3, :cond_2

    if-eqz v2, :cond_1

    iput-boolean v6, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v3, Ljava/io/EOFException;

    invoke-direct {v3}, Ljava/io/EOFException;-><init>()V

    throw v3

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    iput-boolean v6, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v3, Ljava/io/EOFException;

    invoke-direct {v3}, Ljava/io/EOFException;-><init>()V

    throw v3

    :cond_3
    return-void
.end method

.method protected tryReadRaw([BII)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v4, 0x1

    move v1, p3

    :goto_0
    if-lez v1, :cond_0

    :try_start_0
    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v3, p1, p2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-gez v2, :cond_1

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_1
    sub-int v3, p3, v1

    return v3

    :cond_1
    sub-int/2addr v1, v2

    add-int/2addr p2, v2

    goto :goto_0

    :catch_0
    move-exception v0

    iput-boolean v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    goto :goto_1
.end method

.method protected trySkipBytes(J)J
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v8, 0x0

    const/4 v7, 0x1

    move-wide v1, p1

    const/4 v5, 0x0

    :goto_0
    cmp-long v6, v1, v8

    if-lez v6, :cond_1

    :try_start_0
    iget-object v6, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v6, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    cmp-long v6, v3, v8

    if-lez v6, :cond_0

    sub-long/2addr v1, v3

    goto :goto_0

    :cond_0
    cmp-long v6, v3, v8

    if-nez v6, :cond_3

    if-eqz v5, :cond_2

    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    :cond_1
    :goto_1
    sub-long v6, p1, v1

    return-wide v6

    :cond_2
    const/4 v5, 0x1

    goto :goto_0

    :cond_3
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    iput-boolean v7, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    goto :goto_1
.end method
