.class public Lcom/dchoc/collection/BinaryHeap;
.super Ljava/lang/Object;


# instance fields
.field private mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

.field private mSize:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    new-array v0, p1, [Lcom/dchoc/collection/BinaryHeapObject;

    iput-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    return-void
.end method


# virtual methods
.method public add(Lcom/dchoc/collection/BinaryHeapObject;)V
    .locals 4

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v0, v0

    iget v1, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v0, v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/collection/BinaryHeap;->extend(I)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    :goto_1
    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v2, v0, 0x2

    aget-object v1, v1, v2

    invoke-interface {p1, v1}, Lcom/dchoc/collection/BinaryHeapObject;->compare(Lcom/dchoc/collection/BinaryHeapObject;)I

    move-result v1

    if-gez v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v2, v0, 0x2

    aget-object v1, v1, v2

    invoke-interface {v1, v0}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v3, v0, 0x2

    aget-object v2, v2, v3

    aput-object v2, v1, v0

    div-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aput-object p1, v1, v0

    invoke-interface {p1, v0}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    goto :goto_0
.end method

.method public extend(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v0, v0

    add-int/2addr v0, p1

    new-array v1, v0, [Lcom/dchoc/collection/BinaryHeapObject;

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v2, v2, v0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    return-void
.end method

.method public get(I)Lcom/dchoc/collection/BinaryHeapObject;
    .locals 1

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v0, v0, p1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getLeftChild(I)I
    .locals 2

    add-int/lit8 v0, p1, -0x1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getRightChild(I)I
    .locals 2

    add-int/lit8 v0, p1, -0x1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x3

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public isEmpty()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public percolateUp(Lcom/dchoc/collection/BinaryHeapObject;)V
    .locals 5

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-interface {p1}, Lcom/dchoc/collection/BinaryHeapObject;->getHeap()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v1, v1, v0

    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v3, v0, 0x2

    aget-object v2, v2, v3

    invoke-interface {v1, v2}, Lcom/dchoc/collection/BinaryHeapObject;->compare(Lcom/dchoc/collection/BinaryHeapObject;)I

    move-result v1

    if-gez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v1, v1, v0

    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v3, v0, 0x2

    aget-object v2, v2, v3

    invoke-interface {v2, v0}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    div-int/lit8 v4, v0, 0x2

    aget-object v3, v3, v4

    aput-object v3, v2, v0

    div-int/lit8 v2, v0, 0x2

    invoke-interface {v1, v2}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    div-int/lit8 v0, v0, 0x2

    goto :goto_0
.end method

.method public removeAll(Z)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-eqz p1, :cond_0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeFirst()Lcom/dchoc/collection/BinaryHeapObject;
    .locals 6

    const/4 v1, 0x0

    const/4 v0, 0x1

    iget v2, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-nez v2, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    iget-object v2, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget v4, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    aget-object v3, v3, v4

    invoke-interface {v3, v0}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget-object v4, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget v5, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    aget-object v4, v4, v5

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget v4, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    aput-object v1, v3, v4

    iget v1, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    :goto_1
    mul-int/lit8 v1, v0, 0x2

    iget v3, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-gt v1, v3, :cond_2

    mul-int/lit8 v1, v0, 0x2

    iget v3, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    if-eq v1, v3, :cond_1

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v3, v3, v1

    iget-object v4, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    add-int/lit8 v5, v1, 0x1

    aget-object v4, v4, v5

    invoke-interface {v3, v4}, Lcom/dchoc/collection/BinaryHeapObject;->compare(Lcom/dchoc/collection/BinaryHeapObject;)I

    move-result v3

    if-lez v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v4, v4, v1

    invoke-interface {v3, v4}, Lcom/dchoc/collection/BinaryHeapObject;->compare(Lcom/dchoc/collection/BinaryHeapObject;)I

    move-result v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v4, v4, v1

    invoke-interface {v4, v0}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    iget-object v4, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    iget-object v5, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aget-object v5, v5, v1

    aput-object v5, v4, v0

    invoke-interface {v3, v1}, Lcom/dchoc/collection/BinaryHeapObject;->setHeap(I)V

    iget-object v0, p0, Lcom/dchoc/collection/BinaryHeap;->mObjects:[Lcom/dchoc/collection/BinaryHeapObject;

    aput-object v3, v0, v1

    move v0, v1

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lcom/dchoc/collection/BinaryHeap;->mSize:I

    return v0
.end method
