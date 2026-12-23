.class public Lcom/flurry/org/codehaus/jackson/JsonFactory;
.super Ljava/lang/Object;
.source "JsonFactory.java"

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/Versioned;


# static fields
.field static final DEFAULT_GENERATOR_FEATURE_FLAGS:I

.field static final DEFAULT_PARSER_FEATURE_FLAGS:I

.field public static final FORMAT_NAME_JSON:Ljava/lang/String; = "JSON"

.field protected static final _recyclerRef:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Ljava/lang/ref/SoftReference",
            "<",
            "Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field protected _characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

.field protected _generatorFeatures:I

.field protected _inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

.field protected _objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

.field protected _outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

.field protected _parserFeatures:I

.field protected _rootByteSymbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

.field protected _rootCharSymbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->collectDefaults()I

    move-result v0

    sput v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->DEFAULT_PARSER_FEATURE_FLAGS:I

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;->collectDefaults()I

    move-result v0

    sput v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->DEFAULT_GENERATOR_FEATURE_FLAGS:I

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_recyclerRef:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;-><init>(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->createRoot()Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootCharSymbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-static {}, Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;->createRoot()Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootByteSymbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    sget v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->DEFAULT_PARSER_FEATURE_FLAGS:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    sget v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->DEFAULT_GENERATOR_FEATURE_FLAGS:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-void
.end method


# virtual methods
.method protected _createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/io/IOContext;

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_getBufferRecycler()Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/IOContext;-><init>(Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;Ljava/lang/Object;Z)V

    return-object v0
.end method

.method protected _createJsonGenerator(Ljava/io/Writer;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/impl/WriterBasedGenerator;

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    invoke-direct {v0, p2, v1, v2, p1}, Lcom/flurry/org/codehaus/jackson/impl/WriterBasedGenerator;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;ILcom/flurry/org/codehaus/jackson/ObjectCodec;Ljava/io/Writer;)V

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/WriterBasedGenerator;->setCharacterEscapes(Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    :cond_0
    return-object v0
.end method

.method protected _createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;

    invoke-direct {v0, p2, p1}, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;)V

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootByteSymbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootCharSymbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;->constructParser(ILcom/flurry/org/codehaus/jackson/ObjectCodec;Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    return-object v0
.end method

.method protected _createJsonParser(Ljava/io/Reader;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootCharSymbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->CANONICALIZE_FIELD_NAMES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v3

    sget-object v5, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->INTERN_FIELD_NAMES:Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;

    invoke-virtual {p0, v5}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z

    move-result v5

    invoke-virtual {v1, v3, v5}, Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;->makeChild(ZZ)Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    move-result-object v5

    move-object v1, p2

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/impl/ReaderBasedParser;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;ILjava/io/Reader;Lcom/flurry/org/codehaus/jackson/ObjectCodec;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)V

    return-object v0
.end method

.method protected _createJsonParser([BIILcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;

    invoke-direct {v0, p4, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;[BII)V

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootByteSymbols:Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_rootCharSymbols:Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;->constructParser(ILcom/flurry/org/codehaus/jackson/ObjectCodec;Lcom/flurry/org/codehaus/jackson/sym/BytesToNameCanonicalizer;Lcom/flurry/org/codehaus/jackson/sym/CharsToNameCanonicalizer;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    return-object v0
.end method

.method protected _createUTF8JsonGenerator(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8Generator;

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    invoke-direct {v0, p2, v1, v2, p1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8Generator;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;ILcom/flurry/org/codehaus/jackson/ObjectCodec;Ljava/io/OutputStream;)V

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/impl/Utf8Generator;->setCharacterEscapes(Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    :cond_0
    return-object v0
.end method

.method protected _createWriter(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/JsonEncoding;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Ljava/io/Writer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonEncoding;->UTF8:Lcom/flurry/org/codehaus/jackson/JsonEncoding;

    if-ne p2, v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;

    invoke-direct {v0, p3, p1}, Lcom/flurry/org/codehaus/jackson/io/UTF8Writer;-><init>(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/OutputStream;)V

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonEncoding;->getJavaName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public _getBufferRecycler()Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;
    .locals 4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_recyclerRef:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/SoftReference;

    if-nez v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;-><init>()V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_recyclerRef:Ljava/lang/ThreadLocal;

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    return-object v0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/util/BufferRecycler;

    move-object v0, v2

    goto :goto_0
.end method

.method protected _optimizedStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v1, "file"

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    :goto_0
    return-object v1

    :cond_1
    invoke-virtual {p1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_0
.end method

.method public final configure(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;Z)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->enable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    :goto_0
    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->disable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    goto :goto_0
.end method

.method public final configure(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;Z)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->enable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    :goto_0
    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->disable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    goto :goto_0
.end method

.method public createJsonGenerator(Ljava/io/File;Lcom/flurry/org/codehaus/jackson/JsonEncoding;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->setEncoding(Lcom/flurry/org/codehaus/jackson/JsonEncoding;)V

    sget-object v3, Lcom/flurry/org/codehaus/jackson/JsonEncoding;->UTF8:Lcom/flurry/org/codehaus/jackson/JsonEncoding;

    if-ne p2, v3, :cond_1

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    invoke-virtual {v3, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object v1

    :cond_0
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createUTF8JsonGenerator(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v3

    :goto_0
    return-object v3

    :cond_1
    invoke-virtual {p0, v1, p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createWriter(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/JsonEncoding;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Ljava/io/Writer;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    invoke-virtual {v3, v0, v2}, Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/Writer;)Ljava/io/Writer;

    move-result-object v2

    :cond_2
    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonGenerator(Ljava/io/Writer;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v3

    goto :goto_0
.end method

.method public createJsonGenerator(Ljava/io/OutputStream;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/flurry/org/codehaus/jackson/JsonEncoding;->UTF8:Lcom/flurry/org/codehaus/jackson/JsonEncoding;

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonGenerator(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/JsonEncoding;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v0

    return-object v0
.end method

.method public createJsonGenerator(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/JsonEncoding;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/flurry/org/codehaus/jackson/io/IOContext;->setEncoding(Lcom/flurry/org/codehaus/jackson/JsonEncoding;)V

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonEncoding;->UTF8:Lcom/flurry/org/codehaus/jackson/JsonEncoding;

    if-ne p2, v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    invoke-virtual {v2, v0, p1}, Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createUTF8JsonGenerator(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_1
    invoke-virtual {p0, p1, p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createWriter(Ljava/io/OutputStream;Lcom/flurry/org/codehaus/jackson/JsonEncoding;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Ljava/io/Writer;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    invoke-virtual {v2, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/Writer;)Ljava/io/Writer;

    move-result-object v1

    :cond_2
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonGenerator(Ljava/io/Writer;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v2

    goto :goto_0
.end method

.method public createJsonGenerator(Ljava/io/Writer;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    invoke-virtual {v1, v0, p1}, Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/Writer;)Ljava/io/Writer;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonGenerator(Ljava/io/Writer;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v1

    return-object v1
.end method

.method public createJsonParser(Ljava/io/File;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v2, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v1

    :cond_0
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    return-object v2
.end method

.method public createJsonParser(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v1, v0, p1}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v1

    return-object v1
.end method

.method public createJsonParser(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v1, v0, p1}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/Reader;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v1

    return-object v1
.end method

.method public createJsonParser(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v2, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v1

    :cond_0
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/Reader;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    return-object v2
.end method

.method public createJsonParser(Ljava/net/URL;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_optimizedStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v2, v0, v1}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v1

    :cond_0
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    return-object v2
.end method

.method public createJsonParser([B)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    array-length v3, p1

    invoke-virtual {v2, v0, p1, v4, v3}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;[BII)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_0
    array-length v2, p1

    invoke-virtual {p0, p1, v4, v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser([BIILcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    goto :goto_0
.end method

.method public createJsonParser([BII)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;
        }
    .end annotation

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createContext(Ljava/lang/Object;Z)Lcom/flurry/org/codehaus/jackson/io/IOContext;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    invoke-virtual {v2, v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/InputDecorator;->decorate(Lcom/flurry/org/codehaus/jackson/io/IOContext;[BII)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser(Ljava/io/InputStream;Lcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_createJsonParser([BIILcom/flurry/org/codehaus/jackson/io/IOContext;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    goto :goto_0
.end method

.method public disable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;->getMask()I

    move-result v1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    return-object p0
.end method

.method public disable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->getMask()I

    move-result v1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    return-object p0
.end method

.method public final disableGeneratorFeature(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->disable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public final disableParserFeature(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->disable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public enable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;->getMask()I

    move-result v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    return-object p0
.end method

.method public enable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->getMask()I

    move-result v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    return-object p0
.end method

.method public final enableGeneratorFeature(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->enable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public final enableParserFeature(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->enable(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public getCharacterEscapes()Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    return-object v0
.end method

.method public getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-object v0
.end method

.method public getFormatName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/flurry/org/codehaus/jackson/JsonFactory;

    if-ne v0, v1, :cond_0

    const-string v0, "JSON"

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getInputDecorator()Lcom/flurry/org/codehaus/jackson/io/InputDecorator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    return-object v0
.end method

.method public getOutputDecorator()Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    return-object v0
.end method

.method public hasFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor;)Lcom/flurry/org/codehaus/jackson/format/MatchStrength;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/flurry/org/codehaus/jackson/JsonFactory;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->hasJSONFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor;)Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected hasJSONFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor;)Lcom/flurry/org/codehaus/jackson/format/MatchStrength;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/flurry/org/codehaus/jackson/impl/ByteSourceBootstrapper;->hasJSONFormat(Lcom/flurry/org/codehaus/jackson/format/InputAccessor;)Lcom/flurry/org/codehaus/jackson/format/MatchStrength;

    move-result-object v0

    return-object v0
.end method

.method public final isEnabled(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Z
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_generatorFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;->getMask()I

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final isEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->getMask()I

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final isGeneratorFeatureEnabled(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Z

    move-result v0

    return v0
.end method

.method public final isParserFeatureEnabled(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;)Z
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_parserFeatures:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;->getMask()I

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setCharacterEscapes(Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_characterEscapes:Lcom/flurry/org/codehaus/jackson/io/CharacterEscapes;

    return-object p0
.end method

.method public setCodec(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_objectCodec:Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    return-object p0
.end method

.method public final setGeneratorFeature(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->configure(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;Z)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public setInputDecorator(Lcom/flurry/org/codehaus/jackson/io/InputDecorator;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_inputDecorator:Lcom/flurry/org/codehaus/jackson/io/InputDecorator;

    return-object p0
.end method

.method public setOutputDecorator(Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;)Lcom/flurry/org/codehaus/jackson/JsonFactory;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/JsonFactory;->_outputDecorator:Lcom/flurry/org/codehaus/jackson/io/OutputDecorator;

    return-object p0
.end method

.method public final setParserFeature(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;Z)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->configure(Lcom/flurry/org/codehaus/jackson/JsonParser$Feature;Z)Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method public version()Lcom/flurry/org/codehaus/jackson/Version;
    .locals 1

    const-class v0, Lcom/flurry/org/codehaus/jackson/impl/Utf8Generator;

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/util/VersionUtil;->versionFor(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/Version;

    move-result-object v0

    return-object v0
.end method
