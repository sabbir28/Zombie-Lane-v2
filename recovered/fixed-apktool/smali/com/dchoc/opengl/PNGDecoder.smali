.class public Lcom/dchoc/opengl/PNGDecoder;
.super Ljava/lang/Object;


# static fields
.field private static final ERROR_DEBUGGING:Z = true

.field private static final MAX_SCANLINE_SIZE:I = 0x2000

.field private static final VERBOSE_DEBUGGING:Z = false

.field private static final ZIP_BUFFER_SIZE:I = 0x8000

.field private static sm4ByteBuffer:[B

.field private static smBitDepth:I

.field private static smByteLineBuffer:[B

.field private static smChunkCRC:J

.field private static smChunkDataBytesLeftToRead:J

.field private static smChunkLength:J

.field private static smChunkType:J

.field private static smColorType:I

.field private static smCompressionMethod:I

.field private static smFilterMethod:I

.field private static smHeight:I

.field private static smInflater:Ljava/util/zip/Inflater;

.field private static smInputStream:Ljava/io/InputStream;

.field private static smInterlaceMethod:I

.field private static smShortLineBuffer:[S

.field private static smSignatureBuffer:[B

.field private static smUnzipScanline:[B

.field private static smWidth:I

.field private static smZipBuffer:[B


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v4, 0x2000

    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    const/16 v0, 0x8

    new-array v0, v0, [B

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smSignatureBuffer:[B

    const/4 v0, 0x4

    new-array v0, v0, [B

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    sput-wide v2, Lcom/dchoc/opengl/PNGDecoder;->smChunkLength:J

    sput-wide v2, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    sput-wide v2, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    sput-wide v2, Lcom/dchoc/opengl/PNGDecoder;->smChunkCRC:J

    sput v1, Lcom/dchoc/opengl/PNGDecoder;->smBitDepth:I

    sput v1, Lcom/dchoc/opengl/PNGDecoder;->smColorType:I

    sput v1, Lcom/dchoc/opengl/PNGDecoder;->smCompressionMethod:I

    sput v1, Lcom/dchoc/opengl/PNGDecoder;->smFilterMethod:I

    sput v1, Lcom/dchoc/opengl/PNGDecoder;->smInterlaceMethod:I

    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    new-array v0, v4, [B

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    const/16 v0, 0x800

    new-array v0, v0, [S

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smShortLineBuffer:[S

    new-array v0, v4, [B

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smByteLineBuffer:[B

    const v0, 0x8000

    new-array v0, v0, [B

    sput-object v0, Lcom/dchoc/opengl/PNGDecoder;->smZipBuffer:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeRGBAIntoShortBuffer(Ljava/nio/ShortBuffer;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    sget v0, Lcom/dchoc/opengl/PNGDecoder;->smWidth:I

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    move v0, v1

    :goto_0
    sget v2, Lcom/dchoc/opengl/PNGDecoder;->smHeight:I

    if-ge v0, v2, :cond_1

    :try_start_0
    sget-object v2, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    invoke-static {v2, v4}, Lcom/dchoc/opengl/PNGDecoder;->unzip([BI)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    const/4 v2, 0x1

    move v3, v1

    :goto_2
    if-ge v2, v4, :cond_0

    sget-object v5, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    aget-byte v5, v5, v2

    sget-object v6, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    add-int/lit8 v7, v2, 0x1

    aget-byte v6, v6, v7

    sget-object v7, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    add-int/lit8 v8, v2, 0x2

    aget-byte v7, v7, v8

    sget-object v8, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    add-int/lit8 v9, v2, 0x3

    aget-byte v8, v8, v9

    packed-switch p1, :pswitch_data_0

    :goto_3
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x4

    goto :goto_2

    :catch_0
    move-exception v2

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PNGDecoder.decodeRGBAIntoShortBuffer exception "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_0
    sget-object v9, Lcom/dchoc/opengl/PNGDecoder;->smShortLineBuffer:[S

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xb

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v6, v6, 0x3

    shl-int/lit8 v6, v6, 0x6

    or-int/2addr v5, v6

    and-int/lit16 v6, v7, 0xff

    shr-int/lit8 v6, v6, 0x3

    shl-int/lit8 v6, v6, 0x1

    or-int/2addr v5, v6

    and-int/lit16 v6, v8, 0xff

    shr-int/lit8 v6, v6, 0x7

    shl-int/lit8 v6, v6, 0x0

    or-int/2addr v5, v6

    int-to-short v5, v5

    aput-short v5, v9, v3

    goto :goto_3

    :pswitch_1
    sget-object v8, Lcom/dchoc/opengl/PNGDecoder;->smShortLineBuffer:[S

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xb

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v6, v6, 0x2

    shl-int/lit8 v6, v6, 0x5

    or-int/2addr v5, v6

    and-int/lit16 v6, v7, 0xff

    shr-int/lit8 v6, v6, 0x3

    shl-int/lit8 v6, v6, 0x0

    or-int/2addr v5, v6

    int-to-short v5, v5

    aput-short v5, v8, v3

    goto :goto_3

    :pswitch_2
    sget-object v9, Lcom/dchoc/opengl/PNGDecoder;->smShortLineBuffer:[S

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v5, v5, 0x4

    shl-int/lit8 v5, v5, 0xc

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v6, v6, 0x4

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    and-int/lit16 v6, v7, 0xff

    shr-int/lit8 v6, v6, 0x4

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    and-int/lit16 v6, v8, 0xff

    shr-int/lit8 v6, v6, 0x4

    shl-int/lit8 v6, v6, 0x0

    or-int/2addr v5, v6

    int-to-short v5, v5

    aput-short v5, v9, v3

    goto :goto_3

    :cond_0
    sget-object v2, Lcom/dchoc/opengl/PNGDecoder;->smShortLineBuffer:[S

    sget v3, Lcom/dchoc/opengl/PNGDecoder;->smWidth:I

    invoke-virtual {p0, v2, v1, v3}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_1
    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static decodeRGBA_8888(Ljava/nio/ByteBuffer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget v0, Lcom/dchoc/opengl/PNGDecoder;->smWidth:I

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v0, 0x0

    :goto_0
    sget v1, Lcom/dchoc/opengl/PNGDecoder;->smHeight:I

    if-ge v0, v1, :cond_0

    :try_start_0
    sget-object v1, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    invoke-static {v1, v2}, Lcom/dchoc/opengl/PNGDecoder;->unzip([BI)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    sget-object v1, Lcom/dchoc/opengl/PNGDecoder;->smUnzipScanline:[B

    const/4 v3, 0x1

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {p0, v1, v3, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PNGDecoder.decodeRGBA_8888 exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    return-void
.end method

.method public static getChunkTypeString()Ljava/lang/String;
    .locals 7

    sget-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    const-wide/32 v2, -0x1000000

    and-long/2addr v0, v2

    const/16 v2, 0x18

    ushr-long/2addr v0, v2

    long-to-int v0, v0

    int-to-char v0, v0

    sget-wide v1, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    const-wide/32 v3, 0xff0000

    and-long/2addr v1, v3

    const/16 v3, 0x10

    ushr-long/2addr v1, v3

    long-to-int v1, v1

    int-to-char v1, v1

    sget-wide v2, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    const-wide/32 v4, 0xff00

    and-long/2addr v2, v4

    const/16 v4, 0x8

    ushr-long/2addr v2, v4

    long-to-int v2, v2

    int-to-char v2, v2

    sget-wide v3, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    long-to-int v3, v3

    int-to-char v3, v3

    new-instance v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v4
.end method

.method public static getHeight()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/PNGDecoder;->smHeight:I

    return v0
.end method

.method public static getWidth()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/PNGDecoder;->smWidth:I

    return v0
.end method

.method private static readChunkCRC()V
    .locals 2

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readInt()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkCRC:J

    return-void
.end method

.method private static readChunkLengthAndType()V
    .locals 2

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readInt()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkLength:J

    sget-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkLength:J

    sput-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readInt()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/opengl/PNGDecoder;->smChunkType:J

    return-void
.end method

.method private static readInt()J
    .locals 5

    const-wide/16 v0, 0x0

    :try_start_0
    sget-object v2, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/dchoc/opengl/PNGDecoder;->readIntoByteArray([BI)I

    sget-object v2, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    const/4 v3, 0x0

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    sget-object v3, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    const/4 v4, 0x1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    const/4 v4, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/opengl/PNGDecoder;->sm4ByteBuffer:[B

    const/4 v4, 0x3

    aget-byte v0, v3, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    int-to-long v0, v0

    :goto_0
    return-wide v0

    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private static readIntoByteArray([BI)I
    .locals 6

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    if-lez p1, :cond_0

    :try_start_0
    sget-object v1, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v1, p0, v2, p1}, Ljava/io/InputStream;->read([BII)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_1
    add-int v1, v2, v0

    sub-int/2addr p1, v0

    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PNGDecoder.readIntoByteArray exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    return v2
.end method

.method public static setup(Ljava/io/InputStream;)V
    .locals 4

    sput-object p0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    :try_start_0
    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smSignatureBuffer:[B

    sget-object v1, Lcom/dchoc/opengl/PNGDecoder;->smSignatureBuffer:[B

    array-length v1, v1

    invoke-static {v0, v1}, Lcom/dchoc/opengl/PNGDecoder;->readIntoByteArray([BI)I

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/opengl/PNGDecoder;->smSignatureBuffer:[B

    array-length v1, v1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readChunkLengthAndType()V

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readInt()J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smWidth:I

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readInt()J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smHeight:I

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smBitDepth:I

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smColorType:I

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smCompressionMethod:I

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smFilterMethod:I

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    sput v0, Lcom/dchoc/opengl/PNGDecoder;->smInterlaceMethod:I

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readChunkCRC()V

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readChunkLengthAndType()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :catch_0
    move-exception v0

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PNGDecoder.setup exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private static unzip([BI)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x0

    move v2, v3

    move v1, v3

    :goto_0
    if-lez p1, :cond_4

    :try_start_0
    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/zip/Inflater;->inflate([BII)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    move v2, v0

    :goto_1
    if-nez v2, :cond_2

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-wide v4, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readChunkCRC()V

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->readChunkLengthAndType()V

    :cond_0
    const v0, 0x8000

    sget-wide v4, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    const-wide/32 v6, 0x8000

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    sget-wide v4, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    long-to-int v0, v4

    :cond_1
    sget-object v4, Lcom/dchoc/opengl/PNGDecoder;->smZipBuffer:[B

    invoke-static {v4, v0}, Lcom/dchoc/opengl/PNGDecoder;->readIntoByteArray([BI)I

    move-result v0

    sget-wide v4, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    int-to-long v6, v0

    sub-long/2addr v4, v6

    sput-wide v4, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    sget-object v0, Lcom/dchoc/opengl/PNGDecoder;->smInflater:Ljava/util/zip/Inflater;

    sget-object v4, Lcom/dchoc/opengl/PNGDecoder;->smZipBuffer:[B

    sget-object v5, Lcom/dchoc/opengl/PNGDecoder;->smZipBuffer:[B

    array-length v5, v5

    invoke-virtual {v0, v4, v3, v5}, Ljava/util/zip/Inflater;->setInput([BII)V

    :cond_2
    add-int/2addr v1, v2

    sub-int/2addr p1, v2

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PNGDecoder.unzip inflate error "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PNGDecoder.unzip inflate returned "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", offset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " length "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " smChunkDataBytesLeftToRead "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v3, Lcom/dchoc/opengl/PNGDecoder;->smChunkDataBytesLeftToRead:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v1

    :goto_2
    return v0

    :cond_4
    move v0, v1

    goto :goto_2
.end method
