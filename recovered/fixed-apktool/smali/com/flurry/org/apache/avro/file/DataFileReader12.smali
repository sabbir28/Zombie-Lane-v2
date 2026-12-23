.class public Lcom/flurry/org/apache/avro/file/DataFileReader12;
.super Ljava/lang/Object;
.source "DataFileReader12.java"

# interfaces
.implements Lcom/flurry/org/apache/avro/file/FileReader;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/flurry/org/apache/avro/file/FileReader",
        "<TD;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# static fields
.field private static final CODEC:Ljava/lang/String; = "codec"

.field private static final COUNT:Ljava/lang/String; = "count"

.field private static final FOOTER_BLOCK:J = -0x1L

.field static final MAGIC:[B

.field private static final NULL_CODEC:Ljava/lang/String; = "null"

.field private static final SCHEMA:Ljava/lang/String; = "schema"

.field private static final SYNC:Ljava/lang/String; = "sync"

.field private static final SYNC_INTERVAL:I = 0x3e80

.field private static final SYNC_SIZE:I = 0x10

.field private static final VERSION:B


# instance fields
.field private blockCount:J

.field private blockStart:J

.field private count:J

.field private in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

.field private meta:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private peek:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field private reader:Lcom/flurry/org/apache/avro/io/DatumReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/apache/avro/io/DatumReader",
            "<TD;>;"
        }
    .end annotation
.end field

.field private schema:Lcom/flurry/org/apache/avro/Schema;

.field private sync:[B

.field private syncBuffer:[B

.field private vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x4ft
        0x62t
        0x6at
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/file/SeekableInput;",
            "Lcom/flurry/org/apache/avro/io/DatumReader",
            "<TD;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    const/16 v14, 0x10

    new-array v14, v14, [B

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    const/16 v14, 0x10

    new-array v14, v14, [B

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    new-instance v14, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    move-object/from16 v0, p1

    invoke-direct {v14, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;)V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    const/4 v14, 0x4

    new-array v12, v14, [B

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v14, v12}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read([B)I

    sget-object v14, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    invoke-static {v14, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v14

    if-nez v14, :cond_0

    new-instance v14, Ljava/io/IOException;

    const-string v15, "Not a data file."

    invoke-direct {v14, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v14

    :cond_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v10

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    const-wide/16 v15, 0x4

    sub-long v15, v10, v15

    invoke-virtual/range {v14 .. v16}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v14

    shl-int/lit8 v14, v14, 0x18

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v15

    shl-int/lit8 v15, v15, 0x10

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v15

    shl-int/lit8 v15, v15, 0x8

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v15

    add-int v4, v14, v15

    int-to-long v14, v4

    sub-long v14, v10, v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v15}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readMapStart()J

    move-result-wide v8

    const-wide/16 v14, 0x0

    cmp-long v14, v8, v14

    if-lez v14, :cond_3

    :cond_1
    const-wide/16 v5, 0x0

    :goto_0
    cmp-long v14, v5, v8

    if-gez v14, :cond_2

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v14

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/util/Utf8;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    new-array v2, v14, [B

    invoke-virtual {v13, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    invoke-interface {v14, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v14, 0x1

    add-long/2addr v5, v14

    goto :goto_0

    :cond_2
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->mapNext()J

    move-result-wide v8

    const-wide/16 v14, 0x0

    cmp-long v14, v8, v14

    if-nez v14, :cond_1

    :cond_3
    const-string/jumbo v14, "sync"

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMeta(Ljava/lang/String;)[B

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    const-string v14, "count"

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaLong(Ljava/lang/String;)J

    move-result-wide v14

    move-object/from16 v0, p0

    iput-wide v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->count:J

    const-string v14, "codec"

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    const-string v14, "null"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_4

    new-instance v14, Ljava/io/IOException;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Unknown codec: "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v14

    :cond_4
    const-string v14, "schema"

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/flurry/org/apache/avro/Schema;->parse(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/flurry/org/apache/avro/file/DataFileReader12;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p2

    invoke-interface {v0, v14}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    sget-object v14, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    array-length v14, v14

    int-to-long v14, v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v15}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V

    return-void
.end method

.method private skipSync()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid sync!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMeta(Ljava/lang/String;)[B
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMetaLong(Ljava/lang/String;)J
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-wide v0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMetaString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMeta(Ljava/lang/String;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v2, 0x0

    :goto_0
    monitor-exit p0

    return-object v2

    :cond_0
    :try_start_1
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public getSchema()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public hasNext()Z
    .locals 5

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-nez v1, :cond_0

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->next()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0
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
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TD;"
        }
    .end annotation

    const/4 v3, 0x0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-eqz v2, :cond_0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    iput-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    :goto_0
    return-object v1

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, v2}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->next(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public declared-synchronized next(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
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

    monitor-enter p0

    :cond_0
    :goto_0
    :try_start_0
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_1
    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->skipSync()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    :try_start_2
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-interface {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->read(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v0

    goto :goto_1
.end method

.method public pastSync(J)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    const-wide/16 v2, 0x10

    add-long/2addr v2, p1

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public remove()V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public declared-synchronized seek(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iput-wide p1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized sync(J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v6, 0x10

    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    add-long/2addr v2, v6

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_4

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v2, v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    aget-byte v2, v2, v1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    add-int v4, v0, v1

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v5, v5

    rem-int/2addr v4, v5

    aget-byte v3, v3, v4

    if-eq v2, v3, :cond_2

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v2, v2

    if-ne v1, v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    sub-long/2addr v2, v6

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    :try_start_2
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v3, v3

    rem-int v3, v0, v3

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public tell()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    return-wide v0
.end method
