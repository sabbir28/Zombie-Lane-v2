.class public final Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;
.super Ljava/io/Writer;
.source "UTF8Writer.java"


# static fields
.field static final SURR1_FIRST:I = 0xd800

.field static final SURR1_LAST:I = 0xdbff

.field static final SURR2_FIRST:I = 0xdc00

.field static final SURR2_LAST:I = 0xdfff


# instance fields
.field protected final _context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

.field _out:Ljava/io/OutputStream;

.field _outBuffer:[B

.field final _outBufferEnd:I

.field _outPtr:I

.field _surrogate:I


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/OutputStream;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->allocWriteEncodingBuffer()[B

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    array-length v0, v0

    add-int/lit8 v0, v0, -0x4

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBufferEnd:I

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    return-void
.end method

.method private convertSurrogate(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v3, 0xdc00

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lt p1, v3, :cond_0

    const v1, 0xdfff

    if-le p1, v1, :cond_1

    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Broken surrogate pair: first char 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", second 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; illegal combination"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    const/high16 v1, 0x10000

    const v2, 0xd800

    sub-int v2, v0, v2

    shl-int/lit8 v2, v2, 0xa

    add-int/2addr v1, v2

    sub-int v2, p1, v3

    add-int/2addr v1, v2

    return v1
.end method

.method private throwIllegal(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x10ffff

    if-le p1, v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal character point (0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") to output; max is 0x10FFFF as per RFC 4627"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const v0, 0xd800

    if-lt p1, v0, :cond_2

    const v0, 0xdbff

    if-gt p1, v0, :cond_1

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unmatched first part of surrogate pair (0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unmatched second part of surrogate pair (0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal character point (0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") to output"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public append(C)Ljava/io/Writer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(I)V

    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->append(C)Ljava/io/Writer;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v7, 0x0

    const/4 v6, 0x0

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    if-eqz v3, :cond_2

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    if-lez v3, :cond_0

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    if-eqz v0, :cond_1

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v3, v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->releaseWriteEncodingBuffer([B)V

    :cond_1
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lez v1, :cond_2

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_2
    return-void
.end method

.method public flush()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    :cond_1
    return-void
.end method

.method public write(I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lez v2, :cond_2

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->convertSurrogate(I)I

    move-result p1

    :cond_0
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBufferEnd:I

    if-lt v2, v3, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    :cond_1
    const/16 v2, 0x80

    if-ge p1, v2, :cond_4

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    int-to-byte v4, p1

    aput-byte v4, v2, v3

    :goto_0
    return-void

    :cond_2
    const v2, 0xd800

    if-lt p1, v2, :cond_0

    const v2, 0xdfff

    if-gt p1, v2, :cond_0

    const v2, 0xdbff

    if-le p1, v2, :cond_3

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_3
    iput p1, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    goto :goto_0

    :cond_4
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    const/16 v2, 0x800

    if-ge p1, v2, :cond_5

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v1, v0, 0x1

    shr-int/lit8 v3, p1, 0x6

    or-int/lit16 v3, v3, 0xc0

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v0, v1, 0x1

    and-int/lit8 v3, p1, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    :goto_1
    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    goto :goto_0

    :cond_5
    const v2, 0xffff

    if-gt p1, v2, :cond_6

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v1, v0, 0x1

    shr-int/lit8 v3, p1, 0xc

    or-int/lit16 v3, v3, 0xe0

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v0, v1, 0x1

    shr-int/lit8 v3, p1, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v1, v0, 0x1

    and-int/lit8 v3, p1, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    move v0, v1

    goto :goto_1

    :cond_6
    const v2, 0x10ffff

    if-le p1, v2, :cond_7

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_7
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v1, v0, 0x1

    shr-int/lit8 v3, p1, 0x12

    or-int/lit16 v3, v3, 0xf0

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v0, v1, 0x1

    shr-int/lit8 v3, p1, 0xc

    and-int/lit8 v3, v3, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v1, v0, 0x1

    shr-int/lit8 v3, p1, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    add-int/lit8 v0, v1, 0x1

    and-int/lit8 v3, p1, 0x3f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    goto :goto_1
.end method

.method public write(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v11, 0x80

    const/4 v9, 0x2

    if-ge p3, v9, :cond_1

    const/4 v9, 0x1

    if-ne p3, v9, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-virtual {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v9, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lez v9, :cond_2

    add-int/lit8 v3, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 p3, p3, -0x1

    invoke-direct {p0, v8}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->convertSurrogate(I)I

    move-result v9

    invoke-virtual {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(I)V

    move p2, v3

    :cond_2
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBufferEnd:I

    add-int/2addr p3, p2

    move v3, p2

    :goto_1
    if-ge v3, p3, :cond_e

    if-lt v6, v5, :cond_3

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    const/4 v10, 0x0

    invoke-virtual {v9, v4, v10, v6}, Ljava/io/OutputStream;->write([BII)V

    const/4 v6, 0x0

    :cond_3
    add-int/lit8 p2, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ge v0, v11, :cond_d

    add-int/lit8 v7, v6, 0x1

    int-to-byte v9, v0

    aput-byte v9, v4, v6

    sub-int v1, p3, p2

    sub-int v2, v5, v7

    if-le v1, v2, :cond_4

    move v1, v2

    :cond_4
    add-int/2addr v1, p2

    move v3, p2

    :goto_2
    if-lt v3, v1, :cond_5

    move v6, v7

    goto :goto_1

    :cond_5
    add-int/lit8 p2, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-lt v0, v11, :cond_6

    move v3, p2

    :goto_3
    const/16 v9, 0x800

    if-ge v0, v9, :cond_7

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x6

    or-int/lit16 v9, v9, 0xc0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    move v6, v7

    move p2, v3

    :goto_4
    move v3, p2

    goto :goto_1

    :cond_6
    add-int/lit8 v6, v7, 0x1

    int-to-byte v9, v0

    aput-byte v9, v4, v7

    move v7, v6

    move v3, p2

    goto :goto_2

    :cond_7
    const v9, 0xd800

    if-lt v0, v9, :cond_8

    const v9, 0xdfff

    if-le v0, v9, :cond_9

    :cond_8
    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0xc

    or-int/lit16 v9, v9, 0xe0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v9, v0, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    add-int/lit8 v6, v7, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    goto :goto_1

    :cond_9
    const v9, 0xdbff

    if-le v0, v9, :cond_a

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_a
    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lt v3, p3, :cond_b

    move v6, v7

    move p2, v3

    :goto_5
    iput v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    goto/16 :goto_0

    :cond_b
    add-int/lit8 p2, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-direct {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->convertSurrogate(I)I

    move-result v0

    const v9, 0x10ffff

    if-le v0, v9, :cond_c

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_c
    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x12

    or-int/lit16 v9, v9, 0xf0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v9, v0, 0xc

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    move v6, v7

    goto/16 :goto_4

    :cond_d
    move v7, v6

    move v3, p2

    goto/16 :goto_3

    :cond_e
    move p2, v3

    goto :goto_5
.end method

.method public write([C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v11, 0x80

    const/4 v9, 0x2

    if-ge p3, v9, :cond_1

    const/4 v9, 0x1

    if-ne p3, v9, :cond_0

    aget-char v9, p1, p2

    invoke-virtual {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v9, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lez v9, :cond_2

    add-int/lit8 v3, p2, 0x1

    aget-char v8, p1, p2

    add-int/lit8 p3, p3, -0x1

    invoke-direct {p0, v8}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->convertSurrogate(I)I

    move-result v9

    invoke-virtual {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->write(I)V

    move p2, v3

    :cond_2
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outBufferEnd:I

    add-int/2addr p3, p2

    move v3, p2

    :goto_1
    if-ge v3, p3, :cond_e

    if-lt v6, v5, :cond_3

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_out:Ljava/io/OutputStream;

    const/4 v10, 0x0

    invoke-virtual {v9, v4, v10, v6}, Ljava/io/OutputStream;->write([BII)V

    const/4 v6, 0x0

    :cond_3
    add-int/lit8 p2, v3, 0x1

    aget-char v0, p1, v3

    if-ge v0, v11, :cond_d

    add-int/lit8 v7, v6, 0x1

    int-to-byte v9, v0

    aput-byte v9, v4, v6

    sub-int v1, p3, p2

    sub-int v2, v5, v7

    if-le v1, v2, :cond_4

    move v1, v2

    :cond_4
    add-int/2addr v1, p2

    move v3, p2

    :goto_2
    if-lt v3, v1, :cond_5

    move v6, v7

    goto :goto_1

    :cond_5
    add-int/lit8 p2, v3, 0x1

    aget-char v0, p1, v3

    if-lt v0, v11, :cond_6

    move v3, p2

    :goto_3
    const/16 v9, 0x800

    if-ge v0, v9, :cond_7

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x6

    or-int/lit16 v9, v9, 0xc0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    move v6, v7

    move p2, v3

    :goto_4
    move v3, p2

    goto :goto_1

    :cond_6
    add-int/lit8 v6, v7, 0x1

    int-to-byte v9, v0

    aput-byte v9, v4, v7

    move v7, v6

    move v3, p2

    goto :goto_2

    :cond_7
    const v9, 0xd800

    if-lt v0, v9, :cond_8

    const v9, 0xdfff

    if-le v0, v9, :cond_9

    :cond_8
    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0xc

    or-int/lit16 v9, v9, 0xe0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v9, v0, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    add-int/lit8 v6, v7, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    goto :goto_1

    :cond_9
    const v9, 0xdbff

    if-le v0, v9, :cond_a

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_a
    iput v0, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_surrogate:I

    if-lt v3, p3, :cond_b

    move v6, v7

    move p2, v3

    :goto_5
    iput v6, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    goto/16 :goto_0

    :cond_b
    add-int/lit8 p2, v3, 0x1

    aget-char v9, p1, v3

    invoke-direct {p0, v9}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->convertSurrogate(I)I

    move-result v0

    const v9, 0x10ffff

    if-le v0, v9, :cond_c

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->_outPtr:I

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;->throwIllegal(I)V

    :cond_c
    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x12

    or-int/lit16 v9, v9, 0xf0

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v9, v0, 0xc

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v9, v0, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v7

    add-int/lit8 v7, v6, 0x1

    and-int/lit8 v9, v0, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    move v6, v7

    goto/16 :goto_4

    :cond_d
    move v7, v6

    move v3, p2

    goto/16 :goto_3

    :cond_e
    move p2, v3

    goto :goto_5
.end method
