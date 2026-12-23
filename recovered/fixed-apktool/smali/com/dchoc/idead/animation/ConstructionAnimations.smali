.class public Lcom/dchoc/idead/animation/ConstructionAnimations;
.super Lcom/dchoc/idead/animation/Animations;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/idead/animation/Animations;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    return-void
.end method


# virtual methods
.method public changeAnimation(IZ)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    if-eq v1, p1, :cond_0

    iget v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/items/ConstructionItem;->unloadAnimation(I)V

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/items/ConstructionItem;->loadAnimation(I)[Lcom/dchoc/spriteobject/SpriteObject;

    iput p1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/ConstructionAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    aget-object v1, v0, v1

    if-eqz p2, :cond_2

    const/4 v0, -0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setLooping(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/ConstructionAnimations;->clearMarks()V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected loadAnimations(Lcom/dchoc/idead/items/Item;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mItem:Lcom/dchoc/idead/items/Item;

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/animation/ConstructionAnimations;->unloadAnimations()V

    iput-object p1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mItem:Lcom/dchoc/idead/items/Item;

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0
.end method

.method public remove()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget v1, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/items/ConstructionItem;->unloadAnimation(I)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/animation/ConstructionAnimations;->mAnimation:I

    return-void
.end method

.method protected unloadAnimations()V
    .locals 0

    return-void
.end method
