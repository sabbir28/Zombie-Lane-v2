.class public final Lcom/dchoc/idead/items/CraftingItem;
.super Lcom/dchoc/idead/items/Item;


# instance fields
.field private mCollectibleItems:[I

.field private mCreatesID:I

.field private mCreatesType:I


# direct methods
.method protected constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x779

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mType:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/CraftingItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getCollectibleItems()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCollectibleItems:[I

    return-object v0
.end method

.method public getCreatesID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCreatesID:I

    return v0
.end method

.method public getCreatesType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCreatesType:I

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCreatesType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCreatesID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mCollectibleItems:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CraftingItem;->mIconAnimationID:I

    return-void
.end method
