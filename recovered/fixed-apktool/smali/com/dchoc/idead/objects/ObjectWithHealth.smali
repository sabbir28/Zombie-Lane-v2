.class public Lcom/dchoc/idead/objects/ObjectWithHealth;
.super Lcom/dchoc/idead/objects/InteractiveObject;


# instance fields
.field protected mHealth:I


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/objects/InteractiveObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method


# virtual methods
.method public getHealth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    return v0
.end method

.method public getMaxHealth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getMaxHealth()I

    move-result v0

    return v0
.end method

.method public hasMaxHealth()Z
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getHealth()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getMaxHealth()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public increaseHealth(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->setHealth(I)V

    return-void
.end method

.method public init(FFLcom/dchoc/idead/items/DestructibleItem;)V
    .locals 4

    const/4 v0, 0x0

    const/4 v3, 0x1

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/InteractiveObject;->init(FFLcom/dchoc/idead/items/Item;)V

    invoke-virtual {p3}, Lcom/dchoc/idead/items/DestructibleItem;->getMaxHealth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    iget-object v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    if-eqz v1, :cond_0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/DestructibleItem;->getMaxHealth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v2}, Lcom/dchoc/idead/animation/Animations;->getAnimationCount()I

    move-result v2

    if-ne v1, v3, :cond_0

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v2, -0x1

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    if-gez v1, :cond_1

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1, v0, v3}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v2, -0x1

    if-le v1, v0, :cond_2

    add-int/lit8 v0, v2, -0x1

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public isAlive()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getHealth()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public reduceHealth(I)V
    .locals 2

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    sub-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->setHealth(I)V

    return-void
.end method

.method public remove()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->remove()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    return-void
.end method

.method public setHealth(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getMaxHealth()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mHealth:I

    return-void
.end method

.method protected updateAnimations(I)V
    .locals 4

    const/4 v3, 0x1

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/InteractiveObject;->updateAnimations(I)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getMaxHealth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1}, Lcom/dchoc/idead/animation/Animations;->getAnimationCount()I

    move-result v1

    if-le v1, v3, :cond_0

    if-le v0, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getHealth()I

    move-result v2

    sub-int/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1}, Lcom/dchoc/idead/animation/Animations;->getAnimation()I

    move-result v1

    if-eq v1, v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/objects/ObjectWithHealth;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v1, v0, v3}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    :cond_0
    return-void
.end method
