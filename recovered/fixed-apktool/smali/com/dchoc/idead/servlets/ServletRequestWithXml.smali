.class public Lcom/dchoc/idead/servlets/ServletRequestWithXml;
.super Lcom/dchoc/idead/servlets/ServletRequest;

# interfaces
.implements Lcom/dchoc/parser/IParserHandler;


# static fields
.field public static final EMPTY_VALUE:Ljava/lang/String; = ""


# instance fields
.field private mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/servlets/ServletRequest;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public processResponse()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getSize()I

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/dchoc/parser/XmlParser;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/dchoc/parser/XmlParser;-><init>([B)V

    invoke-virtual {v1, p0}, Lcom/dchoc/parser/XmlParser;->start(Lcom/dchoc/parser/IParserHandler;)V

    :cond_0
    invoke-super {p0}, Lcom/dchoc/idead/servlets/ServletRequest;->processResponse()V

    return-void
.end method

.method public readAttribute(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    return-void
.end method

.method public readText(Lcom/dchoc/parser/IParser;Ljava/lang/String;II)V
    .locals 3

    if-ge p3, p4, :cond_0

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iget-object v1, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    iput-object p2, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    return-void
.end method

.method public startDocument(Lcom/dchoc/parser/IParser;)V
    .locals 0

    return-void
.end method

.method public startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->mValue:Ljava/lang/String;

    return-void
.end method
