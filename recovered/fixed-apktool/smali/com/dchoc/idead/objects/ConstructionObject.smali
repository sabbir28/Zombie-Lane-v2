.class public Lcom/dchoc/idead/objects/ConstructionObject;
.super Lcom/dchoc/idead/objects/InteractiveObject;


# static fields
.field public static final ANIMATION_PARTS_READY:I = 0x1

.field public static final ANIMATION_READY:I = 0x2

.field public static final ANIMATION_UNDER_CONSTRUCTION:I = 0x0

.field public static final ANIMATION_UPGRADED:I = 0x3

.field public static final STATE_PARTS_READY:I = 0x1

.field public static final STATE_READY:I = 0x2

.field public static final STATE_UNDER_CONSTRUCTION:I = 0x0

.field public static final STATE_UPGRADED:I = 0x3


# instance fields
.field private mClicks:I

.field protected mState:I


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/objects/InteractiveObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method


# virtual methods
.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public changeState(I)V
    .locals 3

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public getClicks()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    return v0
.end method

.method public increaseClicks(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget v1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    iget v1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getRequiredClicks()I

    move-result v2

    if-le v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getRequiredClicks()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    :cond_0
    return-void
.end method

.method public init(FFLcom/dchoc/idead/items/Item;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/dchoc/idead/objects/ConstructionObject;->init(FFLcom/dchoc/idead/items/Item;I)V

    return-void
.end method

.method public init(FFLcom/dchoc/idead/items/Item;I)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/InteractiveObject;->init(FFLcom/dchoc/idead/items/Item;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    invoke-virtual {p0, p4}, Lcom/dchoc/idead/objects/ConstructionObject;->changeState(I)V

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 7

    const/16 v6, 0x6af

    const/16 v5, 0xa

    const/16 v4, 0x9

    const/4 v3, 0x3

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMissionToUnlockBuildingParts()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v5}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowFinishConstruction;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowFinishConstruction;->setConstruction(Lcom/dchoc/idead/objects/ConstructionObject;)V

    invoke-static {v5}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-static {v6}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenX()F

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenY()F

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->addFloater(Ljava/lang/String;FF)V

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    if-ne v0, v3, :cond_6

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMissionToUnlockCrafting()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowCrafting;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowCrafting;->setConstruction(Lcom/dchoc/idead/objects/ConstructionObject;)V

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_2
    move-object v0, v1

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-static {v6}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenX()F

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenY()F

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->addFloater(Ljava/lang/String;FF)V

    goto :goto_2

    :cond_6
    invoke-virtual {p1, v3, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    goto :goto_0
.end method

.method public isCompleted()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHiddenable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isPoolable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUpgraded()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/InteractiveObject;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget v1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getRequiredClicks()I

    move-result v0

    if-ne v1, v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/ConstructionObject;->changeState(I)V

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setClicks(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mClicks:I

    return-void
.end method

.method protected showTooltip(Z)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget v1, p0, Lcom/dchoc/idead/objects/ConstructionObject;->mState:I

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
