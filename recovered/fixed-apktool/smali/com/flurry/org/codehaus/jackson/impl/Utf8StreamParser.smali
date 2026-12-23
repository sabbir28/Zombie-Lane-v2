.class public final Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;
.super Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;
.source "Utf8StreamParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;
    }
.end annotation


# static fields
.field static final BYTE_LF:B = 0xat

.field private static final sInputCodesLatin1:[I

.field private static final sInputCodesUtf8:[I


# instance fields
.field protected _bufferRecyclable:Z

.field protected _inputBuffer:[B

.field protected _inputStream:Ljava/io/InputStream;

.field protected _objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

.field private _quad1:I

.field protected _quadBuffer:[I

.field protected final _symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

.field protected _tokenIncomplete:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeUtf8()[I

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesUtf8:[I

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeLatin1()[I

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesLatin1:[I

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;ILjava/io/InputStream;Lcom/flurry/org/codehaus/jackson/ObjectCodec;Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;[BIIZ)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;I)V

    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    iput-object p6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iput p7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iput p8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iput-boolean p9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_bufferRecyclable:Z

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->CANONICALIZE_FIELD_NAMES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {v0, p2}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->enabledIn(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInternal()V

    :cond_0
    return-void
.end method

.method private final _decodeUtf8_2(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    const/16 v2, 0x80

    if-eq v1, v2, :cond_1

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    and-int/lit8 v1, p1, 0x1f

    shl-int/lit8 v1, v1, 0x6

    and-int/lit8 v2, v0, 0x3f

    or-int/2addr v1, v2

    return v1
.end method

.method private final _decodeUtf8_3(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v5, 0x80

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    and-int/lit8 p1, p1, 0xf

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v2, v3

    and-int/lit16 v2, v1, 0xc0

    if-eq v2, v5, :cond_1

    and-int/lit16 v2, v1, 0xff

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    shl-int/lit8 v2, p1, 0x6

    and-int/lit8 v3, v1, 0x3f

    or-int v0, v2, v3

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v2, v3

    and-int/lit16 v2, v1, 0xc0

    if-eq v2, v5, :cond_3

    and-int/lit16 v2, v1, 0xff

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_3
    shl-int/lit8 v2, v0, 0x6

    and-int/lit8 v3, v1, 0x3f

    or-int v0, v2, v3

    return v0
.end method

.method private final _decodeUtf8_3fast(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v5, 0x80

    and-int/lit8 p1, p1, 0xf

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v2, v3

    and-int/lit16 v2, v1, 0xc0

    if-eq v2, v5, :cond_0

    and-int/lit16 v2, v1, 0xff

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_0
    shl-int/lit8 v2, p1, 0x6

    and-int/lit8 v3, v1, 0x3f

    or-int v0, v2, v3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v2, v3

    and-int/lit16 v2, v1, 0xc0

    if-eq v2, v5, :cond_1

    and-int/lit16 v2, v1, 0xff

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    shl-int/lit8 v2, v0, 0x6

    and-int/lit8 v3, v1, 0x3f

    or-int v0, v2, v3

    return v0
.end method

.method private final _decodeUtf8_4(I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x80

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_1

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    and-int/lit8 v1, p1, 0x7

    shl-int/lit8 v1, v1, 0x6

    and-int/lit8 v2, v0, 0x3f

    or-int p1, v1, v2

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_3

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_3
    shl-int/lit8 v1, p1, 0x6

    and-int/lit8 v2, v0, 0x3f

    or-int p1, v1, v2

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_4
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_5

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_5
    shl-int/lit8 v1, p1, 0x6

    and-int/lit8 v2, v0, 0x3f

    or-int/2addr v1, v2

    const/high16 v2, 0x10000

    sub-int/2addr v1, v2

    return v1
.end method

.method private final _finishString2([CI)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesUtf8:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    :goto_0
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v5, v7, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :cond_0
    array-length v7, p1

    if-lt p2, v7, :cond_1

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_1
    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    array-length v8, p1

    sub-int/2addr v8, p2

    add-int/2addr v8, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v6, v5

    move v4, p2

    :goto_1
    if-ge v6, v3, :cond_3

    add-int/lit8 v5, v6, 0x1

    aget-byte v7, v2, v6

    and-int/lit16 v0, v7, 0xff

    aget v7, v1, v0

    if-eqz v7, :cond_2

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    const/16 v7, 0x22

    if-ne v0, v7, :cond_4

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v7, v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_2
    add-int/lit8 p2, v4, 0x1

    int-to-char v7, v0

    aput-char v7, p1, v4

    move v6, v5

    move v4, p2

    goto :goto_1

    :cond_3
    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    move p2, v4

    goto :goto_0

    :cond_4
    aget v7, v1, v0

    packed-switch v7, :pswitch_data_0

    const/16 v7, 0x20

    if-ge v0, v7, :cond_8

    const-string/jumbo v7, "string value"

    invoke-virtual {p0, v0, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    move p2, v4

    :goto_2
    array-length v7, p1

    if-lt p2, v7, :cond_5

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_5
    add-int/lit8 v4, p2, 0x1

    int-to-char v7, v0

    aput-char v7, p1, p2

    move p2, v4

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeEscaped()C

    move-result v0

    move p2, v4

    goto :goto_2

    :pswitch_1
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_2(I)I

    move-result v0

    move p2, v4

    goto :goto_2

    :pswitch_2
    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int/2addr v7, v8

    const/4 v8, 0x2

    if-lt v7, v8, :cond_6

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_3fast(I)I

    move-result v0

    move p2, v4

    goto :goto_2

    :cond_6
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_3(I)I

    move-result v0

    move p2, v4

    goto :goto_2

    :pswitch_3
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_4(I)I

    move-result v0

    add-int/lit8 p2, v4, 0x1

    const v7, 0xd800

    shr-int/lit8 v8, v0, 0xa

    or-int/2addr v7, v8

    int-to-char v7, v7

    aput-char v7, p1, v4

    array-length v7, p1

    if-lt p2, v7, :cond_7

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_7
    const v7, 0xdc00

    and-int/lit16 v8, v0, 0x3ff

    or-int v0, v7, v8

    goto :goto_2

    :cond_8
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidChar(I)V

    move p2, v4

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private final _isNextTokenNameNo(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parseFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/sym/Name;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->setCurrentName(Ljava/lang/String;)V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result p1

    const/16 v2, 0x3a

    if-eq p1, v2, :cond_0

    const-string/jumbo v2, "was expecting a colon to separate field name and value"

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result p1

    const/16 v2, 0x22

    if-ne p1, v2, :cond_1

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    :goto_0
    return-void

    :cond_1
    sparse-switch p1, :sswitch_data_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_0
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_2
    const-string v2, "expected a value"

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :sswitch_3
    const-string/jumbo v2, "true"

    invoke-virtual {p0, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_4
    const-string v2, "false"

    invoke-virtual {p0, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_5
    const-string v2, "null"

    invoke-virtual {p0, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_6
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x2d -> :sswitch_6
        0x30 -> :sswitch_6
        0x31 -> :sswitch_6
        0x32 -> :sswitch_6
        0x33 -> :sswitch_6
        0x34 -> :sswitch_6
        0x35 -> :sswitch_6
        0x36 -> :sswitch_6
        0x37 -> :sswitch_6
        0x38 -> :sswitch_6
        0x39 -> :sswitch_6
        0x5b -> :sswitch_0
        0x5d -> :sswitch_2
        0x66 -> :sswitch_4
        0x6e -> :sswitch_5
        0x74 -> :sswitch_3
        0x7b -> :sswitch_1
        0x7d -> :sswitch_2
    .end sparse-switch
.end method

.method private final _isNextTokenNameYes()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x1

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-ge v1, v2, :cond_5

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    const/16 v2, 0x3a

    if-ne v1, v2, :cond_5

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    :goto_0
    return-void

    :cond_0
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_1
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_2

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_2
    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x20

    if-le v0, v1, :cond_3

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_4

    :cond_3
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result v0

    :cond_4
    :goto_1
    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipColon()I

    move-result v0

    goto :goto_1

    :sswitch_0
    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_2
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_3
    const-string v1, "expected a value"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :sswitch_4
    const-string/jumbo v1, "true"

    invoke-virtual {p0, v1, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_5
    const-string v1, "false"

    invoke-virtual {p0, v1, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_6
    const-string v1, "null"

    invoke-virtual {p0, v1, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_7
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x22 -> :sswitch_0
        0x2d -> :sswitch_7
        0x30 -> :sswitch_7
        0x31 -> :sswitch_7
        0x32 -> :sswitch_7
        0x33 -> :sswitch_7
        0x34 -> :sswitch_7
        0x35 -> :sswitch_7
        0x36 -> :sswitch_7
        0x37 -> :sswitch_7
        0x38 -> :sswitch_7
        0x39 -> :sswitch_7
        0x5b -> :sswitch_1
        0x5d -> :sswitch_3
        0x66 -> :sswitch_5
        0x6e -> :sswitch_6
        0x74 -> :sswitch_4
        0x7b -> :sswitch_2
        0x7d -> :sswitch_3
    .end sparse-switch
.end method

.method private final _nextAfterName()Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 4

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object v0

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0
.end method

.method private final _nextTokenNotInObject(I)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v1, 0x1

    const/16 v0, 0x22

    if-ne p1, v0, :cond_0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    :goto_0
    return-object v0

    :cond_0
    sparse-switch p1, :sswitch_data_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_2
    const-string v0, "expected a value"

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :sswitch_3
    const-string/jumbo v0, "true"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_4
    const-string v0, "false"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_5
    const-string v0, "null"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :sswitch_6
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2d -> :sswitch_6
        0x30 -> :sswitch_6
        0x31 -> :sswitch_6
        0x32 -> :sswitch_6
        0x33 -> :sswitch_6
        0x34 -> :sswitch_6
        0x35 -> :sswitch_6
        0x36 -> :sswitch_6
        0x37 -> :sswitch_6
        0x38 -> :sswitch_6
        0x39 -> :sswitch_6
        0x5b -> :sswitch_0
        0x5d -> :sswitch_2
        0x66 -> :sswitch_4
        0x6e -> :sswitch_5
        0x74 -> :sswitch_3
        0x7b -> :sswitch_1
        0x7d -> :sswitch_2
    .end sparse-switch
.end method

.method private final _parseFloatText([CIIZI)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v8, 0x39

    const/16 v7, 0x30

    const/4 v2, 0x0

    const/4 v0, 0x0

    const/16 v4, 0x2e

    if-ne p3, v4, :cond_1

    add-int/lit8 v3, p2, 0x1

    int-to-char v4, p3

    aput-char v4, p1, p2

    move p2, v3

    :goto_0
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_b

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v4

    if-nez v4, :cond_b

    const/4 v0, 0x1

    :cond_0
    if-nez v2, :cond_1

    const-string v4, "Decimal point not followed by a digit"

    invoke-virtual {p0, p3, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    const/16 v4, 0x65

    if-eq p3, v4, :cond_2

    const/16 v4, 0x45

    if-ne p3, v4, :cond_9

    :cond_2
    array-length v4, p1

    if-lt p2, v4, :cond_3

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_3
    add-int/lit8 v3, p2, 0x1

    int-to-char v4, p3

    aput-char v4, p1, p2

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_4
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 p3, v4, 0xff

    const/16 v4, 0x2d

    if-eq p3, v4, :cond_5

    const/16 v4, 0x2b

    if-ne p3, v4, :cond_f

    :cond_5
    array-length v4, p1

    if-lt v3, v4, :cond_e

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :goto_1
    add-int/lit8 v3, p2, 0x1

    int-to-char v4, p3

    aput-char v4, p1, p2

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_6
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 p3, v4, 0xff

    move p2, v3

    :goto_2
    if-gt p3, v8, :cond_8

    if-lt p3, v7, :cond_8

    add-int/lit8 v1, v1, 0x1

    array-length v4, p1

    if-lt p2, v4, :cond_7

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_7
    add-int/lit8 v3, p2, 0x1

    int-to-char v4, p3

    aput-char v4, p1, p2

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_d

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v4

    if-nez v4, :cond_d

    const/4 v0, 0x1

    move p2, v3

    :cond_8
    if-nez v1, :cond_9

    const-string v4, "Exponent indicator not followed by a digit"

    invoke-virtual {p0, p3, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_9
    if-nez v0, :cond_a

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :cond_a
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v4, p2}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {p0, p4, p5, v2, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetFloat(ZIII)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v4

    return-object v4

    :cond_b
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 p3, v4, 0xff

    if-lt p3, v7, :cond_0

    if-gt p3, v8, :cond_0

    add-int/lit8 v2, v2, 0x1

    array-length v4, p1

    if-lt p2, v4, :cond_c

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_c
    add-int/lit8 v3, p2, 0x1

    int-to-char v4, p3

    aput-char v4, p1, p2

    move p2, v3

    goto/16 :goto_0

    :cond_d
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 p3, v4, 0xff

    move p2, v3

    goto :goto_2

    :cond_e
    move p2, v3

    goto/16 :goto_1

    :cond_f
    move p2, v3

    goto :goto_2
.end method

.method private final _parserNumber2([CIZI)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    :goto_0
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0, p2}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {p0, p3, p4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetInt(ZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v3, v0, 0xff

    const/16 v0, 0x39

    if-gt v3, v0, :cond_1

    const/16 v0, 0x30

    if-ge v3, v0, :cond_3

    :cond_1
    const/16 v0, 0x2e

    if-eq v3, v0, :cond_2

    const/16 v0, 0x65

    if-eq v3, v0, :cond_2

    const/16 v0, 0x45

    if-ne v3, v0, :cond_5

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parseFloatText([CIIZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :cond_3
    array-length v0, p1

    if-lt p2, v0, :cond_4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    :cond_4
    add-int/lit8 v6, p2, 0x1

    int-to-char v0, v3

    aput-char v0, p1, p2

    add-int/lit8 p4, p4, 0x1

    move p2, v6

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0, p2}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {p0, p3, p4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetInt(ZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1
.end method

.method private final _skipCComment()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeComment()[I

    move-result-object v1

    :cond_0
    :goto_0
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    and-int/lit16 v2, v3, 0xff

    aget v0, v1, v2

    if-eqz v0, :cond_0

    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidChar(I)V

    goto :goto_0

    :sswitch_0
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    const/16 v4, 0x2f

    if-ne v3, v4, :cond_0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :goto_1
    return-void

    :sswitch_1
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    goto :goto_0

    :sswitch_2
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_0

    :sswitch_3
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_2(I)V

    goto :goto_0

    :sswitch_4
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_3(I)V

    goto :goto_0

    :sswitch_5
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_4(I)V

    goto :goto_0

    :cond_2
    const-string v3, " in a comment"

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_3
        0x3 -> :sswitch_4
        0x4 -> :sswitch_5
        0xa -> :sswitch_1
        0xd -> :sswitch_2
        0x2a -> :sswitch_0
    .end sparse-switch
.end method

.method private final _skipColon()I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v7, 0x3a

    const/16 v6, 0x2f

    const/16 v5, 0x20

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v2, v3

    if-ne v0, v7, :cond_1

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-ge v2, v3, :cond_4

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    if-le v0, v5, :cond_4

    if-eq v0, v6, :cond_4

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    move v1, v0

    :goto_0
    return v1

    :cond_1
    and-int/lit16 v0, v0, 0xff

    :goto_1
    sparse-switch v0, :sswitch_data_0

    if-ge v0, v5, :cond_2

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInvalidSpace(I)V

    :cond_2
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    if-eq v0, v7, :cond_4

    const-string/jumbo v2, "was expecting a colon to separate field name and value"

    invoke-virtual {p0, v0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_4
    :goto_2
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_5
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    if-le v0, v5, :cond_7

    if-eq v0, v6, :cond_6

    move v1, v0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_1

    :sswitch_1
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    goto :goto_1

    :sswitch_2
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipComment()V

    goto :goto_1

    :cond_6
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipComment()V

    goto :goto_2

    :cond_7
    if-eq v0, v5, :cond_4

    const/16 v2, 0xa

    if-ne v0, v2, :cond_8

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    goto :goto_2

    :cond_8
    const/16 v2, 0xd

    if-ne v0, v2, :cond_9

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_2

    :cond_9
    const/16 v2, 0x9

    if-eq v0, v2, :cond_4

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInvalidSpace(I)V

    goto :goto_2

    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected end-of-input within/between "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " entries"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_constructError(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParseException;

    move-result-object v2

    throw v2

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_0
        0xa -> :sswitch_1
        0xd -> :sswitch_0
        0x20 -> :sswitch_0
        0x2f -> :sswitch_2
    .end sparse-switch
.end method

.method private final _skipComment()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x2f

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_COMMENTS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "maybe a (non-standard) comment? (not recognized as one since Feature \'ALLOW_COMMENTS\' not enabled for parser)"

    invoke-virtual {p0, v4, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, " in a comment"

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    if-ne v0, v4, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCppComment()V

    :goto_0
    return-void

    :cond_2
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_3

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCComment()V

    goto :goto_0

    :cond_3
    const-string/jumbo v1, "was expecting either \'*\' or \'/\' for a comment"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private final _skipCppComment()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeComment()[I

    move-result-object v1

    :cond_0
    :goto_0
    :sswitch_0
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    and-int/lit16 v2, v3, 0xff

    aget v0, v1, v2

    if-eqz v0, :cond_0

    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidChar(I)V

    goto :goto_0

    :sswitch_1
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    :cond_2
    :goto_1
    return-void

    :sswitch_2
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_1

    :sswitch_3
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_2(I)V

    goto :goto_0

    :sswitch_4
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_3(I)V

    goto :goto_0

    :sswitch_5
    invoke-direct {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_4(I)V

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_3
        0x3 -> :sswitch_4
        0x4 -> :sswitch_5
        0xa -> :sswitch_1
        0xd -> :sswitch_2
        0x2a -> :sswitch_0
    .end sparse-switch
.end method

.method private final _skipUtf8_2(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte p1, v0, v1

    and-int/lit16 v0, p1, 0xc0

    const/16 v1, 0x80

    if-eq v0, v1, :cond_1

    and-int/lit16 v0, p1, 0xff

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    return-void
.end method

.method private final _skipUtf8_3(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v3, 0x80

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte p1, v0, v1

    and-int/lit16 v0, p1, 0xc0

    if-eq v0, v3, :cond_1

    and-int/lit16 v0, p1, 0xff

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte p1, v0, v1

    and-int/lit16 v0, p1, 0xc0

    if-eq v0, v3, :cond_3

    and-int/lit16 v0, p1, 0xff

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_3
    return-void
.end method

.method private final _skipUtf8_4(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x80

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_1

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_1
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_3

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_3
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_4
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v1, v2

    and-int/lit16 v1, v0, 0xc0

    if-eq v1, v4, :cond_5

    and-int/lit16 v1, v0, 0xff

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(II)V

    :cond_5
    return-void
.end method

.method private final _skipWS()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x20

    :cond_0
    :goto_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    if-le v0, v4, :cond_3

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_2

    return v0

    :cond_2
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipComment()V

    goto :goto_0

    :cond_3
    if-eq v0, v4, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    goto :goto_0

    :cond_4
    const/16 v1, 0xd

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_0

    :cond_5
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInvalidSpace(I)V

    goto :goto_0

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected end-of-input within/between "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " entries"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_constructError(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParseException;

    move-result-object v1

    throw v1
.end method

.method private final _skipWSOrEnd()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x20

    :cond_0
    :goto_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    if-le v0, v4, :cond_3

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_2

    :goto_1
    return v0

    :cond_2
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipComment()V

    goto :goto_0

    :cond_3
    if-eq v0, v4, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipLF()V

    goto :goto_0

    :cond_4
    const/16 v1, 0xd

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipCR()V

    goto :goto_0

    :cond_5
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInvalidSpace(I)V

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleEOF()V

    const/4 v0, -0x1

    goto :goto_1
.end method

.method private final _verifyNoLeadingZeroes()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x39

    const/16 v1, 0x30

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v2

    if-nez v2, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    if-lt v0, v1, :cond_2

    if-le v0, v4, :cond_3

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NUMERIC_LEADING_ZEROS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "Leading zeroes not allowed"

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->reportInvalidNumber(Ljava/lang/String;)V

    :cond_4
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    if-ne v0, v1, :cond_0

    :cond_5
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v2, v3, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_6
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    if-lt v0, v1, :cond_7

    if-le v0, v4, :cond_8

    :cond_7
    move v0, v1

    goto :goto_0

    :cond_8
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    if-eq v0, v1, :cond_5

    goto :goto_0
.end method

.method private final addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    shl-int/lit8 v12, p2, 0x2

    add-int/lit8 v12, v12, -0x4

    add-int v3, v12, p3

    const/4 v12, 0x4

    move/from16 v0, p3

    if-ge v0, v12, :cond_7

    add-int/lit8 v12, p2, -0x1

    aget v10, p1, v12

    add-int/lit8 v12, p2, -0x1

    rsub-int/lit8 v13, p3, 0x4

    shl-int/lit8 v13, v13, 0x3

    shl-int v13, v10, v13

    aput v13, p1, v12

    :goto_0
    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v12}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v4

    const/4 v7, 0x0

    const/4 v9, 0x0

    move v8, v7

    :goto_1
    if-ge v9, v3, :cond_b

    shr-int/lit8 v12, v9, 0x2

    aget v5, p1, v12

    and-int/lit8 v2, v9, 0x3

    rsub-int/lit8 v12, v2, 0x3

    shl-int/lit8 v12, v12, 0x3

    shr-int v12, v5, v12

    and-int/lit16 v5, v12, 0xff

    add-int/lit8 v9, v9, 0x1

    const/16 v12, 0x7f

    if-le v5, v12, :cond_d

    and-int/lit16 v12, v5, 0xe0

    const/16 v13, 0xc0

    if-ne v12, v13, :cond_8

    and-int/lit8 v5, v5, 0x1f

    const/4 v11, 0x1

    :goto_2
    add-int v12, v9, v11

    if-le v12, v3, :cond_0

    const-string v12, " in field name"

    invoke-virtual {p0, v12}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    shr-int/lit8 v12, v9, 0x2

    aget v6, p1, v12

    and-int/lit8 v2, v9, 0x3

    rsub-int/lit8 v12, v2, 0x3

    shl-int/lit8 v12, v12, 0x3

    shr-int/2addr v6, v12

    add-int/lit8 v9, v9, 0x1

    and-int/lit16 v12, v6, 0xc0

    const/16 v13, 0x80

    if-eq v12, v13, :cond_1

    invoke-virtual {p0, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_1
    shl-int/lit8 v12, v5, 0x6

    and-int/lit8 v13, v6, 0x3f

    or-int v5, v12, v13

    const/4 v12, 0x1

    if-le v11, v12, :cond_4

    shr-int/lit8 v12, v9, 0x2

    aget v6, p1, v12

    and-int/lit8 v2, v9, 0x3

    rsub-int/lit8 v12, v2, 0x3

    shl-int/lit8 v12, v12, 0x3

    shr-int/2addr v6, v12

    add-int/lit8 v9, v9, 0x1

    and-int/lit16 v12, v6, 0xc0

    const/16 v13, 0x80

    if-eq v12, v13, :cond_2

    invoke-virtual {p0, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_2
    shl-int/lit8 v12, v5, 0x6

    and-int/lit8 v13, v6, 0x3f

    or-int v5, v12, v13

    const/4 v12, 0x2

    if-le v11, v12, :cond_4

    shr-int/lit8 v12, v9, 0x2

    aget v6, p1, v12

    and-int/lit8 v2, v9, 0x3

    rsub-int/lit8 v12, v2, 0x3

    shl-int/lit8 v12, v12, 0x3

    shr-int/2addr v6, v12

    add-int/lit8 v9, v9, 0x1

    and-int/lit16 v12, v6, 0xc0

    const/16 v13, 0x80

    if-eq v12, v13, :cond_3

    and-int/lit16 v12, v6, 0xff

    invoke-virtual {p0, v12}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_3
    shl-int/lit8 v12, v5, 0x6

    and-int/lit8 v13, v6, 0x3f

    or-int v5, v12, v13

    :cond_4
    const/4 v12, 0x2

    if-le v11, v12, :cond_d

    const/high16 v12, 0x10000

    sub-int/2addr v5, v12

    array-length v12, v4

    if-lt v8, v12, :cond_5

    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v12}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->expandCurrentSegment()[C

    move-result-object v4

    :cond_5
    add-int/lit8 v7, v8, 0x1

    const v12, 0xd800

    shr-int/lit8 v13, v5, 0xa

    add-int/2addr v12, v13

    int-to-char v12, v12

    aput-char v12, v4, v8

    const v12, 0xdc00

    and-int/lit16 v13, v5, 0x3ff

    or-int v5, v12, v13

    :goto_3
    array-length v12, v4

    if-lt v7, v12, :cond_6

    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v12}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->expandCurrentSegment()[C

    move-result-object v4

    :cond_6
    add-int/lit8 v8, v7, 0x1

    int-to-char v12, v5

    aput-char v12, v4, v7

    goto/16 :goto_1

    :cond_7
    const/4 v10, 0x0

    goto/16 :goto_0

    :cond_8
    and-int/lit16 v12, v5, 0xf0

    const/16 v13, 0xe0

    if-ne v12, v13, :cond_9

    and-int/lit8 v5, v5, 0xf

    const/4 v11, 0x2

    goto/16 :goto_2

    :cond_9
    and-int/lit16 v12, v5, 0xf8

    const/16 v13, 0xf0

    if-ne v12, v13, :cond_a

    and-int/lit8 v5, v5, 0x7

    const/4 v11, 0x3

    goto/16 :goto_2

    :cond_a
    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidInitial(I)V

    const/4 v5, 0x1

    move v11, v5

    goto/16 :goto_2

    :cond_b
    new-instance v1, Ljava/lang/String;

    const/4 v12, 0x0

    invoke-direct {v1, v4, v12, v8}, Ljava/lang/String;-><init>([CII)V

    const/4 v12, 0x4

    move/from16 v0, p3

    if-ge v0, v12, :cond_c

    add-int/lit8 v12, p2, -0x1

    aput v10, p1, v12

    :cond_c
    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    move/from16 v0, p2

    invoke-virtual {v12, v1, p1, v0}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->addName(Ljava/lang/String;[II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v12

    return-object v12

    :cond_d
    move v7, v8

    goto :goto_3
.end method

.method private final findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x0

    aput p1, v1, v2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2, p2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_0
.end method

.method private final findName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x0

    aput p1, v1, v2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x1

    aput p2, v1, v2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2, p3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_0
.end method

.method private final findName([IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    array-length v2, p1

    if-lt p2, v2, :cond_0

    array-length v2, p1

    invoke-static {p1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_0
    add-int/lit8 v1, p2, 0x1

    aput p3, p1, p2

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v2, p1, v1}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName([II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1, v1, p4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static growArrayBy([II)[I
    .locals 4

    const/4 v3, 0x0

    if-nez p0, :cond_0

    new-array p0, p1, [I

    :goto_0
    return-object p0

    :cond_0
    move-object v1, p0

    array-length v0, p0

    add-int v2, v0, p1

    new-array p0, v2, [I

    invoke-static {v1, v3, p0, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method private nextByte()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private final parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x0

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    return-object v0
.end method

.method private final parseFieldName(IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x1

    move-object v0, p0

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected _closeInput()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->isResourceManaged()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->AUTO_CLOSE_SOURCE:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    :cond_2
    return-void
.end method

.method protected _decodeBase64(Lcom/flurry/org/codehaus/jackson/Base64Variant;)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v9, 0x3

    const/16 v8, 0x22

    const/4 v7, -0x2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_getByteArrayBuilder()Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    move-result-object v1

    :cond_0
    :goto_0
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    const/16 v4, 0x20

    if-le v2, v4, :cond_0

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(I)I

    move-result v0

    if-gez v0, :cond_3

    if-ne v2, v8, :cond_2

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v4

    :goto_1
    return-object v4

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;II)I

    move-result v0

    if-ltz v0, :cond_0

    :cond_3
    move v3, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_4
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(I)I

    move-result v0

    if-gez v0, :cond_5

    const/4 v4, 0x1

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;II)I

    move-result v0

    :cond_5
    shl-int/lit8 v4, v3, 0x6

    or-int v3, v4, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_6
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(I)I

    move-result v0

    if-gez v0, :cond_b

    if-eq v0, v7, :cond_8

    if-ne v2, v8, :cond_7

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->usesPadding()Z

    move-result v4

    if-nez v4, :cond_7

    shr-int/lit8 v3, v3, 0x4

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v4

    goto :goto_1

    :cond_7
    const/4 v4, 0x2

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;II)I

    move-result v0

    :cond_8
    if-ne v0, v7, :cond_b

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_9

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_9
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->usesPaddingChar(I)Z

    move-result v4

    if-nez v4, :cond_a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "expected padding character \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->getPaddingChar()C

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1, v2, v9, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->reportInvalidBase64Char(Lcom/flurry/org/codehaus/jackson/Base64Variant;IILjava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v4

    throw v4

    :cond_a
    shr-int/lit8 v3, v3, 0x4

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    goto/16 :goto_0

    :cond_b
    shl-int/lit8 v4, v3, 0x6

    or-int v3, v4, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v5, :cond_c

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_c
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(I)I

    move-result v0

    if-gez v0, :cond_f

    if-eq v0, v7, :cond_e

    if-ne v2, v8, :cond_d

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->usesPadding()Z

    move-result v4

    if-nez v4, :cond_d

    shr-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->appendTwoBytes(I)V

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v4

    goto/16 :goto_1

    :cond_d
    invoke-virtual {p0, p1, v2, v9}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;II)I

    move-result v0

    :cond_e
    if-ne v0, v7, :cond_f

    shr-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->appendTwoBytes(I)V

    goto/16 :goto_0

    :cond_f
    shl-int/lit8 v4, v3, 0x6

    or-int v3, v4, v0

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->appendThreeBytes(I)V

    goto/16 :goto_0
.end method

.method protected _decodeCharForError(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v5, 0x80

    move v0, p1

    if-gez v0, :cond_3

    and-int/lit16 v3, v0, 0xe0

    const/16 v4, 0xc0

    if-ne v3, v4, :cond_4

    and-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x1

    :goto_0
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextByte()I

    move-result v1

    and-int/lit16 v3, v1, 0xc0

    if-eq v3, v5, :cond_0

    and-int/lit16 v3, v1, 0xff

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_0
    shl-int/lit8 v3, v0, 0x6

    and-int/lit8 v4, v1, 0x3f

    or-int v0, v3, v4

    const/4 v3, 0x1

    if-le v2, v3, :cond_3

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextByte()I

    move-result v1

    and-int/lit16 v3, v1, 0xc0

    if-eq v3, v5, :cond_1

    and-int/lit16 v3, v1, 0xff

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_1
    shl-int/lit8 v3, v0, 0x6

    and-int/lit8 v4, v1, 0x3f

    or-int v0, v3, v4

    const/4 v3, 0x2

    if-le v2, v3, :cond_3

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextByte()I

    move-result v1

    and-int/lit16 v3, v1, 0xc0

    if-eq v3, v5, :cond_2

    and-int/lit16 v3, v1, 0xff

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    :cond_2
    shl-int/lit8 v3, v0, 0x6

    and-int/lit8 v4, v1, 0x3f

    or-int v0, v3, v4

    :cond_3
    return v0

    :cond_4
    and-int/lit16 v3, v0, 0xf0

    const/16 v4, 0xe0

    if-ne v3, v4, :cond_5

    and-int/lit8 v0, v0, 0xf

    const/4 v2, 0x2

    goto :goto_0

    :cond_5
    and-int/lit16 v3, v0, 0xf8

    const/16 v4, 0xf0

    if-ne v3, v4, :cond_6

    and-int/lit8 v0, v0, 0x7

    const/4 v2, 0x3

    goto :goto_0

    :cond_6
    and-int/lit16 v3, v0, 0xff

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidInitial(I)V

    const/4 v2, 0x1

    goto :goto_0
.end method

.method protected final _decodeEscaped()C
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, " in character escape sequence"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v5, v6

    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeCharForError(I)I

    move-result v5

    int-to-char v5, v5

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnrecognizedCharacterEscape(C)C

    move-result v5

    :goto_0
    return v5

    :sswitch_0
    const/16 v5, 0x8

    goto :goto_0

    :sswitch_1
    const/16 v5, 0x9

    goto :goto_0

    :sswitch_2
    const/16 v5, 0xa

    goto :goto_0

    :sswitch_3
    const/16 v5, 0xc

    goto :goto_0

    :sswitch_4
    const/16 v5, 0xd

    goto :goto_0

    :sswitch_5
    int-to-char v5, v0

    goto :goto_0

    :sswitch_6
    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_1
    const/4 v5, 0x4

    if-ge v3, v5, :cond_3

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v5, v6, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, " in character escape sequence"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_1
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v5, v6

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->charToHex(I)I

    move-result v2

    if-gez v2, :cond_2

    const-string v5, "expected a hex-digit for character escape sequence"

    invoke-virtual {p0, v1, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_2
    shl-int/lit8 v5, v4, 0x4

    or-int v4, v5, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    int-to-char v5, v4

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x22 -> :sswitch_5
        0x2f -> :sswitch_5
        0x5c -> :sswitch_5
        0x62 -> :sswitch_0
        0x66 -> :sswitch_3
        0x6e -> :sswitch_2
        0x72 -> :sswitch_4
        0x74 -> :sswitch_1
        0x75 -> :sswitch_6
    .end sparse-switch
.end method

.method protected _finishString()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v7, v8, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :cond_0
    const/4 v5, 0x0

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v4

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesUtf8:[I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    array-length v9, v4

    add-int/2addr v9, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    move v6, v5

    :goto_0
    if-ge v7, v3, :cond_2

    aget-byte v8, v2, v7

    and-int/lit16 v0, v8, 0xff

    aget v8, v1, v0

    if-eqz v8, :cond_1

    const/16 v8, 0x22

    if-ne v0, v8, :cond_2

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8, v6}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    :goto_1
    return-void

    :cond_1
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v5, v6, 0x1

    int-to-char v8, v0

    aput-char v8, v4, v6

    move v6, v5

    goto :goto_0

    :cond_2
    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-direct {p0, v4, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString2([CI)V

    goto :goto_1
.end method

.method protected final _getText2(Lcom/flurry/org/codehaus/jackson/JsonToken;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method protected _handleApostropheValue()Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v10, 0x27

    const/4 v0, 0x0

    const/4 v6, 0x0

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v5

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesUtf8:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    :cond_0
    :goto_0
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v8, v9, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_1
    array-length v8, v5

    if-lt v6, v8, :cond_2

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_2
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    array-length v9, v5

    sub-int/2addr v9, v6

    add-int v4, v8, v9

    if-ge v4, v3, :cond_3

    move v3, v4

    :cond_3
    :goto_1
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    if-ge v8, v3, :cond_0

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v9, v8, 0x1

    iput v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v8, v2, v8

    and-int/lit16 v0, v8, 0xff

    if-eq v0, v10, :cond_4

    aget v8, v1, v0

    if-eqz v8, :cond_5

    :cond_4
    if-ne v0, v10, :cond_6

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8, v6}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    sget-object v8, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object v8

    :cond_5
    add-int/lit8 v7, v6, 0x1

    int-to-char v8, v0

    aput-char v8, v5, v6

    move v6, v7

    goto :goto_1

    :cond_6
    aget v8, v1, v0

    packed-switch v8, :pswitch_data_0

    const/16 v8, 0x20

    if-ge v0, v8, :cond_7

    const-string/jumbo v8, "string value"

    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    :cond_7
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidChar(I)V

    :cond_8
    :goto_2
    array-length v8, v5

    if-lt v6, v8, :cond_9

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_9
    add-int/lit8 v7, v6, 0x1

    int-to-char v8, v0

    aput-char v8, v5, v6

    move v6, v7

    goto :goto_0

    :pswitch_0
    const/16 v8, 0x22

    if-eq v0, v8, :cond_8

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeEscaped()C

    move-result v0

    goto :goto_2

    :pswitch_1
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_2(I)I

    move-result v0

    goto :goto_2

    :pswitch_2
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int/2addr v8, v9

    const/4 v9, 0x2

    if-lt v8, v9, :cond_a

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_3fast(I)I

    move-result v0

    goto :goto_2

    :cond_a
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_3(I)I

    move-result v0

    goto :goto_2

    :pswitch_3
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeUtf8_4(I)I

    move-result v0

    add-int/lit8 v7, v6, 0x1

    const v8, 0xd800

    shr-int/lit8 v9, v0, 0xa

    or-int/2addr v8, v9

    int-to-char v8, v8

    aput-char v8, v5, v6

    array-length v8, v5

    if-lt v7, v8, :cond_b

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :goto_3
    const v8, 0xdc00

    and-int/lit16 v9, v0, 0x3ff

    or-int v0, v8, v9

    goto :goto_2

    :cond_b
    move v6, v7

    goto :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method protected _handleInvalidNumberStart(IZ)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v8, 0x3

    const-wide/high16 v3, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    const/16 v5, 0x49

    if-ne p1, v5, :cond_4

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOFInValue()V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte p1, v5, v6

    const/16 v5, 0x4e

    if-ne p1, v5, :cond_5

    if-eqz p2, :cond_1

    const-string v0, "-INF"

    :goto_0
    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-eqz p2, :cond_2

    :goto_1
    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    :goto_2
    return-object v1

    :cond_1
    const-string v0, "+INF"

    goto :goto_0

    :cond_2
    move-wide v1, v3

    goto :goto_1

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-standard token \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    :cond_4
    :goto_3
    const-string v1, "expected digit (0-9) to follow minus sign, for valid numeric value"

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    const/4 v1, 0x0

    goto :goto_2

    :cond_5
    const/16 v5, 0x6e

    if-ne p1, v5, :cond_4

    if-eqz p2, :cond_6

    const-string v0, "-Infinity"

    :goto_4
    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v5

    if-eqz v5, :cond_8

    if-eqz p2, :cond_7

    :goto_5
    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    goto :goto_2

    :cond_6
    const-string v0, "+Infinity"

    goto :goto_4

    :cond_7
    move-wide v1, v3

    goto :goto_5

    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-standard token \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    goto :goto_3
.end method

.method protected _handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    sparse-switch p1, :sswitch_data_0

    :cond_0
    :goto_0
    const-string v0, "expected a valid value (number, String, array, object, \'true\', \'false\' or \'null\')"

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :sswitch_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_SINGLE_QUOTES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleApostropheValue()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :sswitch_1
    const-string v0, "NaN"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "NaN"

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "Non-standard token \'NaN\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    goto :goto_0

    :sswitch_2
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOFInValue()V

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleInvalidNumberStart(IZ)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_0
        0x2b -> :sswitch_2
        0x4e -> :sswitch_1
    .end sparse-switch
.end method

.method protected final _handleUnusualFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v7, 0x27

    if-ne p1, v7, :cond_1

    sget-object v7, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_SINGLE_QUOTES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parseApostropheFieldName()Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    :cond_0
    :goto_0
    return-object v3

    :cond_1
    sget-object v7, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_UNQUOTED_FIELD_NAMES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string/jumbo v7, "was expecting double-quote to start field name"

    invoke-virtual {p0, p1, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeUtf8JsNames()[I

    move-result-object v0

    aget v7, v0, p1

    if-eqz v7, :cond_3

    const-string/jumbo v7, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name"

    invoke-virtual {p0, p1, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_3
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v5, v4

    :goto_1
    const/4 v7, 0x4

    if-ge v2, v7, :cond_7

    add-int/lit8 v2, v2, 0x1

    shl-int/lit8 v7, v1, 0x8

    or-int v1, v7, p1

    move v4, v5

    :goto_2
    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v7, v8, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, " in field name"

    invoke-virtual {p0, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_4
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v7, v7, v8

    and-int/lit16 p1, v7, 0xff

    aget v7, v0, p1

    if-eqz v7, :cond_9

    if-lez v2, :cond_6

    array-length v7, v6

    if-lt v4, v7, :cond_5

    array-length v7, v6

    invoke-static {v6, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v6

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_5
    add-int/lit8 v5, v4, 0x1

    aput v1, v6, v4

    move v4, v5

    :cond_6
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v7, v6, v4}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName([II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-direct {p0, v6, v4, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_7
    array-length v7, v6

    if-lt v5, v7, :cond_8

    array-length v7, v6

    invoke-static {v6, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v6

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_8
    add-int/lit8 v4, v5, 0x1

    aput v1, v6, v5

    move v1, p1

    const/4 v2, 0x1

    goto :goto_2

    :cond_9
    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    move v5, v4

    goto :goto_1
.end method

.method protected final _loadToHaveAtLeast(I)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    if-nez v4, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int v0, v4, v5

    if-lez v0, :cond_2

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    if-lez v4, :cond_2

    iget-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int/2addr v4, v5

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    invoke-static {v4, v5, v6, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    :goto_1
    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :goto_2
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-ge v4, p1, :cond_4

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    array-length v7, v7

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    sub-int/2addr v7, v8

    invoke-virtual {v4, v5, v6, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-ge v1, v3, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_closeInput()V

    if-nez v1, :cond_0

    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InputStream.read() returned 0 characters when trying to read "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_2
    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    goto :goto_1

    :cond_3
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    add-int/2addr v4, v1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    goto :goto_2

    :cond_4
    move v2, v3

    goto :goto_0
.end method

.method protected final _matchToken(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v5, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    :cond_0
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, " in a value"

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_2

    invoke-virtual {p1, v5, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\'null\', \'true\', \'false\' or NaN"

    invoke-virtual {p0, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 p2, p2, 0x1

    if-lt p2, v2, :cond_0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    :goto_0
    return-void

    :cond_4
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    and-int/lit16 v1, v3, 0xff

    const/16 v3, 0x30

    if-lt v1, v3, :cond_3

    const/16 v3, 0x5d

    if-eq v1, v3, :cond_3

    const/16 v3, 0x7d

    if-eq v1, v3, :cond_3

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeCharForError(I)I

    move-result v3

    int-to-char v0, v3

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v3

    if-eqz v3, :cond_3

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p1, v5, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\'null\', \'true\', \'false\' or NaN"

    invoke-virtual {p0, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected final _parseApostropheFieldName()Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v12, 0x27

    const/4 v11, 0x4

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v8, v9, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v8

    if-nez v8, :cond_0

    const-string v8, ": was expecting closing \'\'\' for name"

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v8, v8, v9

    and-int/lit16 v0, v8, 0xff

    if-ne v0, v12, :cond_2

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->getEmptyName()Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v4

    :cond_1
    :goto_0
    return-object v4

    :cond_2
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesLatin1:[I

    move v6, v5

    :goto_1
    if-ne v0, v12, :cond_4

    if-lez v3, :cond_e

    array-length v8, v7

    if-lt v6, v8, :cond_3

    array-length v8, v7

    invoke-static {v7, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v7

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_3
    add-int/lit8 v5, v6, 0x1

    aput v2, v7, v6

    :goto_2
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v8, v7, v5}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName([II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-direct {p0, v7, v5, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v4

    goto :goto_0

    :cond_4
    const/16 v8, 0x22

    if-eq v0, v8, :cond_7

    aget v8, v1, v0

    if-eqz v8, :cond_7

    const/16 v8, 0x5c

    if-eq v0, v8, :cond_9

    const-string v8, "name"

    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    :goto_3
    const/16 v8, 0x7f

    if-le v0, v8, :cond_7

    if-lt v3, v11, :cond_6

    array-length v8, v7

    if-lt v6, v8, :cond_5

    array-length v8, v7

    invoke-static {v7, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v7

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_5
    add-int/lit8 v5, v6, 0x1

    aput v2, v7, v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v6, v5

    :cond_6
    const/16 v8, 0x800

    if-ge v0, v8, :cond_a

    shl-int/lit8 v8, v2, 0x8

    shr-int/lit8 v9, v0, 0x6

    or-int/lit16 v9, v9, 0xc0

    or-int v2, v8, v9

    add-int/lit8 v3, v3, 0x1

    move v5, v6

    :goto_4
    and-int/lit8 v8, v0, 0x3f

    or-int/lit16 v0, v8, 0x80

    move v6, v5

    :cond_7
    if-ge v3, v11, :cond_c

    add-int/lit8 v3, v3, 0x1

    shl-int/lit8 v8, v2, 0x8

    or-int v2, v8, v0

    move v5, v6

    :goto_5
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v8, v9, :cond_8

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v8

    if-nez v8, :cond_8

    const-string v8, " in field name"

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_8
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v8, v8, v9

    and-int/lit16 v0, v8, 0xff

    move v6, v5

    goto/16 :goto_1

    :cond_9
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeEscaped()C

    move-result v0

    goto :goto_3

    :cond_a
    shl-int/lit8 v8, v2, 0x8

    shr-int/lit8 v9, v0, 0xc

    or-int/lit16 v9, v9, 0xe0

    or-int v2, v8, v9

    add-int/lit8 v3, v3, 0x1

    if-lt v3, v11, :cond_f

    array-length v8, v7

    if-lt v6, v8, :cond_b

    array-length v8, v7

    invoke-static {v7, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v7

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_b
    add-int/lit8 v5, v6, 0x1

    aput v2, v7, v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    shl-int/lit8 v8, v2, 0x8

    shr-int/lit8 v9, v0, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    or-int v2, v8, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_c
    array-length v8, v7

    if-lt v6, v8, :cond_d

    array-length v8, v7

    invoke-static {v7, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v7

    iput-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_d
    add-int/lit8 v5, v6, 0x1

    aput v2, v7, v6

    move v2, v0

    const/4 v3, 0x1

    goto :goto_5

    :cond_e
    move v5, v6

    goto/16 :goto_2

    :cond_f
    move v5, v6

    goto :goto_6
.end method

.method protected final _parseFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/16 v5, 0x22

    if-eq p1, v5, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnusualFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    :goto_0
    return-object v3

    :cond_0
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v3, 0x9

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-le v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->slowParseFieldName()Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    sget-object v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesLatin1:[I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v1, v3

    and-int/lit16 v2, v3, 0xff

    aget v3, v0, v2

    if-nez v3, :cond_a

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v1, v3

    and-int/lit16 p1, v3, 0xff

    aget v3, v0, p1

    if-nez v3, :cond_8

    shl-int/lit8 v3, v2, 0x8

    or-int v2, v3, p1

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v1, v3

    and-int/lit16 p1, v3, 0xff

    aget v3, v0, p1

    if-nez v3, :cond_6

    shl-int/lit8 v3, v2, 0x8

    or-int v2, v3, p1

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v1, v3

    and-int/lit16 p1, v3, 0xff

    aget v3, v0, p1

    if-nez v3, :cond_4

    shl-int/lit8 v3, v2, 0x8

    or-int v2, v3, p1

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v1, v3

    and-int/lit16 p1, v3, 0xff

    aget v3, v0, p1

    if-nez v3, :cond_2

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseMediumFieldName(I[I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_2
    if-ne p1, v5, :cond_3

    const/4 v3, 0x4

    invoke-direct {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_3
    const/4 v3, 0x4

    invoke-direct {p0, v2, p1, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_4
    if-ne p1, v5, :cond_5

    invoke-direct {p0, v2, v9}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto :goto_0

    :cond_5
    invoke-direct {p0, v2, p1, v9}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_6
    if-ne p1, v5, :cond_7

    invoke-direct {p0, v2, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_7
    invoke-direct {p0, v2, p1, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_8
    if-ne p1, v5, :cond_9

    invoke-direct {p0, v2, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_9
    invoke-direct {p0, v2, p1, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_a
    if-ne v2, v5, :cond_b

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->getEmptyName()Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0

    :cond_b
    invoke-direct {p0, v6, v2, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v3

    goto/16 :goto_0
.end method

.method protected _releaseBuffers()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;->_releaseBuffers()V

    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_bufferRecyclable:Z

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->releaseReadIOBuffer([B)V

    :cond_0
    return-void
.end method

.method protected _reportInvalidChar(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v0, 0x20

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwInvalidSpace(I)V

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidInitial(I)V

    return-void
.end method

.method protected _reportInvalidInitial(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid UTF-8 start byte 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    return-void
.end method

.method protected _reportInvalidOther(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid UTF-8 middle byte 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    return-void
.end method

.method protected _reportInvalidOther(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iput p2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidOther(I)V

    return-void
.end method

.method protected _reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unrecognized token \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\': was expecting "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v3, v4

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeCharForError(I)I

    move-result v3

    int-to-char v0, v3

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method protected final _skipCR()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :cond_1
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    return-void
.end method

.method protected final _skipLF()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    return-void
.end method

.method protected _skipString()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesUtf8:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    :goto_0
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v4, v3, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    move v5, v4

    :goto_1
    if-ge v5, v3, :cond_0

    add-int/lit8 v4, v5, 0x1

    aget-byte v6, v2, v5

    and-int/lit16 v0, v6, 0xff

    aget v6, v1, v0

    if-eqz v6, :cond_3

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    const/16 v6, 0x22

    if-ne v0, v6, :cond_1

    return-void

    :cond_0
    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    goto :goto_0

    :cond_1
    aget v6, v1, v0

    packed-switch v6, :pswitch_data_0

    const/16 v6, 0x20

    if-ge v0, v6, :cond_2

    const-string/jumbo v6, "string value"

    invoke-virtual {p0, v0, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeEscaped()C

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_2(I)V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_3(I)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipUtf8_4(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidChar(I)V

    goto :goto_0

    :cond_3
    move v5, v4

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;->close()V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->release()V

    return-void
.end method

.method public getBinaryValue(Lcom/flurry/org/codehaus/jackson/Base64Variant;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_EMBEDDED_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current token ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") not VALUE_STRING or VALUE_EMBEDDED_OBJECT, can not access as binary"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportError(Ljava/lang/String;)V

    :cond_1
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v2, :cond_3

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64(Lcom/flurry/org/codehaus/jackson/Base64Variant;)[B

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    return-object v2

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to decode VALUE_STRING as base64 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_constructError(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParseException;

    move-result-object v2

    throw v2

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_getByteArrayBuilder()Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeBase64(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;Lcom/flurry/org/codehaus/jackson/Base64Variant;)V

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    goto :goto_0
.end method

.method public getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-object v0
.end method

.method public getInputSource()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1

    :cond_1
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_getText2(Lcom/flurry/org/codehaus/jackson/JsonToken;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public getTextCharacters()[C
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v2, :cond_4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asCharArray()[C

    move-result-object v2

    :goto_0
    return-object v2

    :pswitch_0
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v2, v1}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->allocNameCopyBuffer(I)[C

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    :cond_0
    :goto_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    invoke-virtual {v0, v4, v1, v2, v4}, Ljava/lang/String;->getChars(II[CI)V

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    array-length v2, v2

    if-ge v2, v1, :cond_0

    new-array v2, v1, [C

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopyBuffer:[C

    goto :goto_1

    :pswitch_1
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v2, :cond_3

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString()V

    :cond_3
    :pswitch_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextBuffer()[C

    move-result-object v2

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public getTextLength()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asCharArray()[C

    move-result-object v0

    array-length v0, v0

    :cond_0
    :goto_0
    return v0

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :pswitch_1
    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString()V

    :cond_1
    :pswitch_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->size()I

    move-result v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public getTextOffset()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return v0

    :pswitch_1
    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString()V

    :cond_1
    :pswitch_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextOffset()I

    move-result v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method protected final loadMore()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    iget-wide v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputStream:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    array-length v4, v4

    invoke-virtual {v2, v3, v1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_closeInput()V

    if-nez v0, :cond_0

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InputStream.read() returned 0 characters when trying to read "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public nextBooleanValue()Ljava/lang/Boolean;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_4

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_1

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_0
    :goto_0
    return-object v1

    :cond_1
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_2

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :pswitch_1
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public nextFieldName(Lcom/flurry/org/codehaus/jackson/SerializableString;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v6, 0x0

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_numTypesValid:I

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v7, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v6, v7, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextAfterName()Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v6, 0x0

    :goto_0
    return v6

    :cond_0
    iget-boolean v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v6, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipString()V

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWSOrEnd()I

    move-result v1

    if-gez v1, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->close()V

    const/4 v6, 0x0

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    iget-wide v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    int-to-long v8, v8

    add-long/2addr v6, v8

    const-wide/16 v8, 0x1

    sub-long/2addr v6, v8

    iput-wide v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputTotal:J

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    const/4 v6, 0x0

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    const/16 v6, 0x5d

    if-ne v1, v6, :cond_4

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inArray()Z

    move-result v6

    if-nez v6, :cond_3

    const/16 v6, 0x7d

    invoke-virtual {p0, v1, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportMismatchedEndMarker(IC)V

    :cond_3
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v6

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v6, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v6, 0x0

    goto :goto_0

    :cond_4
    const/16 v6, 0x7d

    if-ne v1, v6, :cond_6

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v6

    if-nez v6, :cond_5

    const/16 v6, 0x5d

    invoke-virtual {p0, v1, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportMismatchedEndMarker(IC)V

    :cond_5
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v6

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v6, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v6, 0x0

    goto :goto_0

    :cond_6
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->expectComma()Z

    move-result v6

    if-eqz v6, :cond_8

    const/16 v6, 0x2c

    if-eq v1, v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "was expecting comma to separate "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " entries"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v1, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_7
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result v1

    :cond_8
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v6

    if-nez v6, :cond_9

    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextTokenNotInObject(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_9
    const/16 v6, 0x22

    if-ne v1, v6, :cond_b

    invoke-interface {p1}, Lcom/flurry/org/codehaus/jackson/SerializableString;->asQuotedUTF8()[B

    move-result-object v3

    array-length v2, v3

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/2addr v6, v2

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-ge v6, v7, :cond_b

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int v0, v6, v2

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    aget-byte v6, v6, v0

    const/16 v7, 0x22

    if-ne v6, v7, :cond_b

    const/4 v4, 0x0

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    :goto_1
    if-ne v4, v2, :cond_a

    add-int/lit8 v6, v0, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-interface {p1}, Lcom/flurry/org/codehaus/jackson/SerializableString;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->setCurrentName(Ljava/lang/String;)V

    sget-object v6, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_isNextTokenNameYes()V

    const/4 v6, 0x1

    goto/16 :goto_0

    :cond_a
    aget-byte v6, v3, v4

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    add-int v8, v5, v4

    aget-byte v7, v7, v8

    if-eq v6, v7, :cond_c

    :cond_b
    invoke-direct {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_isNextTokenNameNo(I)V

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1
.end method

.method public nextIntValue(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getIntValue()I

    move-result p1

    :cond_0
    :goto_0
    return p1

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getIntValue()I

    move-result p1

    goto :goto_0
.end method

.method public nextLongValue(J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getLongValue()J

    move-result-wide p1

    :cond_0
    :goto_0
    return-wide p1

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getLongValue()J

    move-result-wide p1

    goto :goto_0
.end method

.method public nextTextValue()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_4

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_2

    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_0

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_finishString()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    :cond_1
    :goto_0
    return-object v1

    :cond_2
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v3, 0x0

    const/16 v10, 0x7d

    const/16 v9, 0x5d

    const/4 v8, 0x1

    const/4 v4, 0x0

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_numTypesValid:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v4, v5, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextAfterName()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    :goto_0
    return-object v3

    :cond_0
    iget-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipString()V

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWSOrEnd()I

    move-result v0

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->close()V

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_2
    iget-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputProcessed:J

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputTotal:J

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRow:I

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currInputRowStart:I

    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenInputCol:I

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_binaryValue:[B

    if-ne v0, v9, :cond_4

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inArray()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p0, v0, v10}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportMismatchedEndMarker(IC)V

    :cond_3
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v3

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_4
    if-ne v0, v10, :cond_6

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {p0, v0, v9}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportMismatchedEndMarker(IC)V

    :cond_5
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v3

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_6
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->expectComma()Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v3, 0x2c

    if-eq v0, v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "was expecting comma to separate "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " entries"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_7
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result v0

    :cond_8
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v3

    if-nez v3, :cond_9

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextTokenNotInObject(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    goto/16 :goto_0

    :cond_9
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parseFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/sym/Name;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->setCurrentName(Ljava/lang/String;)V

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result v0

    const/16 v3, 0x3a

    if-eq v0, v3, :cond_a

    const-string/jumbo v3, "was expecting a colon to separate field name and value"

    invoke-virtual {p0, v0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_a
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_skipWS()I

    move-result v0

    const/16 v3, 0x22

    if-ne v0, v3, :cond_b

    iput-boolean v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_tokenIncomplete:Z

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto/16 :goto_0

    :cond_b
    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    :goto_1
    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto/16 :goto_0

    :sswitch_0
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_1
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_2
    const-string v3, "expected a value"

    invoke-virtual {p0, v0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :sswitch_3
    const-string/jumbo v3, "true"

    invoke-virtual {p0, v3, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_4
    const-string v3, "false"

    invoke-virtual {p0, v3, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_5
    const-string v3, "null"

    invoke-virtual {p0, v3, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_6
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x2d -> :sswitch_6
        0x30 -> :sswitch_6
        0x31 -> :sswitch_6
        0x32 -> :sswitch_6
        0x33 -> :sswitch_6
        0x34 -> :sswitch_6
        0x35 -> :sswitch_6
        0x36 -> :sswitch_6
        0x37 -> :sswitch_6
        0x38 -> :sswitch_6
        0x39 -> :sswitch_6
        0x5b -> :sswitch_0
        0x5d -> :sswitch_2
        0x66 -> :sswitch_4
        0x6e -> :sswitch_5
        0x74 -> :sswitch_3
        0x7b -> :sswitch_1
        0x7d -> :sswitch_2
    .end sparse-switch
.end method

.method protected parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v6, 0x4

    sget-object v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesLatin1:[I

    :goto_0
    aget v3, v0, p4

    if-eqz v3, :cond_d

    const/16 v3, 0x22

    if-ne p4, v3, :cond_3

    if-lez p5, :cond_1

    array-length v3, p1

    if-lt p2, v3, :cond_0

    array-length v3, p1

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_0
    add-int/lit8 v2, p2, 0x1

    aput p3, p1, p2

    move p2, v2

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    invoke-virtual {v3, p1, p2}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->findName([II)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-direct {p0, p1, p2, p5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->addName([III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    :cond_2
    return-object v1

    :cond_3
    const/16 v3, 0x5c

    if-eq p4, v3, :cond_6

    const-string v3, "name"

    invoke-virtual {p0, p4, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    :goto_1
    const/16 v3, 0x7f

    if-le p4, v3, :cond_d

    if-lt p5, v6, :cond_c

    array-length v3, p1

    if-lt p2, v3, :cond_4

    array-length v3, p1

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_4
    add-int/lit8 v2, p2, 0x1

    aput p3, p1, p2

    const/4 p3, 0x0

    const/4 p5, 0x0

    :goto_2
    const/16 v3, 0x800

    if-ge p4, v3, :cond_7

    shl-int/lit8 v3, p3, 0x8

    shr-int/lit8 v4, p4, 0x6

    or-int/lit16 v4, v4, 0xc0

    or-int p3, v3, v4

    add-int/lit8 p5, p5, 0x1

    move p2, v2

    :goto_3
    and-int/lit8 v3, p4, 0x3f

    or-int/lit16 p4, v3, 0x80

    move v2, p2

    :goto_4
    if-ge p5, v6, :cond_9

    add-int/lit8 p5, p5, 0x1

    shl-int/lit8 v3, p3, 0x8

    or-int p3, v3, p4

    move p2, v2

    :goto_5
    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v4, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, " in field name"

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_5
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v4

    and-int/lit16 p4, v3, 0xff

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_decodeEscaped()C

    move-result p4

    goto :goto_1

    :cond_7
    shl-int/lit8 v3, p3, 0x8

    shr-int/lit8 v4, p4, 0xc

    or-int/lit16 v4, v4, 0xe0

    or-int p3, v3, v4

    add-int/lit8 p5, p5, 0x1

    if-lt p5, v6, :cond_b

    array-length v3, p1

    if-lt v2, v3, :cond_8

    array-length v3, p1

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_8
    add-int/lit8 p2, v2, 0x1

    aput p3, p1, v2

    const/4 p3, 0x0

    const/4 p5, 0x0

    :goto_6
    shl-int/lit8 v3, p3, 0x8

    shr-int/lit8 v4, p4, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/lit16 v4, v4, 0x80

    or-int p3, v3, v4

    add-int/lit8 p5, p5, 0x1

    goto :goto_3

    :cond_9
    array-length v3, p1

    if-lt v2, v3, :cond_a

    array-length v3, p1

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_a
    add-int/lit8 p2, v2, 0x1

    aput p3, p1, v2

    move p3, p4

    const/4 p5, 0x1

    goto :goto_5

    :cond_b
    move p2, v2

    goto :goto_6

    :cond_c
    move v2, p2

    goto :goto_2

    :cond_d
    move v2, p2

    goto :goto_4
.end method

.method protected parseLongFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v11, 0x2

    const/4 v5, 0x1

    const/4 v3, 0x0

    const/4 v10, 0x4

    const/16 v9, 0x22

    sget-object v6, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->sInputCodesLatin1:[I

    const/4 v2, 0x2

    :goto_0
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int/2addr v0, v1

    if-ge v0, v10, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    move-object v0, p0

    move v4, p1

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    aget v0, v6, v4

    if-eqz v0, :cond_2

    if-ne v4, v9, :cond_1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    invoke-direct {p0, v0, v2, p1, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName([IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_2
    shl-int/lit8 v0, p1, 0x8

    or-int p1, v0, v4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    aget v0, v6, v4

    if-eqz v0, :cond_4

    if-ne v4, v9, :cond_3

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    invoke-direct {p0, v0, v2, p1, v11}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName([IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    move-object v0, p0

    move v3, p1

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_4
    shl-int/lit8 v0, p1, 0x8

    or-int p1, v0, v4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    aget v0, v6, v4

    if-eqz v0, :cond_6

    if-ne v4, v9, :cond_5

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v1, 0x3

    invoke-direct {p0, v0, v2, p1, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName([IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v5, 0x3

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_1

    :cond_6
    shl-int/lit8 v0, p1, 0x8

    or-int p1, v0, v4

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    aget v0, v6, v4

    if-eqz v0, :cond_8

    if-ne v4, v9, :cond_7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    invoke-direct {p0, v0, v2, p1, v10}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName([IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto/16 :goto_1

    :cond_7
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    move-object v0, p0

    move v3, p1

    move v5, v10

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto/16 :goto_1

    :cond_8
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    array-length v0, v0

    if-lt v2, v0, :cond_9

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    invoke-static {v0, v2}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->growArrayBy([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    :cond_9
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    add-int/lit8 v7, v2, 0x1

    aput p1, v0, v2

    move p1, v4

    move v2, v7

    goto/16 :goto_0
.end method

.method protected final parseMediumFieldName(I[I)Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/16 v4, 0x22

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    aget v1, p2, v0

    if-eqz v1, :cond_1

    if-ne v0, v4, :cond_0

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    :goto_0
    return-object v1

    :cond_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v0, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_1
    shl-int/lit8 v1, p1, 0x8

    or-int p1, v1, v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    aget v1, p2, v0

    if-eqz v1, :cond_3

    if-ne v0, v4, :cond_2

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v0, v6}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_3
    shl-int/lit8 v1, p1, 0x8

    or-int p1, v1, v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    aget v1, p2, v0

    if-eqz v1, :cond_5

    if-ne v0, v4, :cond_4

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_4
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v0, v7}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_5
    shl-int/lit8 v1, p1, 0x8

    or-int p1, v1, v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    aget v1, p2, v0

    if-eqz v1, :cond_7

    if-ne v0, v4, :cond_6

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->findName(III)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_6
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    invoke-direct {p0, v1, p1, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseFieldName(IIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto :goto_0

    :cond_7
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    const/4 v2, 0x0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quad1:I

    aput v3, v1, v2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    aput p1, v1, v5

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseLongFieldName(I)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v1

    goto/16 :goto_0
.end method

.method protected final parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v11, 0x39

    const/16 v8, 0x2d

    const/4 v0, 0x1

    const/16 v10, 0x30

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v1

    const/4 v2, 0x0

    if-ne p1, v8, :cond_2

    move v4, v0

    :goto_0
    if-eqz v4, :cond_3

    add-int/lit8 v7, v2, 0x1

    aput-char v8, v1, v2

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v3, v8, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMoreGuaranteed()V

    :cond_0
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v9, v8, 0x1

    iput v9, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v3, v3, v8

    and-int/lit16 p1, v3, 0xff

    if-lt p1, v10, :cond_1

    if-le p1, v11, :cond_4

    :cond_1
    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_handleInvalidNumberStart(IZ)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    move v2, v7

    :goto_1
    return-object v0

    :cond_2
    const/4 v4, 0x0

    goto :goto_0

    :cond_3
    move v7, v2

    :cond_4
    if-ne p1, v10, :cond_5

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_verifyNoLeadingZeroes()I

    move-result p1

    :cond_5
    add-int/lit8 v2, v7, 0x1

    int-to-char v0, p1

    aput-char v0, v1, v7

    const/4 v5, 0x1

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    array-length v3, v1

    add-int v6, v0, v3

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-le v6, v0, :cond_6

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    :cond_6
    :goto_2
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    if-lt v0, v6, :cond_7

    invoke-direct {p0, v1, v2, v4, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parserNumber2([CIZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v8, v3, 0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v3

    and-int/lit16 p1, v0, 0xff

    if-lt p1, v10, :cond_8

    if-le p1, v11, :cond_a

    :cond_8
    const/16 v0, 0x2e

    if-eq p1, v0, :cond_9

    const/16 v0, 0x65

    if-eq p1, v0, :cond_9

    const/16 v0, 0x45

    if-ne p1, v0, :cond_b

    :cond_9
    move-object v0, p0

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_parseFloatText([CIIZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :cond_a
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v7, v2, 0x1

    int-to-char v0, p1

    aput-char v0, v1, v2

    move v2, v7

    goto :goto_2

    :cond_b
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v0, v2}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->resetInt(ZI)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1
.end method

.method public releaseBuffered(Ljava/io/OutputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    sub-int v0, v2, v3

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    invoke-virtual {p1, v2, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0
.end method

.method public setCodec(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-void
.end method

.method protected slowParseFieldName()Lcom/flurry/org/codehaus/jackson/sym/Name;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v2, 0x0

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->loadMore()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ": was expecting closing \'\"\' for name"

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputBuffer:[B

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_inputPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    const/16 v0, 0x22

    if-ne v4, v0, :cond_1

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->getEmptyName()Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->_quadBuffer:[I

    move-object v0, p0

    move v3, v2

    move v5, v2

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/Utf8StreamParser;->parseEscapedFieldName([IIIII)Lcom/flurry/org/codehaus/jackson/sym/Name;

    move-result-object v0

    goto :goto_0
.end method
