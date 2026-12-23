.class public final Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;
.super Ljava/lang/Object;
.source "JsonStringEncoder.java"


# static fields
.field private static final HEX_BYTES:[B

.field private static final HEX_CHARS:[C

.field private static final INT_0:I = 0x30

.field private static final INT_BACKSLASH:I = 0x5c

.field private static final INT_U:I = 0x75

.field private static final SURR1_FIRST:I = 0xd800

.field private static final SURR1_LAST:I = 0xdbff

.field private static final SURR2_FIRST:I = 0xdc00

.field private static final SURR2_LAST:I = 0xdfff

.field protected static final _threadEncoder:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Ljava/lang/ref/SoftReference",
            "<",
            "Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field protected _byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

.field protected final _quoteBuffer:[C

.field protected _textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->copyHexChars()[C

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_CHARS:[C

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->copyHexBytes()[B

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_BYTES:[B

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_threadEncoder:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/16 v3, 0x30

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    const/4 v1, 0x0

    const/16 v2, 0x5c

    aput-char v2, v0, v1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    const/4 v1, 0x2

    aput-char v3, v0, v1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    const/4 v1, 0x3

    aput-char v3, v0, v1

    return-void
.end method

.method private _appendByteEscape(IILcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;I)I
    .locals 3

    const/16 v2, 0x30

    invoke-virtual {p3, p4}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->setCurrentSegmentLength(I)V

    const/16 v1, 0x5c

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    if-gez p2, :cond_1

    const/16 v1, 0x75

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    const/16 v1, 0xff

    if-le p1, v1, :cond_0

    shr-int/lit8 v0, p1, 0x8

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_BYTES:[B

    shr-int/lit8 v2, v0, 0x4

    aget-byte v1, v1, v2

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_BYTES:[B

    and-int/lit8 v2, v0, 0xf

    aget-byte v1, v1, v2

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    and-int/lit16 p1, p1, 0xff

    :goto_0
    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_BYTES:[B

    shr-int/lit8 v2, p1, 0x4

    aget-byte v1, v1, v2

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_BYTES:[B

    and-int/lit8 v2, p1, 0xf

    aget-byte v1, v1, v2

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    :goto_1
    invoke-virtual {p3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->getCurrentSegmentLength()I

    move-result v1

    return v1

    :cond_0
    invoke-virtual {p3, v2}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    invoke-virtual {p3, v2}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    goto :goto_0

    :cond_1
    int-to-byte v1, p2

    invoke-virtual {p3, v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    goto :goto_1
.end method

.method private _appendSingleEscape(I[C)I
    .locals 4

    const/4 v2, 0x1

    if-gez p1, :cond_0

    add-int/lit8 v1, p1, 0x1

    neg-int v0, v1

    const/16 v1, 0x75

    aput-char v1, p2, v2

    const/4 v1, 0x4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_CHARS:[C

    shr-int/lit8 v3, v0, 0x4

    aget-char v2, v2, v3

    aput-char v2, p2, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->HEX_CHARS:[C

    and-int/lit8 v3, v0, 0xf

    aget-char v2, v2, v3

    aput-char v2, p2, v1

    const/4 v1, 0x6

    :goto_0
    return v1

    :cond_0
    int-to-char v1, p1

    aput-char v1, p2, v2

    const/4 v1, 0x2

    goto :goto_0
.end method

.method private _convertSurrogate(II)I
    .locals 3

    const v2, 0xdc00

    if-lt p2, v2, :cond_0

    const v0, 0xdfff

    if-le p2, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Broken surrogate pair: first char 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", second 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; illegal combination"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/high16 v0, 0x10000

    const v1, 0xd800

    sub-int v1, p1, v1

    shl-int/lit8 v1, v1, 0xa

    add-int/2addr v0, v1

    sub-int v1, p2, v2

    add-int/2addr v0, v1

    return v0
.end method

.method private _throwIllegalSurrogate(I)V
    .locals 3

    const v0, 0x10ffff

    if-le p1, v0, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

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

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const v0, 0xd800

    if-lt p1, v0, :cond_2

    const v0, 0xdbff

    if-gt p1, v0, :cond_1

    new-instance v0, Ljava/lang/IllegalArgumentException;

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

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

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

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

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

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getInstance()Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;
    .locals 4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_threadEncoder:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/SoftReference;

    if-nez v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;-><init>()V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_threadEncoder:Ljava/lang/ThreadLocal;

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    return-object v0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;

    move-object v0, v2

    goto :goto_0
.end method


# virtual methods
.method public encodeAsUTF8(Ljava/lang/String;)[B
    .locals 10

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    const/4 v9, 0x0

    invoke-direct {v0, v9}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;-><init>(Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;)V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v7, 0x0

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->resetAndGetFirstSegment()[B

    move-result-object v5

    array-length v6, v5

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_f

    add-int/lit8 v3, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    move v4, v3

    :goto_1
    const/16 v9, 0x7f

    if-gt v1, v9, :cond_3

    if-lt v7, v6, :cond_1

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :cond_1
    add-int/lit8 v8, v7, 0x1

    int-to-byte v9, v1

    aput-byte v9, v5, v7

    if-lt v4, v2, :cond_2

    move v7, v8

    move v3, v4

    :goto_2
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    invoke-virtual {v9, v7}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->completeAndCoalesce(I)[B

    move-result-object v9

    return-object v9

    :cond_2
    add-int/lit8 v3, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    move v7, v8

    move v4, v3

    goto :goto_1

    :cond_3
    if-lt v7, v6, :cond_e

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_3
    const/16 v9, 0x800

    if-ge v1, v9, :cond_5

    add-int/lit8 v7, v8, 0x1

    shr-int/lit8 v9, v1, 0x6

    or-int/lit16 v9, v9, 0xc0

    int-to-byte v9, v9

    aput-byte v9, v5, v8

    move v3, v4

    :goto_4
    if-lt v7, v6, :cond_4

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :cond_4
    add-int/lit8 v8, v7, 0x1

    and-int/lit8 v9, v1, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v5, v7

    move v7, v8

    move v4, v3

    goto :goto_0

    :cond_5
    const v9, 0xd800

    if-lt v1, v9, :cond_6

    const v9, 0xdfff

    if-le v1, v9, :cond_8

    :cond_6
    add-int/lit8 v7, v8, 0x1

    shr-int/lit8 v9, v1, 0xc

    or-int/lit16 v9, v9, 0xe0

    int-to-byte v9, v9

    aput-byte v9, v5, v8

    if-lt v7, v6, :cond_7

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :cond_7
    add-int/lit8 v8, v7, 0x1

    shr-int/lit8 v9, v1, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v5, v7

    move v7, v8

    move v3, v4

    goto :goto_4

    :cond_8
    const v9, 0xdbff

    if-le v1, v9, :cond_9

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_9
    if-lt v4, v2, :cond_a

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_a
    add-int/lit8 v3, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-direct {p0, v1, v9}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_convertSurrogate(II)I

    move-result v1

    const v9, 0x10ffff

    if-le v1, v9, :cond_b

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_b
    add-int/lit8 v7, v8, 0x1

    shr-int/lit8 v9, v1, 0x12

    or-int/lit16 v9, v9, 0xf0

    int-to-byte v9, v9

    aput-byte v9, v5, v8

    if-lt v7, v6, :cond_c

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :cond_c
    add-int/lit8 v8, v7, 0x1

    shr-int/lit8 v9, v1, 0xc

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v5, v7

    if-lt v8, v6, :cond_d

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_5
    add-int/lit8 v8, v7, 0x1

    shr-int/lit8 v9, v1, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v5, v7

    move v7, v8

    goto/16 :goto_4

    :cond_d
    move v7, v8

    goto :goto_5

    :cond_e
    move v8, v7

    goto/16 :goto_3

    :cond_f
    move v3, v4

    goto/16 :goto_2
.end method

.method public quoteAsString(Ljava/lang/String;)[C
    .locals 17

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    if-nez v14, :cond_0

    new-instance v14, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    const/4 v15, 0x0

    invoke-direct {v14, v15}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;-><init>(Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;)V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    :cond_0
    invoke-virtual {v14}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v12

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->get7BitOutputEscapes()[I

    move-result-object v4

    array-length v3, v4

    const/4 v6, 0x0

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v10, 0x0

    :goto_0
    if-ge v6, v8, :cond_4

    :goto_1
    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ge v1, v3, :cond_2

    aget v15, v4, v1

    if-eqz v15, :cond_2

    add-int/lit8 v7, v6, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v15

    aget v2, v4, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v15}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_appendSingleEscape(I[C)I

    move-result v9

    add-int v15, v10, v9

    array-length v0, v12

    move/from16 v16, v0

    move/from16 v0, v16

    if-le v15, v0, :cond_6

    array-length v15, v12

    sub-int v5, v15, v10

    if-lez v5, :cond_1

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    const/16 v16, 0x0

    move/from16 v0, v16

    invoke-static {v15, v0, v12, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    invoke-virtual {v14}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v12

    sub-int v13, v9, v5

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    invoke-static {v15, v5, v12, v10, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v10, v13

    :goto_2
    move v6, v7

    goto :goto_0

    :cond_2
    array-length v15, v12

    if-lt v10, v15, :cond_3

    invoke-virtual {v14}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v12

    const/4 v10, 0x0

    :cond_3
    add-int/lit8 v11, v10, 0x1

    aput-char v1, v12, v10

    add-int/lit8 v6, v6, 0x1

    if-lt v6, v8, :cond_5

    move v10, v11

    :cond_4
    invoke-virtual {v14, v10}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v14}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsArray()[C

    move-result-object v15

    return-object v15

    :cond_5
    move v10, v11

    goto :goto_1

    :cond_6
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_quoteBuffer:[C

    const/16 v16, 0x0

    move/from16 v0, v16

    invoke-static {v15, v0, v12, v10, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v10, v9

    goto :goto_2
.end method

.method public quoteAsUTF8(Ljava/lang/String;)[B
    .locals 12

    const/16 v11, 0x7f

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;-><init>(Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;)V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    :cond_0
    const/4 v5, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v8, 0x0

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->resetAndGetFirstSegment()[B

    move-result-object v7

    :goto_0
    if-ge v5, v4, :cond_5

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->get7BitOutputEscapes()[I

    move-result-object v2

    :goto_1
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-gt v1, v11, :cond_1

    aget v10, v2, v1

    if-eqz v10, :cond_3

    :cond_1
    array-length v10, v7

    if-lt v8, v10, :cond_2

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :cond_2
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-gt v1, v11, :cond_7

    aget v3, v2, v1

    invoke-direct {p0, v1, v3, v0, v8}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_appendByteEscape(IILcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;I)I

    move-result v8

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->getCurrentSegment()[B

    move-result-object v7

    move v5, v6

    goto :goto_0

    :cond_3
    array-length v10, v7

    if-lt v8, v10, :cond_4

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :cond_4
    add-int/lit8 v9, v8, 0x1

    int-to-byte v10, v1

    aput-byte v10, v7, v8

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v4, :cond_6

    move v8, v9

    :cond_5
    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_byteBuilder:Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    invoke-virtual {v10, v8}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->completeAndCoalesce(I)[B

    move-result-object v10

    return-object v10

    :cond_6
    move v8, v9

    goto :goto_1

    :cond_7
    const/16 v10, 0x7ff

    if-gt v1, v10, :cond_9

    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0x6

    or-int/lit16 v10, v10, 0xc0

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    and-int/lit8 v10, v1, 0x3f

    or-int/lit16 v1, v10, 0x80

    move v8, v9

    move v5, v6

    :goto_2
    array-length v10, v7

    if-lt v8, v10, :cond_8

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :cond_8
    add-int/lit8 v9, v8, 0x1

    int-to-byte v10, v1

    aput-byte v10, v7, v8

    move v8, v9

    goto :goto_0

    :cond_9
    const v10, 0xd800

    if-lt v1, v10, :cond_a

    const v10, 0xdfff

    if-le v1, v10, :cond_b

    :cond_a
    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0xc

    or-int/lit16 v10, v10, 0xe0

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    array-length v10, v7

    if-lt v9, v10, :cond_11

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :goto_3
    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0x6

    and-int/lit8 v10, v10, 0x3f

    or-int/lit16 v10, v10, 0x80

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    and-int/lit8 v10, v1, 0x3f

    or-int/lit16 v1, v10, 0x80

    move v8, v9

    move v5, v6

    goto :goto_2

    :cond_b
    const v10, 0xdbff

    if-le v1, v10, :cond_c

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_c
    if-lt v6, v4, :cond_d

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_d
    add-int/lit8 v5, v6, 0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-direct {p0, v1, v10}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_convertSurrogate(II)I

    move-result v1

    const v10, 0x10ffff

    if-le v1, v10, :cond_e

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/io/JsonStringEncoder;->_throwIllegalSurrogate(I)V

    :cond_e
    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0x12

    or-int/lit16 v10, v10, 0xf0

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    array-length v10, v7

    if-lt v9, v10, :cond_10

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :goto_4
    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0xc

    and-int/lit8 v10, v10, 0x3f

    or-int/lit16 v10, v10, 0x80

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    array-length v10, v7

    if-lt v9, v10, :cond_f

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->finishCurrentSegment()[B

    move-result-object v7

    const/4 v8, 0x0

    :goto_5
    add-int/lit8 v9, v8, 0x1

    shr-int/lit8 v10, v1, 0x6

    and-int/lit8 v10, v10, 0x3f

    or-int/lit16 v10, v10, 0x80

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    and-int/lit8 v10, v1, 0x3f

    or-int/lit16 v1, v10, 0x80

    move v8, v9

    goto/16 :goto_2

    :cond_f
    move v8, v9

    goto :goto_5

    :cond_10
    move v8, v9

    goto :goto_4

    :cond_11
    move v8, v9

    goto :goto_3
.end method
