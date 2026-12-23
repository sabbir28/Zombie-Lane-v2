.class public Lcom/flurry/org/apache/avro/file/DataFileStream;
.super Ljava/lang/Object;
.source "DataFileStream.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/file/DataFileStream$1;,
        Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;,
        Lcom/flurry/org/apache/avro/file/DataFileStream$Header;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator",
        "<TD;>;",
        "Ljava/lang/Iterable",
        "<TD;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field private availableBlock:Z

.field private block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

.field blockBuffer:Ljava/nio/ByteBuffer;

.field blockCount:J

.field blockRemaining:J

.field private blockSize:J

.field private codec:Lcom/flurry/org/apache/avro/file/Codec;

.field datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

.field private header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

.field private reader:Lcom/flurry/org/apache/avro/io/DatumReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/apache/avro/io/DatumReader",
            "<TD;>;"
        }
    .end annotation
.end field

.field syncBuffer:[B

.field vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/io/DatumReader",
            "<TD;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iput-object p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Lcom/flurry/org/apache/avro/io/DatumReader",
            "<TD;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iput-object p2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->initialize(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method protected blockFinished()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->inputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getBlockCount()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    return-wide v0
.end method

.method public getHeader()Lcom/flurry/org/apache/avro/file/DataFileStream$Header;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    return-object v0
.end method

.method public getMeta(Ljava/lang/String;)[B
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getMetaKeys()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMetaLong(Ljava/lang/String;)J
    .locals 2

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getMetaString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMeta(Ljava/lang/String;)[B

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public getSchema()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public hasNext()Z
    .locals 10

    const-wide/16 v8, 0x0

    const/4 v2, 0x0

    :try_start_0
    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    cmp-long v3, v3, v8

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->isEnd()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v3, Ljava/io/IOException;

    const-string v4, "Block read partially, the data may be corrupt"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :catch_0
    move-exception v1

    :cond_0
    :goto_0
    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    invoke-virtual {p0, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream;->nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    move-result-object v3

    iput-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v3, v4}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->decompressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->getAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    iget-object v6, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder([BIILcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v3

    iput-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    :cond_2
    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    cmp-long v3, v3, v8

    if-eqz v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :catch_1
    move-exception v1

    new-instance v2, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v2, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method hasNextBlock()Z
    .locals 8

    const/4 v3, 0x0

    const/4 v2, 0x1

    :try_start_0
    iget-boolean v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    if-eqz v4, :cond_0

    :goto_0
    return v2

    :cond_0
    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->isEnd()Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    iget-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    const-wide/32 v6, 0x7fffffff

    cmp-long v4, v4, v6

    if-gtz v4, :cond_2

    iget-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gez v4, :cond_3

    :cond_2
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Block size invalid or too large for this implementation: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_0
    move-exception v1

    move v2, v3

    goto :goto_0

    :cond_3
    iget-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iput-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    new-instance v2, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v2, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method initialize(Ljava/io/InputStream;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v12, 0x0

    const/4 v11, 0x0

    new-instance v9, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-direct {v9, v11}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;-><init>(Lcom/flurry/org/apache/avro/file/DataFileStream$1;)V

    iput-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v9

    iget-object v10, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9, p1, v10}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v9

    iput-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    sget-object v9, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    array-length v9, v9

    new-array v7, v9, [B

    :try_start_0
    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9, v7}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v9, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    invoke-static {v9, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v9

    if-nez v9, :cond_0

    new-instance v9, Ljava/io/IOException;

    const-string v10, "Not a data file."

    invoke-direct {v9, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v9

    :catch_0
    move-exception v1

    new-instance v9, Ljava/io/IOException;

    const-string v10, "Not a data file."

    invoke-direct {v9, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v9

    :cond_0
    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readMapStart()J

    move-result-wide v5

    cmp-long v9, v5, v12

    if-lez v9, :cond_3

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    cmp-long v9, v2, v5

    if-gez v9, :cond_2

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9, v11}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v9

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/util/Utf8;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9, v11}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    new-array v0, v9, [B

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v9, v9, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    invoke-interface {v9, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v9}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/16 v9, 0x1

    add-long/2addr v2, v9

    goto :goto_0

    :cond_2
    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->mapNext()J

    move-result-wide v5

    cmp-long v9, v5, v12

    if-nez v9, :cond_1

    :cond_3
    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v10, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v10, v10, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    invoke-virtual {v9, v10}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v10, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v10}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$102(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;Ljava/util/List;)Ljava/util/List;

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    const-string v10, "avro.schema"

    invoke-virtual {p0, v10}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    invoke-static {v10, v11}, Lcom/flurry/org/apache/avro/Schema;->parse(Ljava/lang/String;Z)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v10

    iput-object v10, v9, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v9

    iput-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    iget-object v9, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v10, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v10, v10, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v9, v10}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method

.method initialize(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p2, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v0, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<TD;>;"
        }
    .end annotation

    return-object p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TD;"
        }
    .end annotation

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->next(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public next(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)TD;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-interface {v1, p1, v2}, Lcom/flurry/org/apache/avro/io/DatumReader;->read(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v1, 0x0

    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockFinished()V

    :cond_1
    return-object v0
.end method

.method public nextBlock()Ljava/nio/ByteBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_0
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not at block start."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$200(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)[B

    move-result-object v0

    array-length v0, v0

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v1, v1

    if-ge v0, v1, :cond_2

    :cond_1
    new-instance p1, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;-><init>(JILcom/flurry/org/apache/avro/file/DataFileStream$1;)V

    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$200(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)[B

    move-result-object v1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$500(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([BII)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v1, v1, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid sync!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    invoke-static {p1, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$402(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;J)J

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v0, v0

    invoke-static {p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$502(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;I)I

    goto :goto_0

    :cond_3
    iput-boolean v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    return-object p1
.end method

.method public remove()V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;
    .locals 2

    const-string v1, "avro.codec"

    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/file/CodecFactory;->fromString(Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v1

    :goto_0
    return-object v1

    :cond_0
    invoke-static {}, Lcom/flurry/org/apache/avro/file/CodecFactory;->nullCodec()Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v1

    goto :goto_0
.end method
