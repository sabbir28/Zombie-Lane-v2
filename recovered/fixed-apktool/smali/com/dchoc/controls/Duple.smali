.class public Lcom/dchoc/controls/Duple;
.super Ljava/lang/Object;


# static fields
.field private static smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

.field private static smDuplesStackSize:I


# instance fields
.field private mData0:I

.field private mData1:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static New()Lcom/dchoc/controls/Duple;
    .locals 3

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lcom/dchoc/controls/Duple;

    invoke-direct {v0}, Lcom/dchoc/controls/Duple;-><init>()V

    :goto_0
    return-object v0

    :cond_1
    sget v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    sget-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    sget v1, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    aget-object v0, v0, v1

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/controls/Duple;->set(II)V

    goto :goto_0
.end method

.method public static New(II)Lcom/dchoc/controls/Duple;
    .locals 1

    invoke-static {}, Lcom/dchoc/controls/Duple;->New()Lcom/dchoc/controls/Duple;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/controls/Duple;->set(II)V

    return-object v0
.end method

.method public static New(Lcom/dchoc/controls/Duple;)Lcom/dchoc/controls/Duple;
    .locals 3

    invoke-static {}, Lcom/dchoc/controls/Duple;->New()Lcom/dchoc/controls/Duple;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/controls/Duple;->set(II)V

    return-object v0
.end method

.method public static Recycle(Lcom/dchoc/controls/Duple;)V
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    if-nez v0, :cond_1

    const/16 v0, 0x80

    new-array v0, v0, [Lcom/dchoc/controls/Duple;

    sput-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    :cond_0
    :goto_0
    sget-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    sget v1, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    aput-object p0, v0, v1

    sget v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    return-void

    :cond_1
    sget v0, Lcom/dchoc/controls/Duple;->smDuplesStackSize:I

    sget-object v1, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    array-length v0, v0

    shl-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Lcom/dchoc/controls/Duple;

    sget-object v2, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v1, Lcom/dchoc/controls/Duple;->smDuplesRecycledStack:[Lcom/dchoc/controls/Duple;

    goto :goto_0
.end method


# virtual methods
.method public get0()I
    .locals 1

    iget v0, p0, Lcom/dchoc/controls/Duple;->mData0:I

    return v0
.end method

.method public get1()I
    .locals 1

    iget v0, p0, Lcom/dchoc/controls/Duple;->mData1:I

    return v0
.end method

.method public set(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/controls/Duple;->mData0:I

    iput p2, p0, Lcom/dchoc/controls/Duple;->mData1:I

    return-void
.end method
