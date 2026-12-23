.class public Lcom/flurry/org/apache/avro/io/ValidatingDecoder;
.super Lcom/flurry/org/apache/avro/io/ParsingDecoder;
.source "ValidatingDecoder.java"

# interfaces
.implements Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;


# instance fields
.field protected in:Lcom/flurry/org/apache/avro/io/Decoder;


# direct methods
.method constructor <init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->getSymbol(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/Decoder;)V

    return-void
.end method

.method constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/Decoder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/ParsingDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->configure(Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/apache/avro/io/ValidatingDecoder;

    return-void
.end method

.method private checkFixed(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    if-eq p1, v1, :cond_0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Incorrect length for fixed binary: expected "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " but received "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    return-void
.end method

.method private static getSymbol(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Schema cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;-><init>()V

    invoke-virtual {v0, p0}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public arrayNext()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->processTrailingImplicitActions()V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->arrayNext()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :cond_0
    return-wide v0
.end method

.method public configure(Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/apache/avro/io/ValidatingDecoder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->reset()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    return-object p0
.end method

.method public doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public mapNext()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->processTrailingImplicitActions()V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->mapNext()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :cond_0
    return-wide v0
.end method

.method public readArrayStart()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->readArrayStart()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :cond_0
    return-wide v0
.end method

.method public readBoolean()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v0

    return v0
.end method

.method public readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Decoder;->readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public readDouble()D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public readEnum()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->readEnum()I

    move-result v0

    if-ltz v0, :cond_0

    iget v2, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    if-lt v0, v2, :cond_1

    :cond_0
    new-instance v2, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Enumeration out of range: max is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " but received "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    return v0
.end method

.method public readFixed([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p3}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->checkFixed(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/Decoder;->readFixed([BII)V

    return-void
.end method

.method public readFloat()F
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v0

    return v0
.end method

.method public readIndex()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->readIndex()I

    move-result v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->getSymbol(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    return v0
.end method

.method public readInt()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v0

    return v0
.end method

.method public readLong()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public readMapStart()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->readMapStart()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :cond_0
    return-wide v0
.end method

.method public readNull()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readNull()V

    return-void
.end method

.method public readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Decoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v0

    return-object v0
.end method

.method public readString()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public skipArray()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v6, 0x0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v5, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v4, v5}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/Decoder;->skipArray()J

    move-result-wide v0

    :goto_0
    cmp-long v4, v0, v6

    if-eqz v4, :cond_1

    move-wide v2, v0

    :goto_1
    const-wide/16 v4, 0x1

    sub-long v0, v2, v4

    cmp-long v4, v2, v6

    if-lez v4, :cond_0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipRepeater()V

    move-wide v2, v0

    goto :goto_1

    :cond_0
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/Decoder;->skipArray()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v5, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v4, v5}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-wide v6
.end method

.method public skipBytes()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->skipBytes()V

    return-void
.end method

.method protected skipFixed()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    iget v2, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/Decoder;->skipFixed(I)V

    return-void
.end method

.method public skipFixed(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->checkFixed(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Decoder;->skipFixed(I)V

    return-void
.end method

.method public skipMap()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v6, 0x0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v5, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v4, v5}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/Decoder;->skipMap()J

    move-result-wide v0

    :goto_0
    cmp-long v4, v0, v6

    if-eqz v4, :cond_1

    move-wide v2, v0

    :goto_1
    const-wide/16 v4, 0x1

    sub-long v0, v2, v4

    cmp-long v4, v2, v6

    if-lez v4, :cond_0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipRepeater()V

    move-wide v2, v0

    goto :goto_1

    :cond_0
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/Decoder;->skipMap()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v5, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v4, v5}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-wide v6
.end method

.method public skipString()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->skipString()V

    return-void
.end method
