.class public Lcom/dchoc/collection/HashTable;
.super Ljava/lang/Object;


# static fields
.field public static final HASH_VALUE:I = 0x7fffffff

.field public static final LOAD_FACTOR:F = 0.75f


# instance fields
.field private mNodes:[Lcom/dchoc/collection/HashTableNode;

.field private mSize:I

.field private mThreshold:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [Lcom/dchoc/collection/HashTableNode;

    iput-object v0, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    int-to-float v0, p1

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/dchoc/collection/HashTable;->mThreshold:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    return-void
.end method

.method private rehash()V
    .locals 6

    iget-object v3, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v0, v3

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    new-array v1, v0, [Lcom/dchoc/collection/HashTableNode;

    iput-object v1, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    int-to-float v0, v0

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/dchoc/collection/HashTable;->mThreshold:I

    const/4 v0, 0x0

    :goto_0
    array-length v1, v3

    if-ge v0, v1, :cond_1

    aget-object v1, v3, v0

    :goto_1
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dchoc/collection/HashTableNode;->getHash()I

    move-result v4

    const v5, 0x7fffffff

    and-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v5, v5

    rem-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v5, v5, v4

    invoke-virtual {v1, v5}, Lcom/dchoc/collection/HashTableNode;->setNext(Lcom/dchoc/collection/HashTableNode;)V

    iget-object v5, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aput-object v1, v5, v4

    move-object v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;
    .locals 3

    if-nez p2, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x7fffffff

    and-int/2addr v0, p1

    iget-object v1, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v1, v1

    rem-int v1, v0, v1

    iget-object v0, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v0, v0, v1

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getHash()I

    move-result v2

    if-ne v2, p1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getKey()I

    move-result v2

    if-ne v2, p1, :cond_1

    invoke-virtual {v0, p2}, Lcom/dchoc/collection/HashTableNode;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    iget v2, p0, Lcom/dchoc/collection/HashTable;->mThreshold:I

    if-lt v0, v2, :cond_3

    invoke-direct {p0}, Lcom/dchoc/collection/HashTable;->rehash()V

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1, p1, p2}, Lcom/dchoc/collection/HashTable;->createNode(IILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Lcom/dchoc/collection/HashTableNode;->setNext(Lcom/dchoc/collection/HashTableNode;)V

    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aput-object v0, v2, v1

    iget v1, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    goto :goto_0
.end method

.method public add(Ljava/lang/Object;Ljava/lang/Object;)Lcom/dchoc/collection/HashTableNode;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    return-object v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 4

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v2, v2, v0

    :goto_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v2

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method protected createNode(IILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;
    .locals 1

    new-instance v0, Lcom/dchoc/collection/HashTableNode;

    invoke-direct {v0, p1, p2, p3}, Lcom/dchoc/collection/HashTableNode;-><init>(IILjava/lang/Object;)V

    return-object v0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/collection/HashTable;->getNode(I)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/collection/HashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getNode(I)Lcom/dchoc/collection/HashTableNode;
    .locals 3

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const v1, 0x7fffffff

    and-int/2addr v1, p1

    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v2, v2

    rem-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v1, v2, v1

    :goto_1
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/collection/HashTableNode;->getKey()I

    move-result v2

    if-ne v2, p1, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v1

    goto :goto_1
.end method

.method public getNodes()[Lcom/dchoc/collection/HashTableNode;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public remove(I)V
    .locals 5

    iget v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const v0, 0x7fffffff

    and-int/2addr v0, p1

    iget-object v1, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v1, v1

    rem-int v2, v0, v1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v0, v0, v2

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getHash()I

    move-result v3

    if-ne v3, p1, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getKey()I

    move-result v3

    if-ne v3, p1, :cond_2

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/dchoc/collection/HashTableNode;->setNext(Lcom/dchoc/collection/HashTableNode;)V

    :goto_1
    iget v1, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v3

    aput-object v3, v1, v2

    goto :goto_1
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/collection/HashTable;->remove(I)V

    return-void
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/HashTable;->mSize:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    const/4 v1, 0x0

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v0, 0x1

    const-string/jumbo v2, "{"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v2, v0

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    array-length v3, v3

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/collection/HashTable;->mNodes:[Lcom/dchoc/collection/HashTableNode;

    aget-object v3, v3, v0

    :goto_1
    if-eqz v3, :cond_1

    if-nez v2, :cond_0

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_2
    const-string v5, "["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v3}, Lcom/dchoc/collection/HashTableNode;->getKey()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v3}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v3

    goto :goto_1

    :cond_0
    move v2, v1

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string/jumbo v0, "}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
