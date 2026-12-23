.class public Lcom/flurry/org/apache/avro/io/parsing/Parser;
.super Ljava/lang/Object;
.source "Parser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;
    }
.end annotation


# instance fields
.field protected pos:I

.field protected stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field protected final symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v0, 0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void
.end method

.method private expandStack()V
    .locals 5

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v1, v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v2, v2

    const/16 v3, 0x400

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v1, v2

    new-array v0, v1, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v2, v2

    invoke-static {v1, v4, v0, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-void
.end method


# virtual methods
.method public final advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v4, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aget-object v2, v3, v4

    if-ne v2, p1, :cond_1

    :goto_1
    return-object v2

    :cond_1
    iget-object v0, v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    invoke-interface {v3, p1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    if-eqz v1, :cond_0

    move-object v2, v1

    goto :goto_1

    :cond_2
    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->TERMINAL:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v3, :cond_3

    new-instance v3, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Attempt to process a "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " when a "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " was expected."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_3
    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->REPEATER:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v3, :cond_4

    move-object v3, v2

    check-cast v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;

    iget-object v3, v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;->end:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p1, v3, :cond_4

    move-object v2, p1

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0
.end method

.method public depth()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return v0
.end method

.method public popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public final processImplicitActions()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    const/4 v2, 0x1

    if-gt v1, v2, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v1, v2

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v1, v2, :cond_2

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->TERMINAL:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-eq v1, v2, :cond_0

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0
.end method

.method public final processTrailingImplicitActions()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v1, v2

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v1, v2, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    iget-boolean v1, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;->isTrailing:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0
.end method

.method public final pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 5

    iget-object v0, p1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :goto_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v2, v0

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v2, v2

    if-gt v1, v2, :cond_0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v4, v0

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v2, v0

    add-int/2addr v1, v2

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->expandStack()V

    goto :goto_0
.end method

.method public pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 3

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->expandStack()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aput-object p1, v0, v1

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void
.end method

.method public topSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
