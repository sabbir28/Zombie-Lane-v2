.class public Lcom/dchoc/hud/HUDItemSurvivalTip;
.super Lcom/dchoc/hud/HUDItem;


# instance fields
.field private mCounter:Lcom/dchoc/hud/HUDTarget;

.field private mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

.field private mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mThumbnail:Lcom/dchoc/hud/HUDImage;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(ILcom/dchoc/idead/missions/Mission;I)V
    .locals 11

    const/16 v10, 0x15

    const/4 v9, 0x2

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/16 v6, 0x14

    invoke-direct {p0, p1}, Lcom/dchoc/hud/HUDItem;-><init>(I)V

    iput-object p2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mMission:Lcom/dchoc/idead/missions/Mission;

    const v0, 0x139fc

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mWidth:I

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mHeight:I

    new-instance v1, Lcom/dchoc/hud/SlotBackground;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a74

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v7}, Lcom/dchoc/hud/HUDImage;->setSemitransparent(Z)V

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p2}, Lcom/dchoc/idead/missions/Mission;->getIconID()I

    move-result v2

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mThumbnail:Lcom/dchoc/hud/HUDImage;

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v2

    invoke-virtual {v1, v2, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x5d8

    invoke-virtual {v1, v2, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSemitransparent(Z)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x16

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v1, Lcom/dchoc/hud/HUDTarget;

    const v2, 0x138ee

    const v3, 0x13a67

    invoke-direct {v1, v2, v3}, Lcom/dchoc/hud/HUDTarget;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v1, p1, p3}, Lcom/dchoc/hud/HUDTarget;->setValues(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    const/16 v2, 0x16

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    const/16 v3, 0x16

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDTarget;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDTarget;->setPosition(II)V

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mThumbnail:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v9

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mObjects:[Lcom/dchoc/hud/HUDObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemSurvivalTip;->initObjects()V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemSurvivalTip;->refresh()V

    return-void
.end method


# virtual methods
.method public refresh()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mThumbnail:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mThumbnail:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mCounter:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedThumbnail:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemSurvivalTip;->mLockedTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto :goto_0
.end method
