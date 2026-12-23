.class abstract Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;
.super Ljava/io/InputStream;
.source "BinaryDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/io/BinaryDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "ByteSource"
.end annotation


# instance fields
.field protected ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;


# direct methods
.method protected constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method protected attach(ILcom/flurry/org/apache/avro/io/BinaryDecoder;)V
    .locals 2

    const/4 v1, 0x0

    new-array v0, p1, [B

    invoke-static {p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$302(Lcom/flurry/org/apache/avro/io/BinaryDecoder;[B)[B

    invoke-static {p2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$402(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    invoke-static {p2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$602(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    invoke-static {p2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$502(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;-><init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    return-void
.end method

.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected compactAndFill([BIII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2, p1, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1, p3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    add-int v1, p3, p4

    array-length v2, p1

    sub-int/2addr v2, p4

    invoke-virtual {p0, p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->tryReadRaw([BII)I

    move-result v1

    add-int v0, p4, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setLimit(I)V

    return-void
.end method

.method protected detach()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detach()V

    return-void
.end method

.method abstract isEof()Z
.end method

.method public read([BII)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v2

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v3

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v0

    sub-int v4, v2, v3

    if-lt v4, p3, :cond_0

    invoke-static {v0, v3, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, p3

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    :goto_0
    return p3

    :cond_0
    invoke-static {v0, v3, p1, p2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v4

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    add-int v5, p2, v4

    sub-int v6, p3, v4

    invoke-virtual {p0, p1, v5, v6}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->tryReadRaw([BII)I

    move-result v5

    add-int v1, v4, v5

    if-nez v1, :cond_1

    const/4 p3, -0x1

    goto :goto_0

    :cond_1
    move p3, v1

    goto :goto_0
.end method

.method protected abstract readRaw([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public skip(J)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v2

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v3

    sub-int v4, v2, v3

    int-to-long v5, v4

    cmp-long v5, v5, p1

    if-lez v5, :cond_0

    int-to-long v5, v3

    add-long/2addr v5, p1

    long-to-int v3, v5

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    :goto_0
    return-wide p1

    :cond_0
    move v3, v2

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v5, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    int-to-long v5, v4

    sub-long v5, p1, v5

    invoke-virtual {p0, v5, v6}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->trySkipBytes(J)J

    move-result-wide v0

    int-to-long v5, v4

    add-long p1, v0, v5

    goto :goto_0
.end method

.method protected abstract skipSourceBytes(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract tryReadRaw([BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract trySkipBytes(J)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
