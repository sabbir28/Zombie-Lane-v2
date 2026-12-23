.class public Lcom/dchoc/intVector;
.super Ljava/lang/Object;


# static fields
.field private static final DEBUG:Z = true

.field private static final DEFAULT_INCREMENT:I = 0xa

.field private static final DEFAULT_INITIAL_CAPACITY:I = 0xa


# instance fields
.field private mContents:[I

.field private mIncrement:I

.field private mSize:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v1, 0xa

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    iput v1, p0, Lcom/dchoc/intVector;->mIncrement:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    const/16 v0, 0xa

    iput v0, p0, Lcom/dchoc/intVector;->mIncrement:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    iput p2, p0, Lcom/dchoc/intVector;->mIncrement:I

    return-void
.end method

.method private increaseSize()V
    .locals 4

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/intVector;->mIncrement:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    array-length v0, v0

    iget v1, p0, Lcom/dchoc/intVector;->mIncrement:I

    add-int/2addr v0, v1

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    iget v2, p0, Lcom/dchoc/intVector;->mSize:I

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    return-void
.end method


# virtual methods
.method public add(I)V
    .locals 3

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/intVector;->increaseSize()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    iget v1, p0, Lcom/dchoc/intVector;->mSize:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/intVector;->mSize:I

    aput p1, v0, v1

    return-void
.end method

.method public add(II)V
    .locals 4

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/intVector;->increaseSize()V

    :cond_0
    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    :goto_0
    add-int/lit8 v1, p1, 0x1

    if-lt v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    iget-object v2, p0, Lcom/dchoc/intVector;->mContents:[I

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    aput p2, v0, p1

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/intVector;->mSize:I

    return-void
.end method

.method public addElement(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/dchoc/intVector;->add(I)V

    return-void
.end method

.method public capacity(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    array-length v0, v0

    return v0
.end method

.method public clear(I)I
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/intVector;->mSize:I

    return v0
.end method

.method public contains(I)Z
    .locals 3

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget v2, p0, Lcom/dchoc/intVector;->mSize:I

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/intVector;->mContents:[I

    aget v2, v2, v0

    if-ne v2, p1, :cond_1

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public elementAt(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    if-lt p1, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    aget v0, v0, p1

    return v0
.end method

.method public ensureCapacity(I)V
    .locals 4

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    iget v2, p0, Lcom/dchoc/intVector;->mSize:I

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    return-void
.end method

.method public firstElement()I
    .locals 2

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public get(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    if-lt p1, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    aget v0, v0, p1

    return v0
.end method

.method public insertElementAt(II)V
    .locals 0

    invoke-virtual {p0, p2, p1}, Lcom/dchoc/intVector;->add(II)V

    return-void
.end method

.method public isEmpty()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public removeAllElements()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/intVector;->mSize:I

    return-void
.end method

.method public removeElement(I)V
    .locals 3

    const/4 v1, -0x1

    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcom/dchoc/intVector;->mSize:I

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/intVector;->mContents:[I

    aget v2, v2, v0

    if-ne v2, p1, :cond_1

    :goto_1
    if-ltz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/dchoc/intVector;->removeElementAt(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method

.method public removeElementAt(I)V
    .locals 3

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    if-lt p1, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_1
    :goto_0
    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/intVector;->mContents:[I

    iget-object v1, p0, Lcom/dchoc/intVector;->mContents:[I

    add-int/lit8 v2, p1, 0x1

    aget v1, v1, v2

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/intVector;->mSize:I

    return-void
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lcom/dchoc/intVector;->mSize:I

    return v0
.end method
