.class public final Lcom/dchoc/hud/HUDItemAchievement;
.super Lcom/dchoc/hud/HUDItem;


# static fields
.field public static final REWARD_NAMES:[I

.field public static final STATE_ALLSTARS:I = 0x4

.field public static final STATE_BRONZE:I = 0x0

.field public static final STATE_GOLD:I = 0x2

.field public static final STATE_PLATINUM:I = 0x3

.field public static final STATE_SILVER:I = 0x1

.field private static mFill:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mFillBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private allSlots:[Lcom/dchoc/hud/HUDImage;

.field private mAchievement:Lcom/dchoc/idead/missions/Achievement;

.field private mCurrentObjective:Lcom/dchoc/idead/missions/AchievementObjective;

.field private mCurrentValue:I

.field private mCurrentWidthOfClip:I

.field private mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mMaxValue:I

.field private mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

.field private mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

.field private mProgressTarget:Lcom/dchoc/hud/HUDTarget;

.field private mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mSlotBronze:Lcom/dchoc/hud/HUDImage;

.field private mSlotGold:Lcom/dchoc/hud/HUDImage;

.field private mSlotNormal1:Lcom/dchoc/hud/HUDImage;

.field private mSlotNormal2:Lcom/dchoc/hud/HUDImage;

.field private mSlotNormal3:Lcom/dchoc/hud/HUDImage;

.field private mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

.field private mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

.field private mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

.field private mSlotSilver:Lcom/dchoc/hud/HUDImage;

.field private mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

.field private mState:I

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private setsOfSlots:[[Lcom/dchoc/hud/HUDImage;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/hud/HUDItemAchievement;->REWARD_NAMES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xa79
        0xa7a
        0xa7b
        0xa7c
    .end array-data
.end method

.method public constructor <init>(Lcom/dchoc/idead/missions/Achievement;)V
    .locals 14

    const/4 v13, 0x2

    const/4 v12, 0x4

    const/4 v11, 0x1

    const/4 v10, 0x3

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDItem;-><init>(I)V

    iput-object p1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    const v0, 0x13a23

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Achievement;->getTitleTextID()I

    move-result v2

    invoke-virtual {v0, v2, v13}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    new-array v0, v12, [Lcom/dchoc/hud/HUDAutoTextField;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    move v2, v1

    :goto_0
    if-ge v2, v12, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v3, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v5, v2, 0x32

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v3, v0, v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, v2

    invoke-virtual {v0, v11}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v0, v2

    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->REWARD_NAMES:[I

    aget v4, v0, v2

    if-ne v2, v10, :cond_0

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    :goto_1
    invoke-virtual {v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_0
    invoke-static {v10}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-array v0, v12, [Lcom/dchoc/hud/HUDImage;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x10583

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    aput-object v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x1058b

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    aput-object v2, v0, v11

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x1058f

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    aput-object v2, v0, v13

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v0

    aget-object v0, v0, v1

    aget v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    aput-object v2, v0, v10

    move v0, v1

    :goto_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    sget-object v6, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    mul-int/lit8 v6, v6, 0x2

    div-int/lit8 v6, v6, 0x5

    add-int/2addr v5, v6

    invoke-virtual {v2, v4, v5}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    new-array v0, v12, [Lcom/dchoc/hud/HUDImage;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    move v0, v1

    :goto_3
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v4, Lcom/dchoc/hud/HUDImage;

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Achievement;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v5

    sget-object v6, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    sget-object v7, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v8, v0, 0x1

    invoke-virtual {v7, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    sget-object v7, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v8, v0, 0x1

    invoke-virtual {v7, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v7

    sget-object v8, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v9, v0, 0x1

    invoke-virtual {v8, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    invoke-direct {v4, v5, v6, v7, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    aput-object v4, v2, v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v2, 0x777

    if-ne v0, v2, :cond_4

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v2, 0x844

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v0, v0, v10

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v4, v4, v10

    invoke-virtual {v4, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    sub-int/2addr v2, v4

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v5, v5, v10

    invoke-virtual {v5, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v0, v2, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v0, v0, v10

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setClipRectangle(Lcom/dchoc/spriteobject/CollisionBox;)V

    :cond_4
    :goto_4
    filled-new-array {v10, v13}, [I

    move-result-object v0

    const-class v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lcom/dchoc/hud/HUDAutoTextField;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    move v2, v1

    :goto_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v0, v0

    if-ge v2, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, v2

    new-instance v4, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v6, v2, 0x3c

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v4, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, v2

    new-instance v4, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v6, v2, 0x46

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v4, v0, v11

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v4, v4, v2

    aget-object v4, v4, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v6

    aget-object v6, v6, v1

    aget v6, v6, v11

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v4, v4, v2

    aget-object v4, v4, v11

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v0

    aget-object v0, v0, v11

    aget v0, v0, v11

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_5

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v0, v0, v10

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v4, v4, v10

    invoke-virtual {v4, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v5, v5, v10

    invoke-virtual {v5, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    sub-int/2addr v2, v4

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    div-int/lit8 v5, v5, 0x5

    add-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v5, v5, v10

    invoke-virtual {v5, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v6, v6, v10

    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int/2addr v4, v5

    invoke-virtual {v0, v2, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto/16 :goto_4

    :cond_6
    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x50

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v11}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v2

    invoke-static {v10}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    const v0, 0x10587

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1081d

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mFillBackground:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1057b

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal1:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1057b

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1057b

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x10593

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal1:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v13}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x105a7

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x105a3

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x10567

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1059f

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v13}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDTarget;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDTarget;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    sget-object v3, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDTarget;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDTarget;->setCenterType(B)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    const/4 v0, 0x5

    new-array v0, v0, [[Lcom/dchoc/hud/HUDImage;

    new-array v2, v12, [Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal1:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v10

    aput-object v2, v0, v1

    new-array v2, v12, [Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v10

    aput-object v2, v0, v11

    new-array v2, v12, [Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v10

    aput-object v2, v0, v13

    new-array v2, v12, [Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v10

    aput-object v2, v0, v10

    new-array v2, v12, [Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v2, v10

    aput-object v2, v0, v12

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->setsOfSlots:[[Lcom/dchoc/hud/HUDImage;

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/dchoc/hud/HUDImage;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal1:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v11

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v13

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v10

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v12

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/4 v2, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->allSlots:[Lcom/dchoc/hud/HUDImage;

    const/16 v0, 0x1f

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v2, v0, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v11

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v13

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    aput-object v2, v0, v10

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal1:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v12

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal2:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/4 v2, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormal3:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotNormalBig:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/16 v2, 0x8

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotBronze:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/16 v2, 0x9

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotSilver:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/16 v2, 0xa

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotGold:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/16 v2, 0xb

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotPlatinum:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/16 v2, 0xc

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0xd

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0xe

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v13

    aput-object v3, v0, v2

    const/16 v2, 0xf

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    const/16 v2, 0x10

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v1

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v1

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0x12

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v11

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v11

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0x14

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v13

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x15

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v13

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0x16

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v2

    const/16 v2, 0x17

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x18

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0x19

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v13

    aput-object v3, v0, v2

    const/16 v2, 0x1a

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    const/16 v2, 0x1b

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x1c

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v11

    aput-object v3, v0, v2

    const/16 v2, 0x1d

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v13

    aput-object v3, v0, v2

    const/16 v2, 0x1e

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mObjects:[Lcom/dchoc/hud/HUDObject;

    :goto_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    if-ge v1, v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDObject;->setParent(Lcom/dchoc/hud/HUDObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_7
    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mWidth:I

    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mHeight:I

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->refresh()V

    return-void
.end method

.method private setValue(I)V
    .locals 3

    iget v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    if-eq v0, p1, :cond_2

    iput p1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mMaxValue:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentWidthOfClip:I

    iget v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    iget v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mMaxValue:I

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mMaxValue:I

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    iget v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentValue:I

    iget v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mMaxValue:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDTarget;->setValues(II)V

    :cond_2
    return-void
.end method


# virtual methods
.method public draw()V
    .locals 7

    const/4 v6, 0x5

    invoke-super {p0}, Lcom/dchoc/hud/HUDItem;->draw()V

    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mFillBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->getX()I

    move-result v1

    sget-object v2, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->getY()I

    move-result v2

    sget-object v3, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentWidthOfClip:I

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->getX()I

    move-result v0

    sget-object v1, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentWidthOfClip:I

    if-lez v1, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v3

    iget v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentWidthOfClip:I

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v5

    invoke-static {v0, v3, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/hud/HUDItemAchievement;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->getX()I

    move-result v3

    sget-object v4, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAchievement;->getY()I

    move-result v4

    sget-object v5, Lcom/dchoc/hud/HUDItemAchievement;->mSlotInfo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mProgressTarget:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTarget;->draw()V

    return-void
.end method

.method public refresh()V
    .locals 8

    const/4 v7, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v3, 0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->allSlots:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->allSlots:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_3
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v2, v2

    if-ge v0, v2, :cond_4

    move v2, v1

    :goto_4
    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v6, v6, v0

    array-length v6, v6

    if-ge v2, v6, :cond_3

    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v6, v6, v0

    aget-object v6, v6, v2

    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    move v0, v1

    :goto_5
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v2, v2

    if-ge v0, v2, :cond_5

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    move v0, v1

    :goto_6
    move v2, v1

    :goto_7
    iget v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    if-gt v2, v4, :cond_8

    move v4, v1

    :goto_8
    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->setsOfSlots:[[Lcom/dchoc/hud/HUDImage;

    aget-object v6, v6, v2

    array-length v6, v6

    if-ge v4, v6, :cond_7

    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->setsOfSlots:[[Lcom/dchoc/hud/HUDImage;

    aget-object v6, v6, v2

    aget-object v6, v6, v4

    invoke-virtual {v6, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :pswitch_0
    iput v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    move v0, v1

    goto :goto_6

    :pswitch_1
    iput v3, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    move v0, v3

    goto :goto_6

    :pswitch_2
    iput v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    move v0, v4

    goto :goto_6

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_6

    iput v7, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    move v0, v5

    goto :goto_6

    :cond_6
    iput v5, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    move v0, v5

    goto :goto_6

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_8
    iget v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    :goto_9
    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v4, v4

    if-ge v2, v4, :cond_9

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotTitles:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v4, v4, v2

    invoke-virtual {v4, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_9
    move v2, v1

    :goto_a
    iget v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    if-ge v2, v4, :cond_a

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPrizeIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v4, v4, v2

    invoke-virtual {v4, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_a
    iget v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    :goto_b
    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v4, v4

    if-ge v2, v4, :cond_b

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mRewardsIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v4, v4, v2

    invoke-virtual {v4, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_b
    iget v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    :goto_c
    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v4, v4

    if-ge v2, v4, :cond_d

    move v4, v1

    :goto_d
    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v6, v6, v2

    array-length v6, v6

    if-ge v4, v6, :cond_c

    iget-object v6, p0, Lcom/dchoc/hud/HUDItemAchievement;->mSlotRewards:[[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v6, v6, v2

    aget-object v6, v6, v4

    invoke-virtual {v6, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_d
    iget v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mState:I

    if-ne v2, v7, :cond_e

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mPlatinumReward:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :cond_e
    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentObjective:Lcom/dchoc/idead/missions/AchievementObjective;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentObjective:Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getGoal()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mMaxValue:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentObjective:Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getCounter()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDItemAchievement;->setValue(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAchievement;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAchievement;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Achievement;->getDescriptionTextID()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAchievement;->mCurrentObjective:Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/AchievementObjective;->getGoal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v5, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x3f
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
