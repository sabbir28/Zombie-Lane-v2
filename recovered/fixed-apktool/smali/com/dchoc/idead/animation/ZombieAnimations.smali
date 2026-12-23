.class public Lcom/dchoc/idead/animation/ZombieAnimations;
.super Lcom/dchoc/idead/animation/CharacterAnimations;


# static fields
.field public static final ANIMATION_RESPAWN_DRAW_IDLE_TIME:I = 0x1450


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/idead/animation/CharacterAnimations;-><init>(I)V

    return-void
.end method


# virtual methods
.method public doDraw(FF)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/ZombieAnimations;->getAnimation()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/ZombieAnimations;->getElapsedTime()I

    move-result v0

    const/16 v1, 0x1450

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/animation/ZombieAnimations;->mDirection:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/animation/ZombieAnimations;->getAnimationDirection(I)I

    move-result v0

    add-int/lit8 v1, v0, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/animation/ZombieAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v1, v0}, Lcom/dchoc/idead/animation/ZombieAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/animation/ZombieAnimations;->mDirection:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/animation/ZombieAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v2, v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/animation/CharacterAnimations;->doDraw(FF)V

    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/dchoc/idead/animation/CharacterAnimations;->init(Lcom/dchoc/idead/isometric/IsometricObject;)V

    return-void
.end method
