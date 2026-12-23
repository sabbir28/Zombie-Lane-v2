.class public Lcom/dchoc/idead/objects/FarmingObject;
.super Lcom/dchoc/idead/objects/StaticObject;


# instance fields
.field private mAttacked:Z

.field private mDestroyed:Z

.field private mDestructTimestamp:J

.field private mHarvested:Z

.field private mRevived:Z

.field private mTimestamp:J

.field private mWithered:Z


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/objects/StaticObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method


# virtual methods
.method public attack(Lcom/dchoc/idead/characters/ZombieCharacter;)V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/objects/FarmingObject;->isUnderAttack(Lcom/dchoc/idead/characters/ZombieCharacter;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/FarmingObject;->setAttacked(Z)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestructTimestamp:J

    :cond_0
    return-void
.end method

.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/StaticObject;->changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/FarmingObject;->setAttacked(Z)V

    return-void
.end method

.method public disableAttack()V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/FarmingObject;->isUnderAttack(Lcom/dchoc/idead/characters/ZombieCharacter;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    :cond_0
    return-void
.end method

.method public getDestructTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestructTimestamp:J

    return-wide v0
.end method

.method public getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    return-wide v0
.end method

.method public harvest()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    const/16 v1, 0x792

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->resetTimestamp()V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    return-void
.end method

.method public init(FFLcom/dchoc/idead/items/FarmingItem;)V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/StaticObject;->init(FFLcom/dchoc/idead/items/Item;)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    iput-boolean v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mWithered:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mRevived:Z

    iput-boolean v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 3

    const/16 v2, 0x1c

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowWitheredCrops;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowWitheredCrops;->setTarget(Lcom/dchoc/idead/objects/FarmingObject;)V

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x5

    invoke-virtual {p1, v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    goto :goto_0
.end method

.method public isAdult()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isAlive()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    iget-boolean v1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    const/16 v1, 0x792

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isAttacked()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    return v0
.end method

.method public isAutomatic()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    const/16 v1, 0x792

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDestroyed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    return v0
.end method

.method public isGrowing()Z
    .locals 4

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isRevived()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canGrow()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v2

    if-nez v2, :cond_0

    iget-wide v2, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    invoke-static {v2, v3}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v0

    if-gt v2, v0, :cond_2

    const/4 v0, 0x1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method

.method public isHarvested()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    return v0
.end method

.method public isHiddenable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isRevived()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mRevived:Z

    return v0
.end method

.method public isUnderAttack(Lcom/dchoc/idead/characters/ZombieCharacter;)Z
    .locals 5

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz p1, :cond_0

    if-eqz p1, :cond_2

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTargetCrop()Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public isWithered()Z
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return v1

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mWithered:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mRevived:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public logicUpdate(I)I
    .locals 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/StaticObject;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_1

    move v1, v0

    :cond_0
    :goto_0
    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isRevived()Z

    move-result v3

    if-nez v3, :cond_2

    iget-wide v3, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    invoke-static {v3, v4}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getWitherTime()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canGrow()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v0

    :goto_1
    add-int/2addr v0, v4

    if-le v3, v0, :cond_5

    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mWithered:Z

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    if-nez v0, :cond_3

    iget-wide v3, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestructTimestamp:J

    invoke-static {v3, v4}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v3

    long-to-int v0, v3

    const v3, 0x36ee80

    if-le v0, v3, :cond_6

    :goto_3
    iput-boolean v1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setAttacked(Z)V

    :cond_3
    move v1, v2

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_1

    :cond_5
    move v0, v2

    goto :goto_2

    :cond_6
    move v1, v2

    goto :goto_3
.end method

.method public resetTimestamp()V
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    return-void
.end method

.method public setAttacked(Z)V
    .locals 3

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v1

    const/16 v2, 0x792

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAttacked:Z

    :cond_1
    return-void
.end method

.method public setDestroyed(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    return-void
.end method

.method public setDestructTimestamp(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestructTimestamp:J

    return-void
.end method

.method public setHarvested(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    return-void
.end method

.method public setRevived(Z)V
    .locals 1

    const/4 v0, 0x0

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mRevived:Z

    if-eqz p1, :cond_0

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mWithered:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    :cond_0
    return-void
.end method

.method public setTimestamp(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    return-void
.end method

.method public setWithered(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mWithered:Z

    return-void
.end method

.method protected showHealthBar()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected showTooltip(Z)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected updateAnimations(I)V
    .locals 7

    const/16 v6, 0x792

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    iget-object v1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1}, Lcom/dchoc/idead/animation/Animations;->getAnimationFrameCount()I

    move-result v3

    add-int/lit8 v4, v3, -0x1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v1, v3, -0x2

    :goto_0
    add-int/lit8 v3, v3, -0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v5

    if-nez v5, :cond_0

    iget-boolean v5, p0, Lcom/dchoc/idead/objects/FarmingObject;->mDestroyed:Z

    if-eqz v5, :cond_3

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    :cond_1
    :goto_1
    return-void

    :cond_2
    add-int/lit8 v1, v3, -0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v4

    if-eqz v4, :cond_7

    iget-boolean v4, p0, Lcom/dchoc/idead/objects/FarmingObject;->mHarvested:Z

    if-eqz v4, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    goto :goto_1

    :cond_4
    iget-wide v4, p0, Lcom/dchoc/idead/objects/FarmingObject;->mTimestamp:J

    invoke-static {v4, v5}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v4

    long-to-int v4, v4

    mul-int/2addr v1, v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v4

    div-int/2addr v1, v4

    if-gez v1, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    if-ne v0, v6, :cond_9

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->resetTimestamp()V

    move v0, v2

    :goto_2
    iget-object v1, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    goto :goto_1

    :cond_5
    if-le v1, v3, :cond_8

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    if-ne v0, v6, :cond_6

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->resetTimestamp()V

    :cond_6
    move v0, v3

    goto :goto_2

    :cond_7
    iget-object v0, p0, Lcom/dchoc/idead/objects/FarmingObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    goto :goto_1

    :cond_8
    move v0, v1

    goto :goto_2

    :cond_9
    move v0, v2

    goto :goto_2
.end method
