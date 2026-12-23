.class public Lcom/dchoc/idead/objects/LootObject;
.super Lcom/dchoc/idead/objects/ObjectWithHealth;


# static fields
.field private static smAnimationLoaded:Z

.field private static smSpeechBubbleAnimation:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private mSpawnID:I


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    sget-boolean v0, Lcom/dchoc/idead/objects/LootObject;->smAnimationLoaded:Z

    if-nez v0, :cond_0

    const v0, 0x10be6

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/objects/LootObject;->smSpeechBubbleAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/objects/LootObject;->smAnimationLoaded:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    const/16 v1, 0x7c6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float v1, v0, v1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float v2, v0, v2

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v3

    const/16 v4, 0x7c6

    if-ne v3, v4, :cond_4

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootObject;->mAlerted:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/objects/LootObject;->smSpeechBubbleAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_2

    float-to-int v0, v1

    float-to-int v1, v2

    invoke-static {v0, v1, v6}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawArrow(III)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootObject;->mAlerted:Z

    if-nez v0, :cond_1

    const/16 v0, 0xf

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v0, 0x1e

    :cond_3
    float-to-int v1, v1

    float-to-int v2, v2

    sub-int v0, v2, v0

    invoke-static {v1, v0, v6}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawArrow(III)V

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    const/16 v3, 0x31

    if-ne v0, v3, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v0

    if-ne v0, v5, :cond_1

    float-to-int v0, v1

    float-to-int v1, v2

    invoke-static {v0, v1, v5}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawArrow(III)V

    goto :goto_0
.end method

.method public getSpawnID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/LootObject;->mSpawnID:I

    return v0
.end method

.method public init(FFLcom/dchoc/idead/items/DestructibleItem;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/ObjectWithHealth;->init(FFLcom/dchoc/idead/items/DestructibleItem;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/objects/LootObject;->mSpawnID:I

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/objects/LootObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x4

    invoke-virtual {p1, v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    goto :goto_0
.end method

.method public isNPC()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    const/16 v1, 0x7c6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setSpawnID(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/objects/LootObject;->mSpawnID:I

    return-void
.end method

.method protected showHealthBar()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->isNPC()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected showTooltip(Z)Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->isNPC()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
