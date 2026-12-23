.class public Lcom/flurry/org/apache/avro/io/parsing/SkipParser;
.super Lcom/flurry/org/apache/avro/io/parsing/Parser;
.source "SkipParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final skipHandler:Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/parsing/Parser;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;)V

    iput-object p3, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipHandler:Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;

    return-void
.end method


# virtual methods
.method public final skipRepeater()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    aget-object v0, v2, v3

    sget-boolean v2, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    iget-object v2, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->REPEATER:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-eq v2, v3, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    :cond_0
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipTo(I)V

    return-void
.end method

.method public final skipSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipTo(I)V

    return-void
.end method

.method public final skipTo(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    if-ge p1, v1, :cond_3

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v1, v2

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->TERMINAL:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-eq v1, v2, :cond_2

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-eq v1, v2, :cond_0

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->EXPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v1, v2, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipHandler:Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;

    invoke-interface {v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;->skipAction()V

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pos:I

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipHandler:Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;

    invoke-interface {v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser$SkipHandler;->skipTopSymbol()V

    goto :goto_0

    :cond_3
    return-void
.end method
