.class public Lcom/flurry/org/apache/avro/io/ValidatingEncoder;
.super Lcom/flurry/org/apache/avro/io/ParsingEncoder;
.source "ValidatingEncoder.java"

# interfaces
.implements Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;


# instance fields
.field protected out:Lcom/flurry/org/apache/avro/io/Encoder;

.field protected final parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;


# direct methods
.method constructor <init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Encoder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;-><init>()V

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/Encoder;)V

    return-void
.end method

.method constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/Encoder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/ParsingEncoder;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-direct {v0, p1, p0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    return-void
.end method


# virtual methods
.method public configure(Lcom/flurry/org/apache/avro/io/Encoder;)Lcom/flurry/org/apache/avro/io/ValidatingEncoder;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->reset()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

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

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->flush()V

    return-void
.end method

.method public setItemCount(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/ParsingEncoder;->setItemCount(J)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/io/Encoder;->setItemCount(J)V

    return-void
.end method

.method public startItem()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/apache/avro/io/ParsingEncoder;->startItem()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->startItem()V

    return-void
.end method

.method public writeArrayEnd()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeArrayEnd()V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->pop()V

    return-void
.end method

.method public writeArrayStart()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->push()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeArrayStart()V

    return-void
.end method

.method public writeBoolean(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeBoolean(Z)V

    return-void
.end method

.method public writeBytes(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeBytes(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public writeBytes([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/Encoder;->writeBytes([BII)V

    return-void
.end method

.method public writeDouble(D)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/io/Encoder;->writeDouble(D)V

    return-void
.end method

.method public writeEnum(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    if-ltz p1, :cond_0

    iget v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    if-lt p1, v1, :cond_1

    :cond_0
    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Enumeration out of range: max is "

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

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v1, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeEnum(I)V

    return-void
.end method

.method public writeFixed([BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    if-eq p3, v1, :cond_0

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

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v1, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/Encoder;->writeFixed([BII)V

    return-void
.end method

.method public writeFloat(F)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeFloat(F)V

    return-void
.end method

.method public writeIndex(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->getSymbol(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v1, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeIndex(I)V

    return-void
.end method

.method public writeInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeInt(I)V

    return-void
.end method

.method public writeLong(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/io/Encoder;->writeLong(J)V

    return-void
.end method

.method public writeMapEnd()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeMapEnd()V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->pop()V

    return-void
.end method

.method public writeMapStart()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->push()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeMapStart()V

    return-void
.end method

.method public writeNull()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeNull()V

    return-void
.end method

.method public writeString(Lcom/flurry/org/apache/avro/util/Utf8;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeString(Lcom/flurry/org/apache/avro/util/Utf8;)V

    return-void
.end method

.method public writeString(Ljava/lang/CharSequence;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeString(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeString(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/Parser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ValidatingEncoder;->out:Lcom/flurry/org/apache/avro/io/Encoder;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeString(Ljava/lang/String;)V

    return-void
.end method
