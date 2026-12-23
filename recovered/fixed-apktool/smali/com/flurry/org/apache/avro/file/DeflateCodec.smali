.class Lcom/flurry/org/apache/avro/file/DeflateCodec;
.super Lcom/flurry/org/apache/avro/file/Codec;
.source "DeflateCodec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/file/DeflateCodec$Option;
    }
.end annotation


# instance fields
.field private compressionLevel:I

.field private deflater:Ljava/util/zip/Deflater;

.field private inflater:Ljava/util/zip/Inflater;

.field private nowrap:Z

.field private outputBuffer:Ljava/io/ByteArrayOutputStream;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/Codec;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    iput p1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->compressionLevel:I

    return-void
.end method

.method private getDeflater()Ljava/util/zip/Deflater;
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->deflater:Ljava/util/zip/Deflater;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/zip/Deflater;

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->compressionLevel:I

    iget-boolean v2, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    invoke-direct {v0, v1, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->deflater:Ljava/util/zip/Deflater;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->deflater:Ljava/util/zip/Deflater;

    return-object v0
.end method

.method private getInflater()Ljava/util/zip/Inflater;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->inflater:Ljava/util/zip/Inflater;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/zip/Inflater;

    iget-boolean v1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->inflater:Ljava/util/zip/Inflater;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->inflater:Ljava/util/zip/Inflater;

    return-object v0
.end method

.method private getOutputBuffer(I)Ljava/io/ByteArrayOutputStream;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->outputBuffer:Ljava/io/ByteArrayOutputStream;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->outputBuffer:Ljava/io/ByteArrayOutputStream;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->outputBuffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->outputBuffer:Ljava/io/ByteArrayOutputStream;

    return-object v0
.end method

.method private writeAndClose(Ljava/nio/ByteBuffer;Ljava/io/OutputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int v2, v3, v4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    :try_start_0
    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v3

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    throw v3
.end method


# virtual methods
.method compress(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->getOutputBuffer(I)Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    new-instance v1, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->getDeflater()Ljava/util/zip/Deflater;

    move-result-object v3

    invoke-direct {v1, v0, v3}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    invoke-direct {p0, p1, v1}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->writeAndClose(Ljava/nio/ByteBuffer;Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    return-object v2
.end method

.method decompress(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->getOutputBuffer(I)Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    new-instance v1, Ljava/util/zip/InflaterOutputStream;

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->getInflater()Ljava/util/zip/Inflater;

    move-result-object v3

    invoke-direct {v1, v0, v3}, Ljava/util/zip/InflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Inflater;)V

    invoke-direct {p0, p1, v1}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->writeAndClose(Ljava/nio/ByteBuffer;Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    return-object v2
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p0, p1, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/file/DeflateCodec;

    iget-boolean v3, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    iget-boolean v4, v0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    if-eq v3, v4, :cond_0

    move v1, v2

    goto :goto_0
.end method

.method getName()Ljava/lang/String;
    .locals 1

    const-string v0, "deflate"

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->nowrap:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DeflateCodec;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec;->compressionLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
