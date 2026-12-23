.class Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;
.super Ljava/lang/Object;
.source "DataFileStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/file/DataFileStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DataBlock"
.end annotation


# instance fields
.field private blockSize:I

.field private data:[B

.field private numEntries:J

.field private offset:I


# direct methods
.method private constructor <init>(JI)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->offset:I

    new-array v0, p3, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    iput-wide p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->numEntries:J

    iput p3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return-void
.end method

.method synthetic constructor <init>(JILcom/flurry/org/apache/avro/file/DataFileStream$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;-><init>(JI)V

    return-void
.end method

.method constructor <init>(Ljava/nio/ByteBuffer;J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->offset:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iput v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->offset:I

    iput-wide p2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->numEntries:J

    return-void
.end method

.method static synthetic access$200(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)[B
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    return-object v0
.end method

.method static synthetic access$402(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;J)J
    .locals 0

    iput-wide p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->numEntries:J

    return-wide p1
.end method

.method static synthetic access$500(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return v0
.end method

.method static synthetic access$502(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;I)I
    .locals 0

    iput p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return p1
.end method


# virtual methods
.method compressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->getAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/flurry/org/apache/avro/file/Codec;->compress(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    iput v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return-void
.end method

.method decompressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->getAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/flurry/org/apache/avro/file/Codec;->decompress(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    iput v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return-void
.end method

.method getAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->offset:I

    iget v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    invoke-static {v0, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method getBlockSize()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    return v0
.end method

.method getData()[B
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    return-object v0
.end method

.method getNumEntries()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->numEntries:J

    return-wide v0
.end method

.method writeBlockTo(Lcom/flurry/org/apache/avro/io/BinaryEncoder;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->numEntries:J

    invoke-virtual {p1, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeLong(J)V

    iget v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeLong(J)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->data:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->offset:I

    iget v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->blockSize:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeFixed([BII)V

    invoke-virtual {p1, p2}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->writeFixed([B)V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/io/BinaryEncoder;->flush()V

    return-void
.end method
