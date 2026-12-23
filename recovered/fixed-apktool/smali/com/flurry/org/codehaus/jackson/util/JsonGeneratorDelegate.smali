.class public Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;
.super Lcom/flurry/org/codehaus/jackson/JsonGenerator;
.source "JsonGeneratorDelegate.java"


# instance fields
.field protected delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    return-void
.end method


# virtual methods
.method public canUseSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->canUseSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)Z

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->close()V

    return-void
.end method

.method public copyCurrentEvent(Lcom/flurry/org/codehaus/jackson/JsonParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->copyCurrentEvent(Lcom/flurry/org/codehaus/jackson/JsonParser;)V

    return-void
.end method

.method public copyCurrentStructure(Lcom/flurry/org/codehaus/jackson/JsonParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->copyCurrentStructure(Lcom/flurry/org/codehaus/jackson/JsonParser;)V

    return-void
.end method

.method public disable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->disable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v0

    return-object v0
.end method

.method public enable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->enable(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    move-result-object v0

    return-object v0
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->flush()V

    return-void
.end method

.method public getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    move-result-object v0

    return-object v0
.end method

.method public getOutputContext()Lcom/flurry/org/codehaus/jackson/JsonStreamContext;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->getOutputContext()Lcom/flurry/org/codehaus/jackson/JsonStreamContext;

    move-result-object v0

    return-object v0
.end method

.method public getOutputTarget()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->getOutputTarget()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public isClosed()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->isClosed()Z

    move-result v0

    return v0
.end method

.method public isEnabled(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->isEnabled(Lcom/flurry/org/codehaus/jackson/JsonGenerator$Feature;)Z

    move-result v0

    return v0
.end method

.method public setCodec(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->setCodec(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    return-object p0
.end method

.method public setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    return-void
.end method

.method public useDefaultPrettyPrinter()Lcom/flurry/org/codehaus/jackson/JsonGenerator;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->useDefaultPrettyPrinter()Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    return-object p0
.end method

.method public version()Lcom/flurry/org/codehaus/jackson/Version;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->version()Lcom/flurry/org/codehaus/jackson/Version;

    move-result-object v0

    return-object v0
.end method

.method public writeBinary(Lcom/flurry/org/codehaus/jackson/Base64Variant;[BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeBinary(Lcom/flurry/org/codehaus/jackson/Base64Variant;[BII)V

    return-void
.end method

.method public writeBoolean(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeBoolean(Z)V

    return-void
.end method

.method public writeEndArray()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndArray()V

    return-void
.end method

.method public writeEndObject()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndObject()V

    return-void
.end method

.method public writeFieldName(Lcom/flurry/org/codehaus/jackson/SerializableString;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Lcom/flurry/org/codehaus/jackson/SerializableString;)V

    return-void
.end method

.method public writeFieldName(Lcom/flurry/org/codehaus/jackson/io/SerializedString;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Lcom/flurry/org/codehaus/jackson/io/SerializedString;)V

    return-void
.end method

.method public writeFieldName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    return-void
.end method

.method public writeNull()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNull()V

    return-void
.end method

.method public writeNumber(D)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(D)V

    return-void
.end method

.method public writeNumber(F)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(F)V

    return-void
.end method

.method public writeNumber(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(I)V

    return-void
.end method

.method public writeNumber(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(J)V

    return-void
.end method

.method public writeNumber(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;,
            Ljava/lang/UnsupportedOperationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(Ljava/lang/String;)V

    return-void
.end method

.method public writeNumber(Ljava/math/BigDecimal;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(Ljava/math/BigDecimal;)V

    return-void
.end method

.method public writeNumber(Ljava/math/BigInteger;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(Ljava/math/BigInteger;)V

    return-void
.end method

.method public writeObject(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeObject(Ljava/lang/Object;)V

    return-void
.end method

.method public writeRaw(C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRaw(C)V

    return-void
.end method

.method public writeRaw(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeRaw(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public writeRaw([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRaw([CII)V

    return-void
.end method

.method public writeRawUTF8String([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRawUTF8String([BII)V

    return-void
.end method

.method public writeRawValue(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRawValue(Ljava/lang/String;)V

    return-void
.end method

.method public writeRawValue(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRawValue(Ljava/lang/String;II)V

    return-void
.end method

.method public writeRawValue([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRawValue([CII)V

    return-void
.end method

.method public writeStartArray()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartArray()V

    return-void
.end method

.method public writeStartObject()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartObject()V

    return-void
.end method

.method public writeString(Lcom/flurry/org/codehaus/jackson/SerializableString;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString(Lcom/flurry/org/codehaus/jackson/SerializableString;)V

    return-void
.end method

.method public writeString(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public writeString([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString([CII)V

    return-void
.end method

.method public writeTree(Lcom/flurry/org/codehaus/jackson/JsonNode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeTree(Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    return-void
.end method

.method public writeUTF8String([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/util/JsonGeneratorDelegate;->delegate:Lcom/flurry/org/codehaus/jackson/JsonGenerator;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeUTF8String([BII)V

    return-void
.end method
