.class public abstract Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;
.super Ljava/lang/Object;
.source "PrimitiveArrayBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final INITIAL_CHUNK_SIZE:I = 0xc

.field static final MAX_CHUNK_SIZE:I = 0x40000

.field static final SMALL_CHUNK_SIZE:I = 0x4000


# instance fields
.field _bufferHead:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node",
            "<TT;>;"
        }
    .end annotation
.end field

.field _bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node",
            "<TT;>;"
        }
    .end annotation
.end field

.field _bufferedEntryCount:I

.field _freeBuffer:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract _constructArray(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method protected _reset()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;->getData()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_freeBuffer:Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferHead:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferedEntryCount:I

    return-void
.end method

.method public final appendCompletedChunk(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)TT;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    invoke-direct {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferHead:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    if-nez v2, :cond_0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferHead:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    :goto_0
    iget v2, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferedEntryCount:I

    add-int/2addr v2, p2

    iput v2, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferedEntryCount:I

    move v1, p2

    const/16 v2, 0x4000

    if-ge v1, v2, :cond_1

    add-int/2addr v1, v1

    :goto_1
    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_constructArray(I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;->linkNext(Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;)V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferTail:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    goto :goto_0

    :cond_1
    shr-int/lit8 v2, v1, 0x2

    add-int/2addr v1, v2

    goto :goto_1
.end method

.method public completeAndClearBuffer(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)TT;"
        }
    .end annotation

    iget v4, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferedEntryCount:I

    add-int v3, p2, v4

    invoke-virtual {p0, v3}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_constructArray(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_bufferHead:Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0, v2, v1}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;->copyData(Ljava/lang/Object;I)I

    move-result v1

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;->next()Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder$Node;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    invoke-static {p1, v4, v2, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, p2

    if-eq v1, v3, :cond_1

    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Should have gotten "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " entries, got "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_1
    return-object v2
.end method

.method public resetAndStart()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_reset()V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_freeBuffer:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_constructArray(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/PrimitiveArrayBuilder;->_freeBuffer:Ljava/lang/Object;

    goto :goto_0
.end method
