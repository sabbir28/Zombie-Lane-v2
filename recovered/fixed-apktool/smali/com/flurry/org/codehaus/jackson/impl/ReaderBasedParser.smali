.class public final Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;
.super Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;
.source "ReaderBasedParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;
    }
.end annotation


# instance fields
.field protected _inputBuffer:[C

.field protected _objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

.field protected _reader:Ljava/io/Reader;

.field protected final _symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

.field protected _tokenIncomplete:Z


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;ILjava/io/Reader;Lcom/flurry/org/codehaus/jackson/ObjectCodec;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->allocTokenBuffer()[C

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    return-void
.end method

.method private final _nextAfterName()Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 4

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object v0

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0
.end method

.method private _parseFieldName2(III)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int/2addr v11, p1

    invoke-virtual {v9, v10, p1, v11}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->resetWithShared([CII)V

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v9}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v4

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v9}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v5

    :goto_0
    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v9, v10, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v9

    if-nez v9, :cond_0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, ": was expecting closing \'"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    int-to-char v10, p3

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\' for name"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v11, v10, 0x1

    iput v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v1, v9, v10

    move v2, v1

    const/16 v9, 0x5c

    if-gt v2, v9, :cond_1

    const/16 v9, 0x5c

    if-ne v2, v9, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeEscaped()C

    move-result v1

    :cond_1
    :goto_1
    mul-int/lit8 v9, p2, 0x1f

    add-int p2, v9, v2

    add-int/lit8 v6, v5, 0x1

    aput-char v1, v4, v5

    array-length v9, v4

    if-lt v6, v9, :cond_4

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v9}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v4

    const/4 v5, 0x0

    goto :goto_0

    :cond_2
    if-gt v2, p3, :cond_1

    if-ne v2, p3, :cond_3

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v9, v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextBuffer()[C

    move-result-object v0

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextOffset()I

    move-result v7

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->size()I

    move-result v3

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-virtual {v9, v0, v7, v3, p2}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v9

    return-object v9

    :cond_3
    const/16 v9, 0x20

    if-ge v2, v9, :cond_1

    const-string v9, "name"

    invoke-virtual {p0, v2, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    goto :goto_1

    :cond_4
    move v5, v6

    goto :goto_0
.end method

.method private _parseUnusualFieldName2(II[I)Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    iget-object v12, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v13, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int/2addr v13, p1

    invoke-virtual {v11, v12, p1, v13}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->resetWithShared([CII)V

    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v11}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v6

    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v11}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v7

    move-object/from16 v0, p3

    array-length v5, v0

    :goto_0
    iget v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v12, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v11, v12, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v11

    if-nez v11, :cond_1

    :cond_0
    :goto_1
    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v11, v7}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v10}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextBuffer()[C

    move-result-object v1

    invoke-virtual {v10}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getTextOffset()I

    move-result v9

    invoke-virtual {v10}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->size()I

    move-result v4

    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    move/from16 v0, p2

    invoke-virtual {v11, v1, v9, v4, v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v11

    return-object v11

    :cond_1
    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v12, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v11, v12

    move v3, v2

    if-gt v3, v5, :cond_3

    aget v11, p3, v3

    if-nez v11, :cond_0

    :cond_2
    iget v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v11, v11, 0x1

    iput v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    mul-int/lit8 v11, p2, 0x1f

    add-int p2, v11, v3

    add-int/lit8 v8, v7, 0x1

    aput-char v2, v6, v7

    array-length v11, v6

    if-lt v8, v11, :cond_4

    iget-object v11, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v11}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v6

    const/4 v7, 0x0

    goto :goto_0

    :cond_3
    invoke-static {v2}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v11

    if-nez v11, :cond_2

    goto :goto_1

    :cond_4
    move v7, v8

    goto :goto_0
.end method

.method private final _skipCComment()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x2a

    :cond_0
    :goto_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v1, v2

    if-gt v0, v4, :cond_0

    if-ne v0, v4, :cond_4

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-nez v1, :cond_3

    :cond_2
    const-string v1, " in a comment"

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :goto_1
    return-void

    :cond_3
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v1, v1, v2

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    goto :goto_1

    :cond_4
    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipLF()V

    goto :goto_0

    :cond_5
    const/16 v1, 0xd

    if-ne v0, v1, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCR()V

    goto :goto_0

    :cond_6
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwInvalidSpace(I)V

    goto :goto_0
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

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "maybe a (non-standard) comment? (not recognized as one since Feature \'ALLOW_COMMENTS\' not enabled for parser)"

    invoke-virtual {p0, v4, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, " in a comment"

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v1, v2

    if-ne v0, v4, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCppComment()V

    :goto_0
    return-void

    :cond_2
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_3

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCComment()V

    goto :goto_0

    :cond_3
    const-string/jumbo v1, "was expecting either \'*\' or \'/\' for a comment"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private final _skipCppComment()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    :cond_0
    :goto_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v1, v2

    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipLF()V

    :cond_2
    :goto_1
    return-void

    :cond_3
    const/16 v1, 0xd

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCR()V

    goto :goto_1

    :cond_4
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwInvalidSpace(I)V

    goto :goto_0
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
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v1, v2

    if-le v0, v4, :cond_3

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_2

    return v0

    :cond_2
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipComment()V

    goto :goto_0

    :cond_3
    if-eq v0, v4, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipLF()V

    goto :goto_0

    :cond_4
    const/16 v1, 0xd

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCR()V

    goto :goto_0

    :cond_5
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwInvalidSpace(I)V

    goto :goto_0

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected end-of-input within/between "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " entries"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_constructError(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParseException;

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
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v1, v2

    if-le v0, v4, :cond_2

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_6

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipComment()V

    goto :goto_0

    :cond_2
    if-eq v0, v4, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipLF()V

    goto :goto_0

    :cond_3
    const/16 v1, 0xd

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipCR()V

    goto :goto_0

    :cond_4
    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwInvalidSpace(I)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleEOF()V

    const/4 v0, -0x1

    :cond_6
    return v0
.end method

.method private final _verifyNoLeadingZeroes()C
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v4, 0x39

    const/16 v1, 0x30

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v2

    if-nez v2, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v2, v3

    if-lt v0, v1, :cond_2

    if-le v0, v4, :cond_3

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NUMERIC_LEADING_ZEROS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "Leading zeroes not allowed"

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportInvalidNumber(Ljava/lang/String;)V

    :cond_4
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    if-ne v0, v1, :cond_0

    :cond_5
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v2, v3, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_6
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v2, v3

    if-lt v0, v1, :cond_7

    if-le v0, v4, :cond_8

    :cond_7
    move v0, v1

    goto :goto_0

    :cond_8
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    if-eq v0, v1, :cond_5

    goto :goto_0
.end method

.method private final parseNumberText2(Z)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v13, 0x2d

    const/16 v12, 0x39

    const/16 v11, 0x30

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    if-eqz p1, :cond_0

    add-int/lit8 v7, v6, 0x1

    aput-char v13, v5, v6

    move v6, v7

    :cond_0
    const/4 v4, 0x0

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v8, v9, :cond_d

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    :goto_0
    if-ne v0, v11, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_verifyNoLeadingZeroes()C

    move-result v0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-lt v0, v11, :cond_17

    if-gt v0, v12, :cond_17

    add-int/lit8 v4, v4, 0x1

    array-length v8, v5

    if-lt v6, v8, :cond_2

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_2
    add-int/lit8 v7, v6, 0x1

    aput-char v0, v5, v6

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v8, v9, :cond_e

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v8

    if-nez v8, :cond_e

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_2
    if-nez v4, :cond_3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Missing integer part (next char "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_getCharDesc(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportInvalidNumber(Ljava/lang/String;)V

    :cond_3
    const/4 v3, 0x0

    const/16 v8, 0x2e

    if-ne v0, v8, :cond_16

    add-int/lit8 v6, v7, 0x1

    aput-char v0, v5, v7

    :goto_3
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v8, v9, :cond_f

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v8

    if-nez v8, :cond_f

    const/4 v1, 0x1

    :cond_4
    if-nez v3, :cond_5

    const-string v8, "Decimal point not followed by a digit"

    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_5
    :goto_4
    const/4 v2, 0x0

    const/16 v8, 0x65

    if-eq v0, v8, :cond_6

    const/16 v8, 0x45

    if-ne v0, v8, :cond_b

    :cond_6
    array-length v8, v5

    if-lt v6, v8, :cond_7

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_7
    add-int/lit8 v7, v6, 0x1

    aput-char v0, v5, v6

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v8, v9, :cond_11

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    :goto_5
    if-eq v0, v13, :cond_8

    const/16 v8, 0x2b

    if-ne v0, v8, :cond_15

    :cond_8
    array-length v8, v5

    if-lt v7, v8, :cond_14

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :goto_6
    add-int/lit8 v7, v6, 0x1

    aput-char v0, v5, v6

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v8, v9, :cond_12

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    :goto_7
    move v6, v7

    :goto_8
    if-gt v0, v12, :cond_a

    if-lt v0, v11, :cond_a

    add-int/lit8 v2, v2, 0x1

    array-length v8, v5

    if-lt v6, v8, :cond_9

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_9
    add-int/lit8 v7, v6, 0x1

    aput-char v0, v5, v6

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v8, v9, :cond_13

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v8

    if-nez v8, :cond_13

    const/4 v1, 0x1

    move v6, v7

    :cond_a
    if-nez v2, :cond_b

    const-string v8, "Exponent indicator not followed by a digit"

    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_b
    if-nez v1, :cond_c

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v8, v8, -0x1

    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    :cond_c
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8, v6}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {p0, p1, v4, v3, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reset(ZIII)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v8

    return-object v8

    :cond_d
    const-string v8, "No digit following minus sign"

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getNextChar(Ljava/lang/String;)C

    move-result v0

    goto/16 :goto_0

    :cond_e
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    move v6, v7

    goto/16 :goto_1

    :cond_f
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    if-lt v0, v11, :cond_4

    if-gt v0, v12, :cond_4

    add-int/lit8 v3, v3, 0x1

    array-length v8, v5

    if-lt v6, v8, :cond_10

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v5

    const/4 v6, 0x0

    :cond_10
    add-int/lit8 v7, v6, 0x1

    aput-char v0, v5, v6

    move v6, v7

    goto/16 :goto_3

    :cond_11
    const-string v8, "expected a digit for number exponent"

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getNextChar(Ljava/lang/String;)C

    move-result v0

    goto/16 :goto_5

    :cond_12
    const-string v8, "expected a digit for number exponent"

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getNextChar(Ljava/lang/String;)C

    move-result v0

    goto :goto_7

    :cond_13
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v10, v9, 0x1

    iput v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v8, v9

    move v6, v7

    goto/16 :goto_8

    :cond_14
    move v6, v7

    goto/16 :goto_6

    :cond_15
    move v6, v7

    goto/16 :goto_8

    :cond_16
    move v6, v7

    goto/16 :goto_4

    :cond_17
    move v7, v6

    goto/16 :goto_2
.end method


# virtual methods
.method protected _closeInput()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->isResourceManaged()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->AUTO_CLOSE_SOURCE:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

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

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_getByteArrayBuilder()Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    move-result-object v1

    :cond_0
    :goto_0
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v4, v5, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMoreGuaranteed()V

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v4, v5

    const/16 v4, 0x20

    if-le v2, v4, :cond_0

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(C)I

    move-result v0

    if-gez v0, :cond_3

    if-ne v2, v8, :cond_2

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v4

    :goto_1
    return-object v4

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;CI)I

    move-result v0

    if-ltz v0, :cond_0

    :cond_3
    move v3, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v4, v5, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMoreGuaranteed()V

    :cond_4
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v4, v5

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(C)I

    move-result v0

    if-gez v0, :cond_5

    const/4 v4, 0x1

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;CI)I

    move-result v0

    :cond_5
    shl-int/lit8 v4, v3, 0x6

    or-int v3, v4, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v4, v5, :cond_6

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMoreGuaranteed()V

    :cond_6
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v4, v5

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(C)I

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

    invoke-virtual {p0, p1, v2, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;CI)I

    move-result v0

    :cond_8
    if-ne v0, v7, :cond_b

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v4, v5, :cond_9

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMoreGuaranteed()V

    :cond_9
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v4, v5

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->usesPaddingChar(C)Z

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

    invoke-virtual {p0, p1, v2, v9, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportInvalidBase64Char(Lcom/flurry/org/codehaus/jackson/Base64Variant;IILjava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v4

    throw v4

    :cond_a
    shr-int/lit8 v3, v3, 0x4

    invoke-virtual {v1, v3}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->append(I)V

    goto/16 :goto_0

    :cond_b
    shl-int/lit8 v4, v3, 0x6

    or-int v3, v4, v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v4, v5, :cond_c

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMoreGuaranteed()V

    :cond_c
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v4, v5

    invoke-virtual {p1, v2}, Lcom/flurry/org/codehaus/jackson/Base64Variant;->decodeBase64Char(C)I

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
    invoke-virtual {p0, p1, v2, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64Escape(Lcom/flurry/org/codehaus/jackson/Base64Variant;CI)I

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

.method protected final _decodeEscaped()C
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, " in character escape sequence"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v5, v6

    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleUnrecognizedCharacterEscape(C)C

    move-result v0

    :goto_0
    :sswitch_0
    return v0

    :sswitch_1
    const/16 v0, 0x8

    goto :goto_0

    :sswitch_2
    const/16 v0, 0x9

    goto :goto_0

    :sswitch_3
    const/16 v0, 0xa

    goto :goto_0

    :sswitch_4
    const/16 v0, 0xc

    goto :goto_0

    :sswitch_5
    const/16 v0, 0xd

    goto :goto_0

    :sswitch_6
    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_1
    const/4 v5, 0x4

    if-ge v3, v5, :cond_3

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v5, v6, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, " in character escape sequence"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_1
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v1, v5, v6

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->charToHex(I)I

    move-result v2

    if-gez v2, :cond_2

    const-string v5, "expected a hex-digit for character escape sequence"

    invoke-virtual {p0, v1, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_2
    shl-int/lit8 v5, v4, 0x4

    or-int v4, v5, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    int-to-char v0, v4

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x22 -> :sswitch_0
        0x2f -> :sswitch_0
        0x5c -> :sswitch_0
        0x62 -> :sswitch_1
        0x66 -> :sswitch_4
        0x6e -> :sswitch_3
        0x72 -> :sswitch_5
        0x74 -> :sswitch_2
        0x75 -> :sswitch_6
    .end sparse-switch
.end method

.method protected _finishString()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v4, v2, :cond_2

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeLatin1()[I

    move-result-object v1

    array-length v3, v1

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    aget-char v0, v5, v4

    if-ge v0, v3, :cond_1

    aget v5, v1, v0

    if-eqz v5, :cond_1

    const/16 v5, 0x22

    if-ne v0, v5, :cond_2

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int v8, v4, v8

    invoke-virtual {v5, v6, v7, v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->resetWithShared([CII)V

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    :goto_0
    return-void

    :cond_1
    add-int/lit8 v4, v4, 0x1

    if-lt v4, v2, :cond_0

    :cond_2
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int v8, v4, v8

    invoke-virtual {v5, v6, v7, v8}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->resetWithCopy([CII)V

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString2()V

    goto :goto_0
.end method

.method protected _finishString2()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v9, 0x5c

    const/16 v8, 0x22

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v2

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v3

    :goto_0
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, ": was expecting closing quote for a string value"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v5, v6

    move v1, v0

    if-gt v1, v9, :cond_1

    if-ne v1, v9, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeEscaped()C

    move-result v0

    :cond_1
    :goto_1
    array-length v5, v2

    if-lt v3, v5, :cond_2

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    const/4 v3, 0x0

    :cond_2
    add-int/lit8 v4, v3, 0x1

    aput-char v0, v2, v3

    move v3, v4

    goto :goto_0

    :cond_3
    if-gt v1, v8, :cond_1

    if-ne v1, v8, :cond_4

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5, v3}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_4
    const/16 v5, 0x20

    if-ge v1, v5, :cond_1

    const-string/jumbo v5, "string value"

    invoke-virtual {p0, v1, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    goto :goto_1
.end method

.method protected final _getText2(Lcom/flurry/org/codehaus/jackson/JsonToken;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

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

.method protected final _handleApostropheValue()Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v9, 0x5c

    const/16 v8, 0x27

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->emptyAndGetCurrentSegment()[C

    move-result-object v2

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v3

    :goto_0
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, ": was expecting closing quote for a string value"

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v5, v6

    move v1, v0

    if-gt v1, v9, :cond_1

    if-ne v1, v9, :cond_3

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeEscaped()C

    move-result v0

    :cond_1
    :goto_1
    array-length v5, v2

    if-lt v3, v5, :cond_2

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    const/4 v3, 0x0

    :cond_2
    add-int/lit8 v4, v3, 0x1

    aput-char v0, v2, v3

    move v3, v4

    goto :goto_0

    :cond_3
    if-gt v1, v8, :cond_1

    if-ne v1, v8, :cond_4

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v5, v3}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->setCurrentLength(I)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object v5

    :cond_4
    const/16 v5, 0x20

    if-ge v1, v5, :cond_1

    const-string/jumbo v5, "string value"

    invoke-virtual {p0, v1, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    goto :goto_1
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

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v5, v6, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOFInValue()V

    :cond_0
    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char p1, v5, v6

    const/16 v5, 0x4e

    if-ne p1, v5, :cond_5

    if-eqz p2, :cond_1

    const-string v0, "-INF"

    :goto_0
    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-eqz p2, :cond_2

    :goto_1
    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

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

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportError(Ljava/lang/String;)V

    :cond_4
    :goto_3
    const-string v1, "expected digit (0-9) to follow minus sign, for valid numeric value"

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    const/4 v1, 0x0

    goto :goto_2

    :cond_5
    const/16 v5, 0x6e

    if-ne p1, v5, :cond_4

    if-eqz p2, :cond_6

    const-string v0, "-Infinity"

    :goto_4
    invoke-virtual {p0, v0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v5

    if-eqz v5, :cond_8

    if-eqz p2, :cond_7

    :goto_5
    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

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

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportError(Ljava/lang/String;)V

    goto :goto_3
.end method

.method protected final _handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;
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

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :sswitch_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_SINGLE_QUOTES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleApostropheValue()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :sswitch_1
    const-string v0, "NaN"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_NON_NUMERIC_NUMBERS:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "NaN"

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->resetAsNaN(Ljava/lang/String;D)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "Non-standard token \'NaN\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportError(Ljava/lang/String;)V

    goto :goto_0

    :sswitch_2
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOFInValue()V

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleInvalidNumberStart(IZ)Lcom/flurry/org/codehaus/jackson/JsonToken;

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

.method protected final _handleUnusualFieldName(I)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v8, 0x27

    if-ne p1, v8, :cond_0

    sget-object v8, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_SINGLE_QUOTES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parseApostropheFieldName()Ljava/lang/String;

    move-result-object v8

    :goto_0
    return-object v8

    :cond_0
    sget-object v8, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->ALLOW_UNQUOTED_FIELD_NAMES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v8

    if-nez v8, :cond_1

    const-string/jumbo v8, "was expecting double-quote to start field name"

    invoke-virtual {p0, p1, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeLatin1JsNames()[I

    move-result-object v1

    array-length v5, v1

    if-ge p1, v5, :cond_6

    aget v8, v1, p1

    if-nez v8, :cond_5

    const/16 v8, 0x30

    if-lt p1, v8, :cond_2

    const/16 v8, 0x39

    if-le p1, v8, :cond_5

    :cond_2
    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_3

    const-string/jumbo v8, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name"

    invoke-virtual {p0, p1, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_3
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    const/4 v3, 0x0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v6, v4, :cond_9

    :cond_4
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    aget-char v0, v8, v6

    if-ge v0, v5, :cond_7

    aget v8, v1, v0

    if-eqz v8, :cond_8

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v8, -0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    sub-int v10, v6, v7

    invoke-virtual {v8, v9, v7, v10, v3}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    goto :goto_1

    :cond_6
    int-to-char v8, p1

    invoke-static {v8}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v2

    goto :goto_1

    :cond_7
    int-to-char v8, v0

    invoke-static {v8}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v8

    if-nez v8, :cond_8

    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v8, -0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    sub-int v10, v6, v7

    invoke-virtual {v8, v9, v7, v10, v3}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_8
    mul-int/lit8 v8, v3, 0x1f

    add-int v3, v8, v0

    add-int/lit8 v6, v6, 0x1

    if-lt v6, v4, :cond_4

    :cond_9
    iget v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v8, -0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-direct {p0, v7, v3, v1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parseUnusualFieldName2(II[I)Ljava/lang/String;

    move-result-object v8

    goto :goto_0
.end method

.method protected final _matchToken(Ljava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :cond_0
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOFInValue()V

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v2, v2, v3

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_2

    invoke-virtual {p1, v4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\'null\', \'true\', \'false\' or NaN"

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 p2, p2, 0x1

    if-lt p2, v1, :cond_0

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v2, v3, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    :goto_0
    return-void

    :cond_4
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v2, v3

    const/16 v2, 0x30

    if-lt v0, v2, :cond_3

    const/16 v2, 0x5d

    if-eq v0, v2, :cond_3

    const/16 v2, 0x7d

    if-eq v0, v2, :cond_3

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {p1, v4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\'null\', \'true\', \'false\' or NaN"

    invoke-virtual {p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected final _parseApostropheFieldName()Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v8, 0x27

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    const/4 v2, 0x0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v5, v3, :cond_2

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeLatin1()[I

    move-result-object v1

    array-length v4, v1

    :cond_0
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    aget-char v0, v7, v5

    if-ne v0, v8, :cond_1

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v5, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    sub-int v9, v5, v6

    invoke-virtual {v7, v8, v6, v9, v2}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v7

    :goto_0
    return-object v7

    :cond_1
    if-ge v0, v4, :cond_3

    aget v7, v1, v0

    if-eqz v7, :cond_3

    :cond_2
    :goto_1
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-direct {p0, v6, v2, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parseFieldName2(III)Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_3
    mul-int/lit8 v7, v2, 0x1f

    add-int v2, v7, v0

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v3, :cond_0

    goto :goto_1
.end method

.method protected final _parseFieldName(I)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v8, 0x22

    if-eq p1, v8, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleUnusualFieldName(I)Ljava/lang/String;

    move-result-object v7

    :goto_0
    return-object v7

    :cond_0
    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    const/4 v2, 0x0

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v5, v3, :cond_3

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->getInputCodeLatin1()[I

    move-result-object v1

    array-length v4, v1

    :cond_1
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    aget-char v0, v7, v5

    if-ge v0, v4, :cond_2

    aget v7, v1, v0

    if-eqz v7, :cond_2

    if-ne v0, v8, :cond_3

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v7, v5, 0x1

    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    sub-int v9, v5, v6

    invoke-virtual {v7, v8, v6, v9, v2}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->findSymbol([CIII)Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_2
    mul-int/lit8 v7, v2, 0x1f

    add-int v2, v7, v0

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v3, :cond_1

    :cond_3
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-direct {p0, v6, v2, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parseFieldName2(III)Ljava/lang/String;

    move-result-object v7

    goto :goto_0
.end method

.method protected _releaseBuffers()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;->_releaseBuffers()V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->releaseTokenBuffer([C)V

    :cond_0
    return-void
.end method

.method protected _reportInvalidToken(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unrecognized token \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\': was expecting "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportError(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v2, v3

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method protected final _skipCR()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    :cond_1
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRow:I

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRowStart:I

    return-void
.end method

.method protected final _skipLF()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRow:I

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRowStart:I

    return-void
.end method

.method protected _skipString()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v8, 0x5c

    const/16 v7, 0x22

    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    :goto_0
    if-lt v4, v3, :cond_1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v6

    if-nez v6, :cond_0

    const-string v6, ": was expecting closing quote for a string value"

    invoke-virtual {p0, v6}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    :cond_1
    add-int/lit8 v5, v4, 0x1

    aget-char v0, v2, v4

    move v1, v0

    if-gt v1, v8, :cond_4

    if-ne v1, v8, :cond_2

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeEscaped()C

    move-result v0

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    goto :goto_0

    :cond_2
    if-gt v1, v7, :cond_4

    if-ne v1, v7, :cond_3

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    return-void

    :cond_3
    const/16 v6, 0x20

    if-ge v1, v6, :cond_4

    iput v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    const-string/jumbo v6, "string value"

    invoke-virtual {p0, v1, v6}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_throwUnquotedSpace(ILjava/lang/String;)V

    :cond_4
    move v4, v5

    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/impl/JsonParserBase;->close()V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_symbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->release()V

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

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_EMBEDDED_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current token ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") not VALUE_STRING or VALUE_EMBEDDED_OBJECT, can not access as binary"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportError(Ljava/lang/String;)V

    :cond_1
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v2, :cond_3

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64(Lcom/flurry/org/codehaus/jackson/Base64Variant;)[B

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B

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

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_constructError(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParseException;

    move-result-object v2

    throw v2

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_getByteArrayBuilder()Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0, p1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_decodeBase64(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;Lcom/flurry/org/codehaus/jackson/Base64Variant;)V

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/ByteArrayBuilder;->toByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B

    goto :goto_0
.end method

.method public getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-object v0
.end method

.method public getInputSource()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    return-object v0
.end method

.method protected getNextChar(Ljava/lang/String;)C
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->loadMore()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportInvalidEOF(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    aget-char v0, v0, v1

    return v0
.end method

.method public final getText()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1

    :cond_1
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_getText2(Lcom/flurry/org/codehaus/jackson/JsonToken;)Ljava/lang/String;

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

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v2, :cond_4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asCharArray()[C

    move-result-object v2

    :goto_0
    return-object v2

    :pswitch_0
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_ioContext:Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {v2, v1}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->allocNameCopyBuffer(I)[C

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    :cond_0
    :goto_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    invoke-virtual {v0, v4, v1, v2, v4}, Ljava/lang/String;->getChars(II[CI)V

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    array-length v2, v2

    if-ge v2, v1, :cond_0

    new-array v2, v1, [C

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopyBuffer:[C

    goto :goto_1

    :pswitch_1
    iget-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v2, :cond_3

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString()V

    :cond_3
    :pswitch_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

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

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonToken;->asCharArray()[C

    move-result-object v0

    array-length v0, v0

    :cond_0
    :goto_0
    return v0

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :pswitch_1
    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString()V

    :cond_1
    :pswitch_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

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

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return v0

    :pswitch_1
    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString()V

    :cond_1
    :pswitch_2
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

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

    iget-wide v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputProcessed:J

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputProcessed:J

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRowStart:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRowStart:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reader:Ljava/io/Reader;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    array-length v4, v4

    invoke-virtual {v2, v3, v1, v4}, Ljava/io/Reader;->read([CII)I

    move-result v0

    if-lez v0, :cond_1

    iput v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_closeInput()V

    if-nez v0, :cond_0

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Reader returned 0 characters when trying to read "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_4

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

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

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser$1;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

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

.method public nextIntValue(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getIntValue()I

    move-result p1

    :cond_0
    :goto_0
    return p1

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getIntValue()I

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

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getLongValue()J

    move-result-wide p1

    :cond_0
    :goto_0
    return-wide p1

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v1, v2, v3}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getLongValue()J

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

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_4

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nameCopied:Z

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_2

    iget-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v1, :cond_0

    iput-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_finishString()V

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    :cond_1
    :goto_0
    return-object v1

    :cond_2
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->getText()Ljava/lang/String;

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

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_numTypesValid:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v4, v5, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextAfterName()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    :goto_0
    return-object v3

    :cond_0
    iget-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipString()V

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipWSOrEnd()I

    move-result v0

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->close()V

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_2
    iget-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputProcessed:J

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputTotal:J

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRow:I

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currInputRowStart:I

    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_binaryValue:[B

    if-ne v0, v9, :cond_4

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inArray()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {p0, v0, v10}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportMismatchedEndMarker(IC)V

    :cond_3
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_4
    if-ne v0, v10, :cond_6

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {p0, v0, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportMismatchedEndMarker(IC)V

    :cond_5
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getParent()Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_0

    :cond_6
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->expectComma()Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x2c

    if-eq v0, v4, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "was expecting comma to separate "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v5}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->getTypeDesc()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " entries"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_7
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipWS()I

    move-result v0

    :cond_8
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->inObject()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parseFieldName(I)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    invoke-virtual {v4, v2}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->setCurrentName(Ljava/lang/String;)V

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipWS()I

    move-result v0

    const/16 v4, 0x3a

    if-eq v0, v4, :cond_9

    const-string/jumbo v4, "was expecting a colon to separate field name and value"

    invoke-virtual {p0, v0, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :cond_9
    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_skipWS()I

    move-result v0

    :cond_a
    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleUnexpectedValue(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    :goto_1
    if-eqz v1, :cond_d

    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_nextToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto/16 :goto_0

    :sswitch_0
    iput-boolean v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenIncomplete:Z

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_1
    if-nez v1, :cond_b

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v4, v5, v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildArrayContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    :cond_b
    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_2
    if-nez v1, :cond_c

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    iget v5, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputRow:I

    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_tokenInputCol:I

    invoke-virtual {v4, v5, v6}, Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;->createChildObjectContext(II)Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_parsingContext:Lcom/flurry/org/codehaus/jackson/impl/JsonReadContext;

    :cond_c
    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_3
    const-string v4, "expected a value"

    invoke-virtual {p0, v0, v4}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_reportUnexpectedChar(ILjava/lang/String;)V

    :sswitch_4
    const-string/jumbo v4, "true"

    invoke-virtual {p0, v4, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_5
    const-string v4, "false"

    invoke-virtual {p0, v4, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_6
    const-string v4, "null"

    invoke-virtual {p0, v4, v8}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_matchToken(Ljava/lang/String;I)V

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto :goto_1

    :sswitch_7
    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    goto :goto_1

    :cond_d
    iput-object v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_currToken:Lcom/flurry/org/codehaus/jackson/JsonToken;

    goto/16 :goto_0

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

.method protected final parseNumberText(I)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/16 v13, 0x2d

    const/4 v9, 0x1

    const/16 v12, 0x39

    const/16 v11, 0x30

    if-ne p1, v13, :cond_2

    move v5, v9

    :goto_0
    iget v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    add-int/lit8 v8, v6, -0x1

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-eqz v5, :cond_6

    iget v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-lt v6, v10, :cond_3

    :cond_0
    :goto_1
    if-eqz v5, :cond_1

    add-int/lit8 v8, v8, 0x1

    :cond_1
    iput v8, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-direct {p0, v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->parseNumberText2(Z)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v9

    :goto_2
    return-object v9

    :cond_2
    const/4 v5, 0x0

    goto :goto_0

    :cond_3
    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v7, v6, 0x1

    aget-char p1, v10, v6

    if-gt p1, v12, :cond_4

    if-ge p1, v11, :cond_5

    :cond_4
    iput v7, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    invoke-virtual {p0, p1, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_handleInvalidNumberStart(IZ)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v9

    move v6, v7

    goto :goto_2

    :cond_5
    move v6, v7

    :cond_6
    if-eq p1, v11, :cond_0

    const/4 v3, 0x1

    :goto_3
    iget v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    if-ge v6, v9, :cond_0

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v7, v6, 0x1

    aget-char p1, v9, v6

    if-lt p1, v11, :cond_7

    if-le p1, v12, :cond_8

    :cond_7
    const/4 v1, 0x0

    const/16 v9, 0x2e

    if-ne p1, v9, :cond_c

    :goto_4
    if-lt v7, v2, :cond_9

    move v6, v7

    goto :goto_1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    move v6, v7

    goto :goto_3

    :cond_9
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v6, v7, 0x1

    aget-char p1, v9, v7

    if-lt p1, v11, :cond_a

    if-le p1, v12, :cond_e

    :cond_a
    if-nez v1, :cond_b

    const-string v9, "Decimal point not followed by a digit"

    invoke-virtual {p0, p1, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_b
    move v7, v6

    :cond_c
    const/4 v0, 0x0

    const/16 v9, 0x65

    if-eq p1, v9, :cond_d

    const/16 v9, 0x45

    if-ne p1, v9, :cond_13

    :cond_d
    if-lt v7, v2, :cond_f

    move v6, v7

    goto :goto_1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    move v7, v6

    goto :goto_4

    :cond_f
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v6, v7, 0x1

    aget-char p1, v9, v7

    if-eq p1, v13, :cond_10

    const/16 v9, 0x2b

    if-ne p1, v9, :cond_14

    :cond_10
    if-ge v6, v2, :cond_0

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v7, v6, 0x1

    aget-char p1, v9, v6

    :goto_5
    if-gt p1, v12, :cond_12

    if-lt p1, v11, :cond_12

    add-int/lit8 v0, v0, 0x1

    if-lt v7, v2, :cond_11

    move v6, v7

    goto :goto_1

    :cond_11
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    add-int/lit8 v6, v7, 0x1

    aget-char p1, v9, v7

    move v7, v6

    goto :goto_5

    :cond_12
    if-nez v0, :cond_13

    const-string v9, "Exponent indicator not followed by a digit"

    invoke-virtual {p0, p1, v9}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reportUnexpectedNumberChar(ILjava/lang/String;)V

    :cond_13
    move v6, v7

    add-int/lit8 v6, v6, -0x1

    iput v6, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int v4, v6, v8

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_textBuffer:Lcom/flurry/org/codehaus/jackson/util/TextBuffer;

    iget-object v10, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    invoke-virtual {v9, v10, v8, v4}, Lcom/flurry/org/codehaus/jackson/util/TextBuffer;->resetWithShared([CII)V

    invoke-virtual {p0, v5, v3, v1, v0}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->reset(ZIII)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v9

    goto/16 :goto_2

    :cond_14
    move v7, v6

    goto :goto_5
.end method

.method public releaseBuffered(Ljava/io/Writer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputEnd:I

    iget v3, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    sub-int v0, v2, v3

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget v1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputPtr:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_inputBuffer:[C

    invoke-virtual {p1, v2, v1, v0}, Ljava/io/Writer;->write([CII)V

    goto :goto_0
.end method

.method public setCodec(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-void
.end method
