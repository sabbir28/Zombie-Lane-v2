.class public Lcom/dchoc/idead/items/DestructibleItem;
.super Lcom/dchoc/idead/items/Item;


# static fields
.field public static final SUBTYPES_COUNT:I = 0xc

.field public static final SUBTYPE_BUSH:I = 0x7c7

.field public static final SUBTYPE_FENCE:I = 0x450

.field public static final SUBTYPE_GRASS:I = 0x7c4

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_NPC:I = 0x7c6

.field public static final SUBTYPE_PAPER:I = 0x7c9

.field public static final SUBTYPE_RUBBLE:I = 0x7c5

.field public static final SUBTYPE_SEGWAY:I = 0x7cb

.field public static final SUBTYPE_SHOVEL:I = 0x31

.field public static final SUBTYPE_TRASH:I = 0x71

.field public static final SUBTYPE_ZOMBIE_BOSS:I = 0x7c3

.field public static final SUBTYPE_ZOMBIE_HEAVY:I = 0x7c1

.field public static final SUBTYPE_ZOMBIE_NORMAL:I = 0x7bf

.field public static final SUBTYPE_ZOMBIE_WEAK:I = 0x7bd


# instance fields
.field protected mEnergyDecrease:I

.field protected mHideAtNeightbor:Z

.field protected mKilledOnlyCraftable:Z

.field protected mMaxAge:I

.field protected mMaxHealth:I

.field protected mRewardExtraType:I

.field protected mRewardExtraValue:[[I

.field protected mWalkable:Z


# direct methods
.method protected constructor <init>()V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x32

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mType:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    iput v1, p0, Lcom/dchoc/idead/items/DestructibleItem;->mMaxHealth:I

    iput v2, p0, Lcom/dchoc/idead/items/DestructibleItem;->mEnergyDecrease:I

    iput-boolean v1, p0, Lcom/dchoc/idead/items/DestructibleItem;->mKilledOnlyCraftable:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/items/DestructibleItem;->mWalkable:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/items/DestructibleItem;->mShopItem:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/items/DestructibleItem;->mWalkable:Z

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x32

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mType:I

    iput v1, p0, Lcom/dchoc/idead/items/DestructibleItem;->mEnergyDecrease:I

    iput-boolean v1, p0, Lcom/dchoc/idead/items/DestructibleItem;->mWalkable:Z

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/DestructibleItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getEnergyDecrease()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mEnergyDecrease:I

    return v0
.end method

.method public getMaxAge()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mMaxAge:I

    return v0
.end method

.method public getMaxHealth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mMaxHealth:I

    return v0
.end method

.method public getRewardExtraItems()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardExtraValue:[[I

    return-object v0
.end method

.method public getRewardExtraType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardExtraType:I

    return v0
.end method

.method public isHideAtNeighbor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mHideAtNeightbor:Z

    return v0
.end method

.method public isKilledOnlyCraftable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mKilledOnlyCraftable:Z

    return v0
.end method

.method public isWalkable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mWalkable:Z

    return v0
.end method

.method public isZombie()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    const/16 v1, 0x7bd

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    const/16 v1, 0x7bf

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    const/16 v1, 0x7c1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    const/16 v1, 0x7c3

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isZombieBoss()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    const/16 v1, 0x7c3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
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

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mLayer:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mAction:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mKilledOnlyCraftable:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mHideAtNeightbor:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mShopItem:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardCoins:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardStone:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardFood:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardEnergy:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mMaxHealth:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mTileSizeX:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mTileSizeY:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mTileSizeZ:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mWalkable:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mIconAnimationID:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mAnimationIDs:[I

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mCollisionIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardExtraType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mRewardExtraValue:[[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/DestructibleItem;->mShadowAnimation:I

    return-void
.end method
