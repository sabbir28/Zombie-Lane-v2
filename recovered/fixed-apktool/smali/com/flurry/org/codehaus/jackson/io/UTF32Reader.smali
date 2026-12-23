.class public final Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;
.super Lcom/flurry/org/codehaus/jackson/io/BaseReader;
.source "UTF32Reader.java"


# instance fields
.field final mBigEndian:Z

.field mByteCount:I

.field mCharCount:I

.field mSurrogate:C


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;[BIIZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct/range {p0 .. p5}, Lcom/flurry/org/codehaus/jackson/io/BaseReader;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;[BII)V

    iput-char v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mSurrogate:C

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mCharCount:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mByteCount:I

    iput-boolean p6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mBigEndian:Z

    return-void
.end method

.method private loadMore(I)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v8, 0x4

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mByteCount:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    sub-int/2addr v5, p1

    add-int/2addr v4, v5

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mByteCount:I

    if-lez p1, :cond_4

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    if-lez v4, :cond_1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    add-int/2addr v6, v1

    aget-byte v5, v5, v6

    aput-byte v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    :cond_1
    iput p1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    :goto_1
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    if-ge v2, v8, :cond_7

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_in:Ljava/io/InputStream;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    array-length v6, v6

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    sub-int/2addr v6, v7

    invoke-virtual {v2, v4, v5, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ge v0, v3, :cond_3

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->freeBuffers()V

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    invoke-direct {p0, v2, v8}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->reportUnexpectedEOF(II)V

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->reportStrangeStream()V

    :cond_3
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    goto :goto_1

    :cond_4
    iput v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_in:Ljava/io/InputStream;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-ge v0, v3, :cond_6

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    if-gez v0, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->freeBuffers()V

    :goto_2
    return v2

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->reportStrangeStream()V

    :cond_6
    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    goto :goto_1

    :cond_7
    move v2, v3

    goto :goto_2
.end method

.method private reportInvalid(IILjava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mByteCount:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    add-int/2addr v2, v3

    add-int/lit8 v0, v2, -0x1

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mCharCount:I

    add-int v1, v2, p2

    new-instance v2, Ljava/io/CharConversionException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid UTF-32 character 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " at char #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", byte #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private reportUnexpectedEOF(II)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mByteCount:I

    add-int v0, v2, p1

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mCharCount:I

    new-instance v2, Ljava/io/CharConversionException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected EOF in the middle of a 4-byte UTF-32 char: got "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", needed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", at char #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", byte #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public bridge synthetic close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/io/BaseReader;->close()V

    return-void
.end method

.method public bridge synthetic read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/io/BaseReader;->read()I

    move-result v0

    return v0
.end method

.method public read([CII)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v8, 0x10ffff

    const/4 v5, -0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    if-nez v6, :cond_1

    :cond_0
    :goto_0
    return v5

    :cond_1
    const/4 v6, 0x1

    if-ge p3, v6, :cond_2

    move v5, p3

    goto :goto_0

    :cond_2
    if-ltz p2, :cond_3

    add-int v6, p2, p3

    array-length v7, p1

    if-le v6, v7, :cond_4

    :cond_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->reportBounds([CII)V

    :cond_4
    add-int/2addr p3, p2

    move v2, p2

    iget-char v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mSurrogate:C

    if-eqz v6, :cond_7

    add-int/lit8 v3, v2, 0x1

    iget-char v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mSurrogate:C

    aput-char v5, p1, v2

    const/4 v5, 0x0

    iput-char v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mSurrogate:C

    :cond_5
    :goto_1
    if-ge v3, p3, :cond_c

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    iget-boolean v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mBigEndian:Z

    if-eqz v5, :cond_9

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    aget-byte v5, v5, v4

    shl-int/lit8 v5, v5, 0x18

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x1

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v5, v6

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x2

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x3

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    or-int v0, v5, v6

    :goto_2
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    add-int/lit8 v5, v5, 0x4

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    const v5, 0xffff

    if-le v0, v5, :cond_a

    if-le v0, v8, :cond_6

    sub-int v5, v3, p2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "(above "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v0, v5, v6}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->reportInvalid(IILjava/lang/String;)V

    :cond_6
    const/high16 v5, 0x10000

    sub-int/2addr v0, v5

    add-int/lit8 v2, v3, 0x1

    const v5, 0xd800

    shr-int/lit8 v6, v0, 0xa

    add-int/2addr v5, v6

    int-to-char v5, v5

    aput-char v5, p1, v3

    const v5, 0xdc00

    and-int/lit16 v6, v0, 0x3ff

    or-int v0, v5, v6

    if-lt v2, p3, :cond_b

    int-to-char v5, v0

    iput-char v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mSurrogate:C

    :goto_3
    sub-int p3, v2, p2

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mCharCount:I

    add-int/2addr v5, p3

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->mCharCount:I

    move v5, p3

    goto/16 :goto_0

    :cond_7
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    sub-int v1, v6, v7

    const/4 v6, 0x4

    if-ge v1, v6, :cond_8

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->loadMore(I)Z

    move-result v6

    if-eqz v6, :cond_0

    :cond_8
    move v3, v2

    goto/16 :goto_1

    :cond_9
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0xff

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x1

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x2

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v5, v6

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_buffer:[B

    add-int/lit8 v7, v4, 0x3

    aget-byte v6, v6, v7

    shl-int/lit8 v6, v6, 0x18

    or-int v0, v5, v6

    goto/16 :goto_2

    :cond_a
    move v2, v3

    :cond_b
    add-int/lit8 v3, v2, 0x1

    int-to-char v5, v0

    aput-char v5, p1, v2

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_ptr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF32Reader;->_length:I

    if-lt v5, v6, :cond_5

    move v2, v3

    goto :goto_3

    :cond_c
    move v2, v3

    goto :goto_3
.end method
