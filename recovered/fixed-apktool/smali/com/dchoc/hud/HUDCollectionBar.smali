.class public final Lcom/dchoc/hud/HUDCollectionBar;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final STATE_CLOSED:I = 0x0

.field private static final STATE_CLOSING:I = 0x4

.field private static final STATE_ICON_APPEAR:I = 0x2

.field private static final STATE_OPENED:I = 0x3

.field private static final STATE_OPENING:I = 0x1

.field private static mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

.field private static mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mIcons:[Lcom/dchoc/hud/HUDImage;

.field private static mNewCounter:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mNewIcon:Lcom/dchoc/hud/HUDImage;

.field private static mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mPanel:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# instance fields
.field private mCollection:Lcom/dchoc/idead/items/Collection;

.field private mItem:Lcom/dchoc/idead/items/CollectibleItem;

.field private mLastTimeCollectiblePicked:J

.field private mState:I


# direct methods
.method protected constructor <init>()V
    .locals 6

    const/4 v5, 0x5

    const/4 v1, 0x0

    const/16 v0, 0x19

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const v0, 0x13ae8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ae4

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b30

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ae0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mPanel:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mPanel:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-array v0, v5, [Lcom/dchoc/hud/HUDImage;

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v3, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v3}, Lcom/dchoc/hud/HUDImage;-><init>()V

    aput-object v3, v2, v0

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    sget-object v3, Lcom/dchoc/hud/HUDCollectionBar;->mPanel:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-array v0, v5, [Lcom/dchoc/hud/HUDAutoTextField;

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    array-length v0, v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v3, Lcom/dchoc/hud/HUDCollectionBar;->mPanel:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v4, v1, 0x6

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v2, v0, v1

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 4

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    packed-switch v1, :pswitch_data_0

    :cond_0
    :pswitch_0
    return-void

    :pswitch_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDCollectionBar;->mPosX:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/hud/HUDCollectionBar;->setPosition(II)V

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mPanel:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCollectionBar;->getX()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCollectionBar;->getY()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->draw()V

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 6

    const/4 v3, 0x3

    const/4 v5, 0x0

    const/4 v4, 0x1

    iget v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v4, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mPosX:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5, v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v5, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    invoke-virtual {v0, v3, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mNewIcon:Lcom/dchoc/hud/HUDImage;

    shr-int/lit8 v2, v2, 0x18

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setAlpha(F)V

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mNewIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v2, 0x3a800000    # 9.765625E-4f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_1

    iput v3, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mNewCounter:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mNewIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setAlpha(F)V

    :cond_1
    iput v5, p0, Lcom/dchoc/hud/HUDCollectionBar;->mPosX:I

    goto :goto_0

    :pswitch_3
    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v4, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mPosX:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    iput v5, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    goto/16 :goto_0

    :pswitch_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/hud/HUDCollectionBar;->mLastTimeCollectiblePicked:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    const/4 v0, 0x4

    iput v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mClosingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5, v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_2
    iput v5, p0, Lcom/dchoc/hud/HUDCollectionBar;->mPosX:I

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method public newCollectiblePickedUp(Lcom/dchoc/idead/items/CollectibleItem;)V
    .locals 10

    const/4 v9, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/dchoc/hud/HUDCollectionBar;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    iget-object v4, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getCollectionByCollectible(Lcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/idead/items/Collection;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    iget-object v2, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-static {v0, v2}, Lcom/dchoc/idead/items/ItemManager;->getItemPositionInCollection(Lcom/dchoc/idead/items/CollectibleItem;Lcom/dchoc/idead/items/Collection;)I

    move-result v5

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/dchoc/hud/HUDCollectionBar;->mLastTimeCollectiblePicked:J

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Collection;->getTitleID()I

    move-result v2

    invoke-virtual {v0, v2, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v2

    array-length v2, v2

    if-ge v0, v2, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    iget-object v6, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v6}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v6

    aget v6, v6, v0

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v6

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    iget-object v7, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v7}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v7

    aget v7, v7, v0

    invoke-static {v7}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v0

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-virtual {v2, v7}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v7, v2, v0

    if-nez v6, :cond_1

    const v2, 0x3e4ccccd    # 0.2f

    :goto_2
    invoke-virtual {v7, v2}, Lcom/dchoc/hud/HUDImage;->setAlpha(F)V

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v2, v2, v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "x"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    sget-object v2, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v7, v2, v0

    if-lez v6, :cond_2

    if-eq v0, v5, :cond_2

    move v2, v3

    :goto_3
    invoke-virtual {v7, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    move v2, v1

    goto :goto_3

    :cond_3
    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v0, v0, v5

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mNewIcon:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mCounters:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, v5

    sput-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mNewCounter:Lcom/dchoc/hud/HUDAutoTextField;

    iget v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iput v3, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto/16 :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollectionBar;->mCollection:Lcom/dchoc/idead/items/Collection;

    if-ne v4, v0, :cond_4

    iput v3, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mOpeningAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto/16 :goto_0

    :cond_4
    iput v9, p0, Lcom/dchoc/hud/HUDCollectionBar;->mState:I

    sget-object v0, Lcom/dchoc/hud/HUDCollectionBar;->mIconAppearingAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method
