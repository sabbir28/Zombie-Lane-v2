.class public Lcom/dchoc/idead/characters/CharacterObject;
.super Lcom/dchoc/idead/objects/DynamicObject;


# static fields
.field public static final INITIAL_PATH_CAPACITY:I = 0x4

.field public static final STATE_DIG:I = 0x5

.field public static final STATE_DIG_CRAFTABLE:I = 0xd

.field public static final STATE_FINISH_ATTACK:I = 0xe

.field public static final STATE_HIT:I = 0x4

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_MELEE:I = 0x2

.field public static final STATE_MOVING:I = 0x1

.field public static final STATE_PUNCH:I = 0xa

.field public static final STATE_REPAIR:I = 0x7

.field public static final STATE_RESPAWN:I = 0x6

.field public static final STATE_SHOOT:I = 0x3

.field public static final STATE_SHOOT_BURST:I = 0xc

.field public static final STATE_SHOOT_CRAFTABLE:I = 0xb

.field public static final STATE_THROW:I = 0x9


# instance fields
.field protected mHealth:I

.field protected mHealthMax:I

.field protected mState:I

.field protected mTargetPath:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/objects/DynamicObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addHealth(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    iget v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealthMax:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealthMax:I

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    :cond_0
    return-void
.end method

.method protected changeState(I)V
    .locals 2

    const/4 v1, 0x1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    if-ne v0, v1, :cond_0

    if-eq p1, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/CharacterObject;->resetSpeed()V

    :cond_0
    iput p1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    return-void
.end method

.method protected changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/DynamicObject;->changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    return-void
.end method

.method public eventRecieved(I)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/math/Vec2;->set(FF)V

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/math/Vec2;->set(FF)V

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public getHealth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    return v0
.end method

.method public getHealthMax()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealthMax:I

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    return v0
.end method

.method public init(FFLcom/dchoc/idead/items/Item;FI)V
    .locals 1

    invoke-super {p0, p1, p2, p3, p4}, Lcom/dchoc/idead/objects/DynamicObject;->init(FFLcom/dchoc/idead/items/Item;F)V

    iput p5, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealthMax:I

    iput p5, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    return-void
.end method

.method public isAlive()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/DynamicObject;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/CharacterObject;->updateDirection()V

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/animation/Animations;->getAnimationMark(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    :cond_1
    :goto_1
    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0}, Lcom/dchoc/idead/animation/Animations;->isAnimationFinished()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    goto :goto_1
.end method

.method public moveTo(FF)Z
    .locals 10

    const/4 v4, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    if-nez v0, :cond_0

    :goto_0
    return v9

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    cmpl-float v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    cmpl-float v0, v0, p2

    if-nez v0, :cond_1

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    move v9, v8

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPathfinder()Lcom/dchoc/idead/pathfinding/Pathfinder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    iget-object v5, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    iget v3, p0, Lcom/dchoc/idead/characters/CharacterObject;->mType:I

    if-eq v3, v4, :cond_2

    move v6, v8

    :goto_1
    iget v3, p0, Lcom/dchoc/idead/characters/CharacterObject;->mType:I

    if-eq v3, v4, :cond_3

    move v7, v8

    :goto_2
    move v3, p1

    move v4, p2

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/pathfinding/Pathfinder;->findPath(FFFFLjava/util/Vector;ZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    sub-float v1, p2, v1

    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mInitialSpeed:F

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/characters/CharacterObject;->calculateSpeed(FFF)V

    :goto_3
    invoke-virtual {p0, v8}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    move v9, v8

    goto :goto_0

    :cond_2
    move v6, v9

    goto :goto_1

    :cond_3
    move v7, v9

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mInitialSpeed:F

    invoke-virtual {p0, v1, v0, v2}, Lcom/dchoc/idead/characters/CharacterObject;->calculateSpeed(FFF)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, v9}, Lcom/dchoc/idead/characters/CharacterObject;->changeState(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    goto/16 :goto_0
.end method

.method public remove()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/idead/objects/DynamicObject;->remove()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    return-void
.end method

.method public removeHealth(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    :cond_0
    return-void
.end method

.method public setHealth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mHealth:I

    return-void
.end method

.method public turnTo(FF)V
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    sub-float v1, p2, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x3

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    goto :goto_0

    :cond_1
    cmpl-float v0, v1, v4

    if-ltz v0, :cond_2

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    goto :goto_0
.end method

.method protected updateDirection()V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    check-cast v0, Lcom/dchoc/idead/animation/CharacterAnimations;

    invoke-virtual {v0}, Lcom/dchoc/idead/animation/CharacterAnimations;->getDirection()I

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    if-nez v2, :cond_1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeDirection(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    if-ne v2, v3, :cond_2

    if-eq v1, v3, :cond_2

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeDirection(I)V

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    if-ne v2, v4, :cond_3

    if-eq v1, v4, :cond_3

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeDirection(I)V

    goto :goto_0

    :cond_3
    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mDirection:I

    if-ne v2, v5, :cond_0

    if-eq v1, v5, :cond_0

    invoke-virtual {v0, v5}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeDirection(I)V

    goto :goto_0
.end method

.method public updatePosition(I)V
    .locals 7

    const/high16 v3, 0x447a0000    # 1000.0f

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    int-to-float v1, p1

    div-float/2addr v1, v3

    mul-float/2addr v1, v0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    int-to-float v2, p1

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    mul-float v0, v1, v1

    mul-float v3, v2, v2

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iget-object v4, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v4

    sub-float/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v5}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v0, v0

    mul-float/2addr v4, v4

    add-float/2addr v0, v4

    cmpl-float v0, v3, v0

    if-ltz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/characters/CharacterObject;->setPosition(FF)V

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/characters/CharacterObject;->setPosition(FF)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v5}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v6}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v4, v4

    mul-float/2addr v5, v5

    add-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_6

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/characters/CharacterObject;->setPosition(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mInitialSpeed:F

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/characters/CharacterObject;->calculateSpeed(FFF)V

    goto/16 :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mTargetPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/dchoc/idead/characters/CharacterObject;->mInitialSpeed:F

    invoke-virtual {p0, v1, v0, v2}, Lcom/dchoc/idead/characters/CharacterObject;->calculateSpeed(FFF)V

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/characters/CharacterObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/characters/CharacterObject;->setPosition(FF)V

    goto/16 :goto_0
.end method
