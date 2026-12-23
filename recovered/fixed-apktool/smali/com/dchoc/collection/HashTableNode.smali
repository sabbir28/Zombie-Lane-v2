.class public Lcom/dchoc/collection/HashTableNode;
.super Ljava/lang/Object;


# instance fields
.field private mHash:I

.field private mKey:I

.field private mNext:Lcom/dchoc/collection/HashTableNode;

.field private mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>(IILjava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/collection/HashTableNode;->mHash:I

    iput p2, p0, Lcom/dchoc/collection/HashTableNode;->mKey:I

    iput-object p3, p0, Lcom/dchoc/collection/HashTableNode;->mValue:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/collection/HashTableNode;->mNext:Lcom/dchoc/collection/HashTableNode;

    return-void
.end method


# virtual methods
.method public getHash()I
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/HashTableNode;->mHash:I

    return v0
.end method

.method public getKey()I
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/HashTableNode;->mKey:I

    return v0
.end method

.method public getNext()Lcom/dchoc/collection/HashTableNode;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/HashTableNode;->mNext:Lcom/dchoc/collection/HashTableNode;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/HashTableNode;->mValue:Ljava/lang/Object;

    return-object v0
.end method

.method public hashNext()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/HashTableNode;->mNext:Lcom/dchoc/collection/HashTableNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setKey(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/collection/HashTableNode;->mKey:I

    return-void
.end method

.method public setNext(Lcom/dchoc/collection/HashTableNode;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/collection/HashTableNode;->mNext:Lcom/dchoc/collection/HashTableNode;

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/collection/HashTableNode;->mValue:Ljava/lang/Object;

    return-void
.end method
