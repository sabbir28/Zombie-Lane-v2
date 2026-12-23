.class public Lcom/flurry/org/apache/avro/file/DataFileWriter;
.super Ljava/lang/Object;
.source "DataFileWriter.java"

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/io/Flushable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;,
        Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;,
        Lcom/flurry/org/apache/avro/file/DataFileWriter$AppendWriteException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;",
        "Ljava/io/Flushable;"
    }
.end annotation


# instance fields
.field private blockCount:J

.field private bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

.field private buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

.field private codec:Lcom/flurry/org/apache/avro/file/Codec;

.field private dout:Lcom/flurry/org/apache/avro/io/DatumWriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/apache/avro/io/DatumWriter",
            "<TD;>;"
        }
    .end annotation
.end field

.field private isOpen:Z

.field private final meta:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private out:Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>.BufferedFileOutputStream;"
        }
    .end annotation
.end field

.field private schema:Lcom/flurry/org/apache/avro/Schema;

.field private sync:[B

.field private syncInterval:I

.field private vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/io/DatumWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/io/DatumWriter",
            "<TD;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    const/16 v0, 0x3e80

    iput v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->syncInterval:I

    iput-object p1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->dout:Lcom/flurry/org/apache/avro/io/DatumWriter;

    return-void
.end method

.method private assertNotOpen()V
    .locals 2

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->isOpen:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "already open"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method

.method private assertOpen()V
    .locals 2

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->isOpen:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "not open"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method

.method private bufferInUse()I
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->size()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->bytesBuffered()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private static generateSync()[B
    .locals 6

    :try_start_0
    const-string v4, "MD5"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v5, Ljava/rmi/server/UID;

    invoke-direct {v5}, Ljava/rmi/server/UID;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    return-object v4

    :catch_0
    move-exception v1

    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v4
.end method

.method private init(Ljava/io/OutputStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x0

    new-instance v1, Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;

    invoke-direct {v1, p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;-><init>(Lcom/flurry/org/apache/avro/file/DataFileWriter;Ljava/io/OutputStream;)V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->out:Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;

    new-instance v0, Lcom/flurry/org/apache/avro/io/EncoderFactory;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/EncoderFactory;-><init>()V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->out:Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;

    invoke-virtual {v0, v1, v6}, Lcom/flurry/org/apache/avro/io/EncoderFactory;->binaryEncoder(Ljava/io/OutputStream;Lcom/flurry/org/apache/avro/io/BinaryEncoder;)Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->dout:Lcom/flurry/org/apache/avro/io/DatumWriter;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v1, v2}, Lcom/flurry/org/apache/avro/io/DatumWriter;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    new-instance v1, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    iget v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->syncInterval:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const v3, 0x3ffffffe    # 1.9999998f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;-><init>(I)V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v0, v1, v6}, Lcom/flurry/org/apache/avro/io/EncoderFactory;->binaryEncoder(Ljava/io/OutputStream;Lcom/flurry/org/apache/avro/io/BinaryEncoder;)Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/flurry/org/apache/avro/file/CodecFactory;->nullCodec()Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->isOpen:Z

    return-void
.end method

.method public static isReservedMeta(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "avro."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private resetBufferTo(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->flush()V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->reset()V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, p1}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->write([BII)V

    return-void
.end method

.method private setMetaInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    :try_start_0
    const-string v1, "UTF-8"

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMetaInternal(Ljava/lang/String;[B)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private setMetaInternal(Ljava/lang/String;[B)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B)",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertNotOpen()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method private writeBlock()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v4, 0x0

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->flush()V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->getByteArrayAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;-><init>(Ljava/nio/ByteBuffer;J)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v0, v2}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->compressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    invoke-virtual {v0, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->writeBlockTo(Lcom/flurry/org/apache/avro/io/BinaryEncoder;[B)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->buffer:Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileWriter$NonCopyingByteArrayOutputStream;->reset()V

    iput-wide v4, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    :cond_0
    return-void
.end method

.method private writeIfBlockFull()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufferInUse()I

    move-result v0

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->syncInterval:I

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->writeBlock()V

    :cond_0
    return-void
.end method


# virtual methods
.method public append(Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertOpen()V

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufferInUse()I

    move-result v2

    :try_start_0
    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->dout:Lcom/flurry/org/apache/avro/io/DatumWriter;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-interface {v3, p1, v4}, Lcom/flurry/org/apache/avro/io/DatumWriter;->write(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Encoder;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->writeIfBlockFull()V

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v2}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->resetBufferTo(I)V

    new-instance v3, Lcom/flurry/org/apache/avro/file/DataFileWriter$AppendWriteException;

    invoke-direct {v3, v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter$AppendWriteException;-><init>(Ljava/lang/Exception;)V

    throw v3

    :catch_1
    move-exception v1

    invoke-direct {p0, v2}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->resetBufferTo(I)V

    new-instance v3, Lcom/flurry/org/apache/avro/file/DataFileWriter$AppendWriteException;

    invoke-direct {v3, v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter$AppendWriteException;-><init>(Ljava/lang/Exception;)V

    throw v3
.end method

.method public appendAllFrom(Lcom/flurry/org/apache/avro/file/DataFileStream;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/file/DataFileStream",
            "<TD;>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertOpen()V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v3, v2}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Schema from file "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " does not match"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_0
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->writeBlock()V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v1

    const/4 v0, 0x0

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v3, v1}, Lcom/flurry/org/apache/avro/file/Codec;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-nez p2, :cond_1

    :goto_0
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    move-result-object v0

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    invoke-virtual {v0, v3, v4}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->writeBlockTo(Lcom/flurry/org/apache/avro/io/BinaryEncoder;[B)V

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->decompressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v0, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->compressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    invoke-virtual {v0, v3, v4}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->writeBlockTo(Lcom/flurry/org/apache/avro/io/BinaryEncoder;[B)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public appendEncoded(Ljava/nio/ByteBuffer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertOpen()V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->bufOut:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {v1, v2, v0, v3}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeFixed([BII)V

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->blockCount:J

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->writeIfBlockFull()V

    return-void
.end method

.method public appendTo(Ljava/io/File;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertNotOpen()V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    new-instance v5, Ljava/io/FileNotFoundException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Not found: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v5

    :cond_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v5, "r"

    invoke-direct {v2, p1, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    new-instance v3, Lcom/flurry/org/apache/avro/file/DataFileReader;

    new-instance v5, Lcom/flurry/org/apache/avro/file/SeekableFileInput;

    invoke-direct {v5, v1}, Lcom/flurry/org/apache/avro/file/SeekableFileInput;-><init>(Ljava/io/FileDescriptor;)V

    new-instance v6, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;

    invoke-direct {v6}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;-><init>()V

    invoke-direct {v3, v5, v6}, Lcom/flurry/org/apache/avro/file/DataFileReader;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v5

    iput-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader;->getHeader()Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    move-result-object v5

    iget-object v5, v5, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    iput-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader;->getHeader()Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    move-result-object v6

    iget-object v6, v6, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    invoke-interface {v5, v6}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    const-string v6, "avro.codec"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_1

    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, v0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v4}, Lcom/flurry/org/apache/avro/file/CodecFactory;->fromString(Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v5

    iput-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    :goto_0
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    new-instance v5, Ljava/io/FileOutputStream;

    const/4 v6, 0x1

    invoke-direct {v5, p1, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {p0, v5}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->init(Ljava/io/OutputStream;)V

    return-object p0

    :cond_1
    invoke-static {}, Lcom/flurry/org/apache/avro/file/CodecFactory;->nullCodec()Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v5

    iput-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->flush()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->out:Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;->close()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->isOpen:Z

    return-void
.end method

.method public create(Lcom/flurry/org/apache/avro/Schema;Ljava/io/File;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/Schema;",
            "Ljava/io/File;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->create(Lcom/flurry/org/apache/avro/Schema;Ljava/io/OutputStream;)Lcom/flurry/org/apache/avro/file/DataFileWriter;

    move-result-object v0

    return-object v0
.end method

.method public create(Lcom/flurry/org/apache/avro/Schema;Ljava/io/OutputStream;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/Schema;",
            "Ljava/io/OutputStream;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertNotOpen()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->schema:Lcom/flurry/org/apache/avro/Schema;

    const-string v2, "avro.schema"

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMetaInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/DataFileWriter;

    invoke-static {}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->generateSync()[B

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    invoke-direct {p0, p2}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->init(Ljava/io/OutputStream;)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    sget-object v3, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeFixed([B)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeMapStart()V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->setItemCount(J)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->meta:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->startItem()V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeString(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-virtual {v3, v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeBytes([B)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeMapEnd()V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync:[B

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeFixed([B)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->flush()V

    return-object p0
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->sync()J

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->vout:Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->flush()V

    return-void
.end method

.method public setCodec(Lcom/flurry/org/apache/avro/file/CodecFactory;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/file/CodecFactory;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertNotOpen()V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    const-string v0, "avro.codec"

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/Codec;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMetaInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/DataFileWriter;

    return-object p0
.end method

.method public setMeta(Ljava/lang/String;J)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMeta(Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/DataFileWriter;

    move-result-object v0

    return-object v0
.end method

.method public setMeta(Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    :try_start_0
    const-string v1, "UTF-8"

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMeta(Ljava/lang/String;[B)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setMeta(Ljava/lang/String;[B)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B)",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->isReservedMeta(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot set reserved meta key: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->setMetaInternal(Ljava/lang/String;[B)Lcom/flurry/org/apache/avro/file/DataFileWriter;

    move-result-object v0

    return-object v0
.end method

.method public setSyncInterval(I)Lcom/flurry/org/apache/avro/file/DataFileWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/flurry/org/apache/avro/file/DataFileWriter",
            "<TD;>;"
        }
    .end annotation

    const/16 v0, 0x20

    if-lt p1, v0, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    if-le p1, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid syncInterval value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iput p1, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->syncInterval:I

    return-object p0
.end method

.method public sync()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->assertOpen()V

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileWriter;->writeBlock()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileWriter;->out:Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileWriter$BufferedFileOutputStream;->tell()J

    move-result-wide v0

    return-wide v0
.end method
