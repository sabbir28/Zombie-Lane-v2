.class public Lcom/dchoc/controls/GestureBlackBoxEvent;
.super Ljava/lang/Object;


# static fields
.field private static smObjectStackSize:I

.field private static smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;


# instance fields
.field private mDoubleEvent:[[I

.field private mEvents:[[I

.field protected mOnStack:Z

.field private mSingleEvent:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    invoke-static {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->poolObjects(I)V

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    const/4 v2, 0x4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    filled-new-array {v0, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mSingleEvent:[[I

    const/4 v0, 0x2

    filled-new-array {v0, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mDoubleEvent:[[I

    return-void
.end method

.method public static New(Lcom/dchoc/controls/GestureBlackBoxEvent;)Lcom/dchoc/controls/GestureBlackBoxEvent;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->getEvents()[[I

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->New([[I)Lcom/dchoc/controls/GestureBlackBoxEvent;

    move-result-object v0

    return-object v0
.end method

.method public static New([[I)Lcom/dchoc/controls/GestureBlackBoxEvent;
    .locals 2

    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lcom/dchoc/controls/GestureBlackBoxEvent;

    invoke-direct {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;-><init>()V

    :goto_0
    invoke-virtual {v0, p0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->setValues([[I)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mOnStack:Z

    return-object v0

    :cond_1
    sget v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    sget v1, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method public static Recycle(Lcom/dchoc/controls/GestureBlackBoxEvent;)V
    .locals 4

    const/4 v3, 0x0

    if-eqz p0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mOnStack:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mOnStack:Z

    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    if-nez v0, :cond_3

    const/16 v0, 0x80

    new-array v0, v0, [Lcom/dchoc/controls/GestureBlackBoxEvent;

    sput-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    :cond_2
    :goto_1
    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    sget v1, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    aput-object p0, v0, v1

    sget v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    goto :goto_0

    :cond_3
    sget v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectStackSize:I

    sget-object v1, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    array-length v1, v1

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    array-length v0, v0

    shl-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Lcom/dchoc/controls/GestureBlackBoxEvent;

    sget-object v2, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v1, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    goto :goto_1
.end method

.method public static poolObjects(I)V
    .locals 1

    sget-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    if-nez v0, :cond_0

    new-array v0, p0, [Lcom/dchoc/controls/GestureBlackBoxEvent;

    sput-object v0, Lcom/dchoc/controls/GestureBlackBoxEvent;->smObjectsRecycledStack:[Lcom/dchoc/controls/GestureBlackBoxEvent;

    :cond_0
    :goto_0
    if-lez p0, :cond_1

    new-instance v0, Lcom/dchoc/controls/GestureBlackBoxEvent;

    invoke-direct {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;-><init>()V

    invoke-static {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->Recycle(Lcom/dchoc/controls/GestureBlackBoxEvent;)V

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getEvents()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    return-object v0
.end method

.method public setValues([[I)V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    array-length v0, p1

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mSingleEvent:[[I

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    :goto_0
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v2

    aget-object v1, p1, v2

    aget v1, v1, v2

    aput v1, v0, v2

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v2

    aget-object v1, p1, v2

    aget v1, v1, v3

    aput v1, v0, v3

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v2

    aget-object v1, p1, v2

    aget v1, v1, v4

    aput v1, v0, v4

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v2

    aput v2, v0, v5

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mDoubleEvent:[[I

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v3

    aget-object v1, p1, v3

    aget v1, v1, v2

    aput v1, v0, v2

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v3

    aget-object v1, p1, v3

    aget v1, v1, v3

    aput v1, v0, v3

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v3

    aget-object v1, p1, v3

    aget v1, v1, v4

    aput v1, v0, v4

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBoxEvent;->mEvents:[[I

    aget-object v0, v0, v3

    aput v2, v0, v5

    goto :goto_0
.end method
