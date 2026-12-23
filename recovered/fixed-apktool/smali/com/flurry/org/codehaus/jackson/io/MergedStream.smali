.class public final Lcom/flurry/org/codehaus/jackson/io/MergedStream;
.super Ljava/io/InputStream;
.source "MergedStream.java"


# instance fields
.field _buffer:[B

.field protected final _context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

.field final _end:I

.field final _in:Ljava/io/InputStream;

.field _ptr:I


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;[BII)V
    .locals 0

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    iput p4, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    iput p5, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    return-void
.end method

.method private freeMergedBuffer()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_context:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->releaseReadIOBuffer([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    sub-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->freeMergedBuffer()V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public mark(I)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    :cond_0
    return-void
.end method

.method public markSupported()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    if-lt v1, v2, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->freeMergedBuffer()V

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v0

    goto :goto_0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->read([BII)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    sub-int v0, v1, v2

    if-le p3, v0, :cond_0

    move p3, v0

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    add-int/2addr v1, p3

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    if-lt v1, v2, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->freeMergedBuffer()V

    :cond_1
    move v1, p3

    :goto_0
    return v1

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    goto :goto_0
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    :cond_0
    return-void
.end method

.method public skip(J)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v1, 0x0

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_buffer:[B

    if-eqz v3, :cond_1

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_end:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    sub-int v0, v3, v4

    int-to-long v3, v0

    cmp-long v3, v3, p1

    if-lez v3, :cond_0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    long-to-int v4, p1

    add-int/2addr v3, v4

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_ptr:I

    move-wide v3, p1

    :goto_0
    return-wide v3

    :cond_0
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->freeMergedBuffer()V

    int-to-long v3, v0

    add-long/2addr v1, v3

    int-to-long v3, v0

    sub-long/2addr p1, v3

    :cond_1
    const-wide/16 v3, 0x0

    cmp-long v3, p1, v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/io/MergedStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v3, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    add-long/2addr v1, v3

    :cond_2
    move-wide v3, v1

    goto :goto_0
.end method
