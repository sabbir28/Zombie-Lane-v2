.class public Lcom/dchoc/spriteobject/FastHashTable;
.super Ljava/lang/Object;


# static fields
.field private static final RND_COEFF:I = -0x61ff50a3


# instance fields
.field private mKeys:[[I

.field private mObjects:[[Ljava/lang/Object;

.field private mSize:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    new-array v0, p1, [[Ljava/lang/Object;

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    return-void
.end method

.method private getHashConversion(I)I
    .locals 3

    const v2, -0x61ff50a3

    add-int v0, v2, p1

    mul-int/2addr v0, v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    add-int/2addr v0, v2

    add-int/2addr v0, p1

    mul-int/2addr v0, v2

    add-int/2addr v0, v2

    shr-int/lit8 v1, v0, 0xa

    xor-int/2addr v0, v1

    mul-int/2addr v0, v2

    add-int/2addr v0, v2

    ushr-int/lit8 v0, v0, 0x10

    iget-object v1, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    array-length v1, v1

    rem-int/2addr v0, v1

    return v0
.end method

.method private insertNewKeyAndValue(IILjava/lang/Object;)V
    .locals 4

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    new-array v3, v2, [I

    aput-object v3, v0, p1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v0, v0, p1

    aput p2, v0, v1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v2, v0, p1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, p1

    aput-object p3, v0, v1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v3, v3, p1

    array-length v3, v3

    if-ge v0, v3, :cond_4

    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v3, v3, p1

    aget v3, v3, v0

    if-ne v3, p2, :cond_2

    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v3, v3, p1

    aput-object p3, v3, v0

    move v0, v2

    :goto_2
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v0, v0, p1

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [I

    iget-object v2, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v2, v2, p1

    array-length v2, v2

    add-int/lit8 v2, v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    :goto_3
    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v3, v3, p1

    array-length v3, v3

    if-ge v1, v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v3, v3, p1

    aget v3, v3, v1

    aput v3, v0, v1

    iget-object v3, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v3, v3, p1

    aget-object v3, v3, v1

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aput p2, v0, v1

    array-length v1, v2

    add-int/lit8 v1, v1, -0x1

    aput-object p3, v2, v1

    iget-object v1, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aput-object v0, v1, p1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aput-object v2, v0, p1

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_2
.end method

.method private seekSecondDimension(II)I
    .locals 3

    const/4 v1, -0x1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v0, v0, p1

    if-nez v0, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v2, v2, p1

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v2, v2, p1

    aget v2, v2, v0

    if-eq v2, p2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    if-nez v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mSize:I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    iget v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mSize:I

    new-array v0, v0, [[Ljava/lang/Object;

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->getHashConversion(I)I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->seekSecondDimension(II)I

    move-result v1

    if-gez v1, :cond_2

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_2
    iget-object v2, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v2, v0

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method public put(ILjava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    if-nez v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mSize:I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    iget v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mSize:I

    new-array v0, v0, [[Ljava/lang/Object;

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->getHashConversion(I)I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->seekSecondDimension(II)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v2, v0

    aput-object p2, v0, v1

    :goto_0
    return-void

    :cond_2
    invoke-direct {p0, v0, p1, p2}, Lcom/dchoc/spriteobject/FastHashTable;->insertNewKeyAndValue(IILjava/lang/Object;)V

    goto :goto_0
.end method

.method public releaseObject(IZ)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->getHashConversion(I)I

    move-result v1

    invoke-direct {p0, v1, p1}, Lcom/dchoc/spriteobject/FastHashTable;->seekSecondDimension(II)I

    move-result v2

    if-gez v2, :cond_0

    :goto_0
    return-void

    :cond_0
    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v1

    aget-object v0, v0, v2

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v1

    aget-object v0, v0, v2

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aput-object v1, v0, v2

    goto :goto_0
.end method

.method public reset(Z)V
    .locals 5

    const/4 v3, 0x0

    const/4 v1, 0x0

    move v2, v3

    :goto_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    array-length v0, v0

    if-ge v2, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    if-eqz v0, :cond_1

    move v4, v3

    :goto_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    array-length v0, v0

    if-ge v4, v0, :cond_1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    aget-object v0, v0, v4

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    aput-object v1, v0, v4

    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    check-cast v0, [[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    check-cast v1, [[Ljava/lang/Object;

    iput-object v1, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    return-void
.end method

.method public test()V
    .locals 8

    const/4 v1, 0x0

    move v0, v1

    move v2, v1

    move v3, v1

    move v4, v1

    :goto_0
    iget-object v5, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    array-length v5, v5

    if-ge v0, v5, :cond_2

    iget-object v5, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v5, v5, v0

    if-nez v5, :cond_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v6, v2, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Hash_Table: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move v5, v4

    move v4, v3

    move-object v3, v2

    move v2, v1

    :goto_2
    iget-object v7, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v7, v7, v0

    array-length v7, v7

    if-ge v2, v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v7, p0, Lcom/dchoc/spriteobject/FastHashTable;->mKeys:[[I

    aget-object v7, v7, v0

    aget v7, v7, v2

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "-"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v7, p0, Lcom/dchoc/spriteobject/FastHashTable;->mObjects:[[Ljava/lang/Object;

    aget-object v7, v7, v0

    aget-object v7, v7, v2

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "loaded, "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v5, 0x1

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "not loaded, "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    return-void

    :cond_3
    move v2, v6

    move v3, v4

    move v4, v5

    goto :goto_1
.end method
