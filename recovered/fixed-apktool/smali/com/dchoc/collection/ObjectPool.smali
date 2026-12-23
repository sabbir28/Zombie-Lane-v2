.class public Lcom/dchoc/collection/ObjectPool;
.super Ljava/lang/Object;


# instance fields
.field protected mPool:Ljava/util/Vector;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, p1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public capacity()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->capacity()I

    move-result v0

    return v0
.end method

.method public create()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElementAt(I)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isEmpty()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public size()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/ObjectPool;->mPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method
