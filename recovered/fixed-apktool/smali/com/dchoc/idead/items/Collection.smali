.class public final Lcom/dchoc/idead/items/Collection;
.super Ljava/lang/Object;


# instance fields
.field private mID:I

.field private mIconAnimationID:I

.field private mItems:[I

.field private mRewardAmount:[[I

.field private mTitleID:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1}, Lcom/dchoc/idead/items/Collection;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method private loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/Collection;->mID:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/Collection;->mItems:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/Collection;->mTitleID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/Collection;->mIconAnimationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/Collection;->mRewardAmount:[[I

    return-void
.end method


# virtual methods
.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Collection;->mID:I

    return v0
.end method

.method public getIconAnimationID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Collection;->mIconAnimationID:I

    return v0
.end method

.method public getItems()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Collection;->mItems:[I

    return-object v0
.end method

.method public getRewardAmount()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Collection;->mRewardAmount:[[I

    return-object v0
.end method

.method public getTitleID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Collection;->mTitleID:I

    return v0
.end method
