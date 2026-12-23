.class public Lcom/dchoc/idead/items/Item;
.super Ljava/lang/Object;


# static fields
.field public static final ID_INVALID:I = -0x1

.field public static final TYPES:[I

.field public static final TYPES_COUNT:I = 0xd

.field public static final TYPE_AVATAR:I = 0x777

.field public static final TYPE_COLLECTIBLE:I = 0x2f

.field public static final TYPE_CONSTRUCTION:I = 0x93

.field public static final TYPE_CRAFTING:I = 0x779

.field public static final TYPE_DECORATION:I = 0x195

.field public static final TYPE_DESTRUCTIBLE:I = 0x32

.field public static final TYPE_EDIBLE:I = 0x65

.field public static final TYPE_FARMING:I = 0x62f

.field public static final TYPE_FENCE:I = 0x450

.field public static final TYPE_GIFT:I = 0x775

.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_PAYMENT:I = 0xbbb

.field public static final TYPE_PLAYER:I = 0x345

.field public static final TYPE_WEAPON:I = 0x773


# instance fields
.field protected mAction:I

.field protected mAnimationIDs:[I

.field protected mAnimationReferences:S

.field protected mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

.field mBounds:Lcom/dchoc/math/Rect2;

.field protected mCollisionIDs:[I

.field protected mCollisions:[Lcom/dchoc/spriteobject/SpriteObject;

.field protected mCurrency:I

.field protected mDescription:I

.field protected mGfxProfile:I

.field protected mID:I

.field protected mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mIconAnimationID:I

.field public mLayer:B

.field protected mPrice:I

.field protected mRewardCoins:I

.field protected mRewardEnergy:I

.field protected mRewardFood:I

.field protected mRewardStone:I

.field protected mRewardXp:I

.field protected mSecondCurrency:I

.field protected mSecondPrice:I

.field protected mShadowAnimation:I

.field protected mShopItem:Z

.field protected mSubType:I

.field protected mTileSizeX:B

.field protected mTileSizeY:B

.field protected mTileSizeZ:B

.field protected mTitle:I

.field protected mType:I

.field protected mWalkable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/items/Item;->TYPES:[I

    return-void

    :array_0
    .array-data 4
        0x345
        0x93
        0x32
        0x773
        0x777
        0x450
        0x195
        0x65
        0x2f
        0x62f
        0x779
        0x775
        0xbbb
    .end array-data
.end method

.method protected constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    const/4 v2, -0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mType:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mSubType:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mID:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mTitle:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mDescription:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mAction:I

    iput-byte v1, p0, Lcom/dchoc/idead/items/Item;->mLayer:B

    iput-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeX:B

    iput-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeY:B

    iput-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeZ:B

    iput-boolean v1, p0, Lcom/dchoc/idead/items/Item;->mWalkable:Z

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mPrice:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mSecondPrice:I

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mIconAnimationID:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mRewardCoins:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mRewardStone:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mRewardFood:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mRewardXp:I

    iput v1, p0, Lcom/dchoc/idead/items/Item;->mRewardEnergy:I

    iput-boolean v1, p0, Lcom/dchoc/idead/items/Item;->mShopItem:Z

    iput-short v1, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    iput v2, p0, Lcom/dchoc/idead/items/Item;->mShadowAnimation:I

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x2

    :cond_0
    iput v0, p0, Lcom/dchoc/idead/items/Item;->mGfxProfile:I

    return-void
.end method


# virtual methods
.method protected calculateBounds(Z)V
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/items/Item;->mBounds:Lcom/dchoc/math/Rect2;

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v1, v0

    move v2, v0

    move v3, v0

    move v4, v0

    :goto_1
    iget-object v5, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v5, v5

    if-ge v0, v5, :cond_a

    iget-object v5, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v5, v5, v0

    if-eqz v5, :cond_9

    iget-object v5, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getX()I

    move-result v6

    neg-int v6, v6

    if-lt v6, v4, :cond_2

    if-nez v0, :cond_3

    :cond_2
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getX()I

    move-result v4

    neg-int v4, v4

    :cond_3
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getY()I

    move-result v6

    neg-int v6, v6

    if-lt v6, v3, :cond_4

    if-nez v0, :cond_5

    :cond_4
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getY()I

    move-result v3

    neg-int v3, v3

    :cond_5
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getX()I

    move-result v7

    sub-int/2addr v6, v7

    if-gt v6, v2, :cond_6

    if-nez v0, :cond_7

    :cond_6
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getWidth()I

    move-result v2

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getX()I

    move-result v6

    sub-int/2addr v2, v6

    :cond_7
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getHeight()I

    move-result v6

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getY()I

    move-result v7

    sub-int/2addr v6, v7

    if-gt v6, v1, :cond_8

    if-nez v0, :cond_9

    :cond_8
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getHeight()I

    move-result v1

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getY()I

    move-result v5

    sub-int/2addr v1, v5

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_a
    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mBounds:Lcom/dchoc/math/Rect2;

    if-nez v0, :cond_b

    new-instance v0, Lcom/dchoc/math/Rect2;

    invoke-direct {v0}, Lcom/dchoc/math/Rect2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mBounds:Lcom/dchoc/math/Rect2;

    :cond_b
    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mBounds:Lcom/dchoc/math/Rect2;

    int-to-float v5, v4

    int-to-float v6, v3

    sub-int/2addr v2, v4

    int-to-float v2, v2

    sub-int/2addr v1, v3

    int-to-float v1, v1

    invoke-virtual {v0, v5, v6, v2, v1}, Lcom/dchoc/math/Rect2;->set(FFFF)V

    goto :goto_0
.end method

.method public getAction()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mAction:I

    return v0
.end method

.method public getAnimations()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getBounds()Lcom/dchoc/math/Rect2;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mBounds:Lcom/dchoc/math/Rect2;

    return-object v0
.end method

.method public getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mCollisions:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getCurrency()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mCurrency:I

    return v0
.end method

.method public getDescription()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mDescription:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mID:I

    return v0
.end method

.method public getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->loadIconAnimation()V

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getIconAnimationID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimationID:I

    return v0
.end method

.method public getLayer()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/items/Item;->mLayer:B

    return v0
.end method

.method public getPrice()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mPrice:I

    return v0
.end method

.method public getRewardCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mRewardCoins:I

    return v0
.end method

.method public getRewardEnergy()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mRewardEnergy:I

    return v0
.end method

.method public getRewardFood()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mRewardFood:I

    return v0
.end method

.method public getRewardStone()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mRewardStone:I

    return v0
.end method

.method public getRewardXp()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mRewardXp:I

    return v0
.end method

.method public getSecondCurrency()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mSecondCurrency:I

    return v0
.end method

.method public getSecondPrice()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mSecondPrice:I

    return v0
.end method

.method public getShadowAnimation()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mShadowAnimation:I

    return v0
.end method

.method public getSubType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mSubType:I

    return v0
.end method

.method public getTileSizeX()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeX:B

    return v0
.end method

.method public getTileSizeY()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeY:B

    return v0
.end method

.method public getTileSizeZ()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/items/Item;->mTileSizeZ:B

    return v0
.end method

.method public getTitle()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mTitle:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mType:I

    return v0
.end method

.method public hasAnimations()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationIDs:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLockedByLevel()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isLockedByMission()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isShopItem()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/Item;->mShopItem:Z

    return v0
.end method

.method public isWalkable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/Item;->mWalkable:Z

    return v0
.end method

.method public loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationIDs:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationIDs:[I

    iget v1, p0, Lcom/dchoc/idead/items/Item;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared([II)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/items/Item;->calculateBounds(Z)V

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->loadCollisions()V

    iget-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method protected loadCollisions()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mCollisions:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mCollisionIDs:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mCollisionIDs:[I

    iget v1, p0, Lcom/dchoc/idead/items/Item;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared([II)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mCollisions:[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    return-void
.end method

.method public loadIconAnimation()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimationID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimationID:I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    return-void
.end method

.method public unloadAnimations()V
    .locals 2

    iget-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    iget-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationIDs:[I

    iget-object v1, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->unloadShared([I[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x0

    iput-short v0, p0, Lcom/dchoc/idead/items/Item;->mAnimationReferences:S

    :cond_0
    return-void
.end method

.method public unloadIconAnimation()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->unload(Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/items/Item;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method
