.class public final Lcom/dchoc/idead/items/FarmingItem;
.super Lcom/dchoc/idead/items/Item;


# static fields
.field public static final SUBTYPE_AUTOMATIC:I = 0x792

.field public static final SUBTYPE_CROPS:I = 0x81

.field public static final SUBTYPE_INVALID:I = -0x1


# instance fields
.field private mActions:[I

.field private mGrowingTime:I

.field private mMaxAge:I

.field private mNeighborRewardCoins:I

.field private mNeighborRewardFood:I

.field private mNeighborRewardXp:I

.field private mRequiredMission:I

.field private mReviveCurrency:I

.field private mRevivePriceCoins:I

.field private mRewardCash:I

.field private mRewardItem:I

.field private mRewardItemType:I

.field private mWitherRewardCoins:I

.field private mWitherRewardXp:I

.field private mWitherTime:I


# direct methods
.method protected constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x62f

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mType:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/FarmingItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public canGrow()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mGrowingTime:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public canWither()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherTime:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getActions()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mActions:[I

    return-object v0
.end method

.method public getGrowingTime()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mGrowingTime:I

    return v0
.end method

.method public getMaxAge()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mMaxAge:I

    return v0
.end method

.method public getNeighborRewardCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardCoins:I

    return v0
.end method

.method public getNeighborRewardFood()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardFood:I

    return v0
.end method

.method public getNeighborRewardXp()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardXp:I

    return v0
.end method

.method public getRequiredMission()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRequiredMission:I

    return v0
.end method

.method public getReviveCurrency()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mReviveCurrency:I

    return v0
.end method

.method public getRevivePriceCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRevivePriceCoins:I

    return v0
.end method

.method public getRewardCash()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardCash:I

    return v0
.end method

.method public getRewardItem()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardItem:I

    return v0
.end method

.method public getRewardItemType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardItemType:I

    return v0
.end method

.method public getWitherRewardCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherRewardCoins:I

    return v0
.end method

.method public getWitherRewardXp()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherRewardXp:I

    return v0
.end method

.method public getWitherTime()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherTime:I

    return v0
.end method

.method public hasMaxAge()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mMaxAge:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLockedByMission()Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/idead/items/FarmingItem;->mRequiredMission:I

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    iget v2, p0, Lcom/dchoc/idead/items/FarmingItem;->mRequiredMission:I

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v2

    if-nez v2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/dchoc/idead/items/FarmingItem;->mID:I

    const/16 v3, 0x7a1

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/dchoc/idead/items/FarmingItem;->mRequiredMission:I

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getAchievement(I)Lcom/dchoc/idead/missions/Achievement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v2

    const/16 v3, 0x42

    if-eq v2, v3, :cond_3

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_3
    move v0, v1

    goto :goto_1
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v2, 0x0

    const v1, 0xea60

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mLayer:B

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mActions:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRequiredMission:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mTileSizeX:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mTileSizeY:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mTileSizeZ:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWalkable:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mGrowingTime:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardFood:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardCash:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardEnergy:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardCoins:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardItemType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRewardItem:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardFood:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mNeighborRewardCoins:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherTime:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mWitherRewardCoins:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mMaxAge:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mIconAnimationID:I

    invoke-static {p1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mAnimationIDs:[I

    invoke-static {p1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mCollisionIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mShopItem:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mRevivePriceCoins:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mReviveCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/FarmingItem;->mShadowAnimation:I

    return-void
.end method
