.class public Lcom/dchoc/idead/animation/CharacterAnimations;
.super Lcom/dchoc/idead/animation/Animations;


# static fields
.field public static final ANIMATION_DIRECTIONS_COUNT:I = 0x3

.field public static final ANIMATION_DIRECTION_DOWN:I = 0x0

.field public static final ANIMATION_DIRECTION_SIDE:I = 0x2

.field public static final ANIMATION_DIRECTION_UP:I = 0x1

.field public static final DIRECTIONS_COUNT:I = 0x4

.field public static final DIRECTION_DOWN:I = 0x0

.field public static final DIRECTION_LEFT:I = 0x3

.field public static final DIRECTION_RIGHT:I = 0x2

.field public static final DIRECTION_UP:I = 0x1


# instance fields
.field protected mDirection:I

.field protected mInitialAnimation:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/idead/animation/Animations;-><init>()V

    iput p1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mInitialAnimation:I

    return-void
.end method


# virtual methods
.method public changeAnimation(IIZ)V
    .locals 0

    iput p2, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    invoke-virtual {p0, p1, p3}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeAnimation(IZ)V

    return-void
.end method

.method public changeAnimation(IZ)V
    .locals 2

    mul-int/lit8 v0, p1, 0x3

    iget v1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->getAnimationDirection(I)I

    move-result v1

    add-int/2addr v0, v1

    invoke-super {p0, v0, p2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    return-void
.end method

.method public changeDirection(I)V
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    if-ne p1, v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/animation/CharacterAnimations;->getAnimation()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/CharacterAnimations;->getElapsedTime()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/CharacterAnimations;->isLooping()Z

    move-result v2

    invoke-virtual {p0, v0, p1, v2}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeAnimation(IIZ)V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->setElapsedTime(I)V

    goto :goto_0
.end method

.method public doDraw(FF)V
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimation:I

    aget-object v1, v1, v2

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimation()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimation:I

    iget v1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->getAnimationDirection(I)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x3

    return v0
.end method

.method protected getAnimationDirection(I)I
    .locals 1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return v0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x2

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public getAnimationIndex(I)I
    .locals 2

    mul-int/lit8 v0, p1, 0x3

    iget v1, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->getAnimationDirection(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getDirection()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    return v0
.end method

.method public hasAnimation(I)Z
    .locals 5

    const/4 v0, 0x0

    mul-int/lit8 v2, p1, 0x3

    move v1, v0

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_0

    add-int v3, v2, v1

    iget-object v4, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v3, v4}, Lcom/dchoc/idead/animation/CharacterAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/idead/animation/Animations;->init(Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mDirection:I

    iget v0, p0, Lcom/dchoc/idead/animation/CharacterAnimations;->mInitialAnimation:I

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeAnimation(IZ)V

    return-void
.end method
