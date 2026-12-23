.class public Lcom/dchoc/parser/XmlParser;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/parser/IParser;


# instance fields
.field private mData:[B

.field private mHandler:Lcom/dchoc/parser/IParserHandler;

.field private mStop:Z


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/parser/XmlParser;->mData:[B

    return-void
.end method


# virtual methods
.method public start(Lcom/dchoc/parser/IParserHandler;)V
    .locals 4

    iput-object p1, p0, Lcom/dchoc/parser/XmlParser;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v0, p0, Lcom/dchoc/parser/XmlParser;->mData:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/parser/XmlParser;->mData:[B

    array-length v0, v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v2, p0, Lcom/dchoc/parser/XmlParser;->mData:[B

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance v2, Lorg/xml/sax/InputSource;

    invoke-direct {v2, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    new-instance v1, Lcom/dchoc/parser/SAXEventHandler;

    iget-object v3, p0, Lcom/dchoc/parser/XmlParser;->mHandler:Lcom/dchoc/parser/IParserHandler;

    invoke-direct {v1, p0, v3}, Lcom/dchoc/parser/SAXEventHandler;-><init>(Lcom/dchoc/parser/IParser;Lcom/dchoc/parser/IParserHandler;)V

    invoke-virtual {v0, v2, v1}, Ljavax/xml/parsers/SAXParser;->parse(Lorg/xml/sax/InputSource;Lorg/xml/sax/helpers/DefaultHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/parser/XmlParser;->mStop:Z

    return-void
.end method
