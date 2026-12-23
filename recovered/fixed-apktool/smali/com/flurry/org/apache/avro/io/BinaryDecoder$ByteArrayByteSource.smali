.class Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;
.super Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;
.source "BinaryDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/io/BinaryDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ByteArrayByteSource"
.end annotation


# instance fields
.field private compacted:Z

.field private data:[B

.field private max:I

.field private position:I


# direct methods
.method private constructor <init>([BII)V
    .locals 3

    const/16 v2, 0x10

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;-><init>()V

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->compacted:Z

    array-length v0, p1

    if-lt v0, v2, :cond_0

    if-ge p3, v2, :cond_1

    :cond_0
    new-array v0, v2, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->data:[B

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->data:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iput p3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->data:[B

    iput p2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    add-int v0, p2, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    goto :goto_0
.end method

.method synthetic constructor <init>([BIILcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;-><init>([BII)V

    return-void
.end method


# virtual methods
.method protected attach(ILcom/flurry/org/apache/avro/io/BinaryDecoder;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->data:[B

    invoke-static {p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$302(Lcom/flurry/org/apache/avro/io/BinaryDecoder;[B)[B

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    invoke-static {p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$402(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    invoke-static {p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$602(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    invoke-static {p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$502(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;-><init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    return-void
.end method

.method protected compactAndFill([BIII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    iget-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->compacted:Z

    if-nez v1, :cond_0

    add-int/lit8 v1, p4, 0x10

    new-array v0, v1, [B

    invoke-static {p1, p2, v0, v2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1, v0, v2, p4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setBuf([BII)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->compacted:Z

    :cond_0
    return-void
.end method

.method public isEof()Z
    .locals 3

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v2

    sub-int v0, v1, v2

    if-nez v0, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    if-lt v1, v2, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v1

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    goto :goto_0
.end method

.method protected readRaw([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->tryReadRaw([BII)I

    move-result v0

    if-ge v0, p3, :cond_0

    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_0
    return-void
.end method

.method protected skipSourceBytes(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->trySkipBytes(J)J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    new-instance v2, Ljava/io/EOFException;

    invoke-direct {v2}, Ljava/io/EOFException;-><init>()V

    throw v2

    :cond_0
    return-void
.end method

.method protected tryReadRaw([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method protected trySkipBytes(J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v2

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v2

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->max:I

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    sub-int/2addr v2, v3

    int-to-long v0, v2

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    int-to-long v2, v2

    add-long/2addr v2, p1

    long-to-int v2, v2

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    :goto_0
    return-wide p1

    :cond_0
    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    int-to-long v2, v2

    add-long/2addr v2, v0

    long-to-int v2, v2

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;->position:I

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    move-wide p1, v0

    goto :goto_0
.end method
