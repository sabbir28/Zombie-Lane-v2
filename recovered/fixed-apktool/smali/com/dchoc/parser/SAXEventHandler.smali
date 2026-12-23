.class public Lcom/dchoc/parser/SAXEventHandler;
.super Lorg/xml/sax/helpers/DefaultHandler;


# instance fields
.field private mHandler:Lcom/dchoc/parser/IParserHandler;

.field private mParser:Lcom/dchoc/parser/IParser;


# direct methods
.method public constructor <init>(Lcom/dchoc/parser/IParser;Lcom/dchoc/parser/IParserHandler;)V
    .locals 0

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    iput-object p1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    iput-object p2, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .locals 4

    const/4 v3, 0x0

    move v0, p2

    :goto_0
    add-int v1, p2, p3

    if-ge v0, v1, :cond_0

    aget-char v1, p1, v0

    const/16 v2, 0x20

    if-eq v1, v2, :cond_1

    aget-char v1, p1, v0

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v0, v1, v2, v3, v3}, Lcom/dchoc/parser/IParserHandler;->readText(Lcom/dchoc/parser/IParser;Ljava/lang/String;II)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public endDocument()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    invoke-interface {v0, v1}, Lcom/dchoc/parser/IParserHandler;->endDocument(Lcom/dchoc/parser/IParser;)V

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    invoke-interface {v0, v1, p3}, Lcom/dchoc/parser/IParserHandler;->endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    return-void
.end method

.method public startDocument()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    invoke-interface {v0, v1}, Lcom/dchoc/parser/IParserHandler;->startDocument(Lcom/dchoc/parser/IParser;)V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 8

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    invoke-interface {v0, v1, p3}, Lcom/dchoc/parser/IParserHandler;->startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    invoke-interface {p4}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v7

    move v6, v4

    :goto_0
    if-ge v6, v7, :cond_0

    invoke-interface {p4, v6}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p4, v6}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/parser/SAXEventHandler;->mHandler:Lcom/dchoc/parser/IParserHandler;

    iget-object v1, p0, Lcom/dchoc/parser/SAXEventHandler;->mParser:Lcom/dchoc/parser/IParser;

    move v5, v4

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/parser/IParserHandler;->readAttribute(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;II)V

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .locals 0

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->printStackTrace()V

    return-void
.end method
