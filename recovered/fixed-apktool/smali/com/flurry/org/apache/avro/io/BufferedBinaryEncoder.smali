.class public Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;
.super Lcom/flurry/org/apache/avro/io/BinaryEncoder;
.source "BufferedBinaryEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$1;,
        Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;,
        Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;
    }
.end annotation


# instance fields
.field private buf:[B

.field private bulkLimit:I

.field private pos:I

.field private sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;I)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;-><init>()V

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->configure(Ljava/io/OutputStream;I)Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;

    return-void
.end method

.method private ensureBounds(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    array-length v1, v1

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    sub-int v0, v1, v2

    if-ge v0, p1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V

    :cond_0
    return-void
.end method

.method private flushBuffer()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x0

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-virtual {v0, v1, v3, v2}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;->innerWrite([BII)V

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    :cond_0
    return-void
.end method

.method private writeByte(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    array-length v1, v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    return-void
.end method


# virtual methods
.method public bytesBuffered()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return v0
.end method

.method configure(Ljava/io/OutputStream;I)Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;
    .locals 4

    const/16 v3, 0x200

    if-nez p1, :cond_0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "OutputStream cannot be null!"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    if-lez v1, :cond_1

    :try_start_0
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    new-instance v1, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;-><init>(Ljava/io/OutputStream;Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$1;)V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;

    const/4 v1, 0x0

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    array-length v1, v1

    if-eq v1, p2, :cond_3

    :cond_2
    new-array v1, p2, [B

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    :cond_3
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    array-length v1, v1

    ushr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->bulkLimit:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->bulkLimit:I

    if-le v1, v3, :cond_4

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->bulkLimit:I

    :cond_4
    return-object p0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v2, "Failure flushing old output"

    invoke-direct {v1, v2, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;->innerFlush()V

    return-void
.end method

.method public writeBoolean(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    array-length v0, v0

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V

    :cond_0
    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeBoolean(Z[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return-void
.end method

.method public writeDouble(D)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, p2, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeDouble(D[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return-void
.end method

.method public writeFixed([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->bulkLimit:I

    if-le p3, v0, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flushBuffer()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->sink:Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;->innerWrite([BII)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->ensureBounds(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    goto :goto_0
.end method

.method public writeFloat(F)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeFloat(F[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return-void
.end method

.method public writeInt(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeInt(I[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return-void
.end method

.method public writeLong(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    invoke-static {p1, p2, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeLong(J[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->pos:I

    return-void
.end method

.method protected writeZero()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeByte(I)V

    return-void
.end method
