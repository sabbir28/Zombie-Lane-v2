.class public Lcom/dchoc/idead/objects/FenceObject;
.super Lcom/dchoc/idead/objects/ObjectWithHealth;


# static fields
.field public static final ANIMATION_CORNER_LOWERLEFT:I = 0x3

.field public static final ANIMATION_CORNER_LOWERRIGHT:I = 0x4

.field public static final ANIMATION_CORNER_UPPERLEFT:I = 0x5

.field public static final ANIMATION_CORNER_UPPERRIGHT:I = 0x6

.field public static final ANIMATION_HORIZONTAL:I = 0x1

.field public static final ANIMATION_T_SECTION_DOWN:I = 0x7

.field public static final ANIMATION_T_SECTION_LEFT:I = 0x8

.field public static final ANIMATION_T_SECTION_RIGHT:I = 0x9

.field public static final ANIMATION_T_SECTION_UP:I = 0xa

.field public static final ANIMATION_VERTICAL:I = 0x0

.field public static final ANIMATION_X_SECTION:I = 0x2


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method

.method private setEdges(ZZZZ)V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_2

    if-nez p2, :cond_2

    if-nez p3, :cond_0

    if-eqz p4, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    :cond_1
    :goto_0
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/objects/FenceObject;->updateAnimations(I)V

    return-void

    :cond_2
    if-nez p1, :cond_3

    if-eqz p2, :cond_4

    :cond_3
    if-nez p3, :cond_4

    if-nez p4, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_4
    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    if-eqz p3, :cond_5

    if-eqz p4, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_6

    if-nez p2, :cond_6

    if-nez p3, :cond_6

    if-eqz p4, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_6
    if-eqz p1, :cond_7

    if-nez p2, :cond_7

    if-eqz p3, :cond_7

    if-nez p4, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_7
    if-nez p1, :cond_8

    if-eqz p2, :cond_8

    if-nez p3, :cond_8

    if-eqz p4, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_8
    if-nez p1, :cond_9

    if-eqz p2, :cond_9

    if-eqz p3, :cond_9

    if-nez p4, :cond_9

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_9
    if-nez p1, :cond_a

    if-eqz p2, :cond_a

    if-eqz p3, :cond_a

    if-eqz p4, :cond_a

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_a
    if-eqz p1, :cond_b

    if-eqz p2, :cond_b

    if-eqz p3, :cond_b

    if-nez p4, :cond_b

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_b
    if-eqz p1, :cond_c

    if-eqz p2, :cond_c

    if-nez p3, :cond_c

    if-eqz p4, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0x9

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto/16 :goto_0

    :cond_c
    if-eqz p1, :cond_1

    if-nez p2, :cond_1

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto/16 :goto_0
.end method


# virtual methods
.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->getMaxHealth()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    goto :goto_0
.end method

.method public getCollision()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    array-length v1, v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v2}, Lcom/dchoc/idead/animation/Animations;->getAnimation()I

    move-result v2

    if-lt v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1}, Lcom/dchoc/idead/animation/Animations;->getAnimation()I

    move-result v1

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public init(FFLcom/dchoc/idead/items/FenceItem;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/ObjectWithHealth;->init(FFLcom/dchoc/idead/items/DestructibleItem;)V

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->hasMaxHealth()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x4

    invoke-virtual {p1, v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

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
    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected updateAnimations(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0}, Lcom/dchoc/idead/animation/Animations;->getAnimationFrameCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->getMaxHealth()I

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/objects/FenceObject;->mHealth:I

    sub-int/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1}, Lcom/dchoc/idead/animation/Animations;->getAnimationFrame()I

    move-result v1

    if-eq v1, v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/objects/FenceObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/animation/Animations;->setAnimationFrame(I)V

    :cond_0
    return-void
.end method

.method public updateEdges()V
    .locals 7

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/FenceObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v2, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v0

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/objects/FenceObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v3, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v2

    :goto_1
    iget-object v3, p0, Lcom/dchoc/idead/objects/FenceObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v4, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iget-object v5, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v3

    :goto_2
    iget-object v4, p0, Lcom/dchoc/idead/objects/FenceObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v5, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    iget-object v6, p0, Lcom/dchoc/idead/objects/FenceObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v1

    :cond_0
    invoke-direct {p0, v0, v2, v3, v1}, Lcom/dchoc/idead/objects/FenceObject;->setEdges(ZZZZ)V

    :cond_1
    return-void

    :cond_2
    move v3, v1

    goto :goto_2

    :cond_3
    move v2, v1

    goto :goto_1

    :cond_4
    move v0, v1

    goto :goto_0
.end method
