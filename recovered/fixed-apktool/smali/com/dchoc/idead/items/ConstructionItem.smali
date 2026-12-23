.class public Lcom/dchoc/idead/items/ConstructionItem;
.super Lcom/dchoc/idead/items/Item;


# instance fields
.field private mActions:[I

.field protected mAnimationsReferences:[S

.field protected mClickRewardXp:I

.field protected mCoinsPerClick:I

.field private mCollectibleItems:[[I

.field private mCraftingItems:[I

.field protected mRequiredClicks:I

.field protected mRequiredMission:I

.field protected mStonePerClick:I

.field private mUpgradeItems:[[I


# direct methods
.method protected constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x93

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mType:I

    invoke-direct {p0, p1}, Lcom/dchoc/idead/items/ConstructionItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    array-length v0, v0

    new-array v0, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    array-length v0, v0

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    array-length v2, v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    aput-short v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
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

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mLayer:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mDescription:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mActions:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredMission:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredClicks:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mStonePerClick:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCoinsPerClick:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mClickRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mTileSizeX:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mTileSizeY:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mTileSizeZ:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mWalkable:Z

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCollectibleItems:[[I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCraftingItems:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mIconAnimationID:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCollisionIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mShopItem:Z

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mUpgradeItems:[[I

    return-void
.end method


# virtual methods
.method public getActions()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mActions:[I

    return-object v0
.end method

.method public getClickRewardXp()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mClickRewardXp:I

    return v0
.end method

.method public getCoinsPerClick()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCoinsPerClick:I

    return v0
.end method

.method public getCollectibleItems()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCollectibleItems:[[I

    return-object v0
.end method

.method public getCraftingItems()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mCraftingItems:[I

    return-object v0
.end method

.method public getRequiredClicks()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredClicks:I

    return v0
.end method

.method public getRequiredMission()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredMission:I

    return v0
.end method

.method public getStonePerClick()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mStonePerClick:I

    return v0
.end method

.method public getUpgradeItems()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mUpgradeItems:[[I

    return-object v0
.end method

.method public isLockedByMission()Z
    .locals 2

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredMission:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/items/ConstructionItem;->mRequiredMission:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isUpgradeable()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mUpgradeItems:[[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mUpgradeItems:[[I

    array-length v0, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadAnimation(I)[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    aget v1, v1, p1

    iget v2, p0, Lcom/dchoc/idead/items/ConstructionItem;->mGfxProfile:I

    invoke-static {v1, v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, p1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/items/ConstructionItem;->calculateBounds(Z)V

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/items/ConstructionItem;->loadCollisions()V

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    aget-short v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    aput-short v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0
.end method

.method public loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public unloadAnimation(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    if-eqz v0, :cond_0

    if-gez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    aget-short v1, v0, p1

    add-int/lit8 v1, v1, -0x1

    int-to-short v1, v1

    aput-short v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    aget-short v0, v0, p1

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationIDs:[I

    aget v0, v0, p1

    iget-object v1, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->unloadShared(ILcom/dchoc/spriteobject/SpriteObject;)V

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/idead/items/ConstructionItem;->mAnimationsReferences:[S

    const/4 v1, 0x0

    aput-short v1, v0, p1

    goto :goto_0
.end method

.method public unloadAnimations()V
    .locals 0

    return-void
.end method
