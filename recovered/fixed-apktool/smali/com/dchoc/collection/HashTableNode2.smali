.class public Lcom/dchoc/collection/HashTableNode2;
.super Lcom/dchoc/collection/HashTableNode;


# instance fields
.field private mReferences:S


# direct methods
.method public constructor <init>(IILjava/lang/Object;)V
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Lcom/dchoc/collection/HashTableNode;-><init>(IILjava/lang/Object;)V

    const/4 v0, 0x0

    iput-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    return-void
.end method


# virtual methods
.method public decreaseReferences()V
    .locals 1

    iget-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    return-void
.end method

.method public getReferences()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    return v0
.end method

.method public increaseReferences()V
    .locals 1

    iget-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/collection/HashTableNode2;->mReferences:S

    return-void
.end method
