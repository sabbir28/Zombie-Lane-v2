.class public final Lcom/dchoc/hud/HUDItemMissionSlot;
.super Lcom/dchoc/hud/HUDItem;


# instance fields
.field private mBackground:Lcom/dchoc/hud/SlotBackground;

.field private mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mIcon:Lcom/dchoc/hud/HUDMissionIcon;

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/missions/Mission;)V
    .locals 10

    const/4 v9, 0x3

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v6, 0x4

    const/4 v5, 0x2

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItem;-><init>()V

    iput-object p1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mMission:Lcom/dchoc/idead/missions/Mission;

    const v0, 0x13b14

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mWidth:I

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mHeight:I

    new-instance v1, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v1, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDMissionIcon;-><init>()V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDMissionIcon;->setOptions(Lcom/dchoc/idead/missions/Mission;)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDMissionIcon;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDMissionIcon;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDMissionIcon;->setPosition(II)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x686

    invoke-virtual {v0, v1, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa78

    invoke-virtual {v0, v1, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    :goto_0
    new-array v0, v6, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v9

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMissionSlot;->initObjects()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v1

    invoke-virtual {v0, v1, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v1

    invoke-virtual {v0, v1, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0
.end method


# virtual methods
.method public freeImages()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->freeImages()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->freeImages()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->freeImages()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/hud/SlotBackground;->freeImages()V

    return-void
.end method

.method public getMission()Lcom/dchoc/idead/missions/Mission;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mMission:Lcom/dchoc/idead/missions/Mission;

    return-object v0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMissionSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDItemMissionSlot;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMissionSlot;->mIcon:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->doAction()V

    goto :goto_0
.end method
