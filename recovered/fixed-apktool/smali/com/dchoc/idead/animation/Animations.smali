.class public Lcom/dchoc/idead/animation/Animations;
.super Ljava/lang/Object;


# static fields
.field public static final ANIM_MARK_ACTION:I = 0x1

.field public static final ANIM_MARK_COUNT:I = 0x2

.field public static final ANIM_MARK_SFX:I


# instance fields
.field protected mAnimation:I

.field protected mAnimationMarks:[Z

.field protected mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

.field protected mItem:Lcom/dchoc/idead/items/Item;

.field protected mObject:Lcom/dchoc/idead/isometric/IsometricObject;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimationMarks:[Z

    return-void
.end method

.method protected static isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z
    .locals 1

    if-eqz p1, :cond_0

    if-ltz p0, :cond_0

    array-length v0, p1

    if-ge p0, v0, :cond_0

    aget-object v0, p1, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public changeAnimation(IZ)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v1, v0, v1

    if-eqz p2, :cond_1

    const/4 v0, -0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setLooping(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/Animations;->clearMarks()V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public clearMarks()V
    .locals 3

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/animation/Animations;->mAnimationMarks:[Z

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/animation/Animations;->mAnimationMarks:[Z

    aput-boolean v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public doDraw(FF)V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_0
    return-void
.end method

.method public getAnimation()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    return v0
.end method

.method public getAnimationCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v0, v0

    goto :goto_0
.end method

.method public getAnimationFrame()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentFrameIndex()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationFrameCount()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationFrameHeight()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameHeight()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationFramePivotX()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationFramePivotY()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationFrameWidth()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameWidth()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationMark(I)Z
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimationMarks:[Z

    aget-boolean v0, v0, p1

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimationMarks:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, p1

    return v0
.end method

.method public getElapsedTime()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/idead/animation/Animations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/animation/Animations;->loadAnimations(Lcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/Animations;->clearMarks()V

    return-void
.end method

.method public isAnimationFinished()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLooping()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected loadAnimations(Lcom/dchoc/idead/items/Item;)V
    .locals 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mItem:Lcom/dchoc/idead/items/Item;

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/animation/Animations;->unloadAnimations()V

    iput-object p1, p0, Lcom/dchoc/idead/animation/Animations;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    if-eqz v2, :cond_2

    array-length v0, v2

    new-array v0, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    move v0, v1

    :goto_1
    array-length v3, v2

    if-ge v0, v3, :cond_2

    aget-object v3, v2, v0

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v4, v2, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->clone()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    aput-object v4, v3, v0

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x0

    aput-object v4, v3, v0

    goto :goto_2

    :cond_2
    iput v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public remove()V
    .locals 0

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/Animations;->unloadAnimations()V

    return-void
.end method

.method public setAnimationFrame(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :cond_0
    return-void
.end method

.method public setElapsedTime(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    iget-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/Animations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimation:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    :cond_0
    return-void
.end method

.method protected unloadAnimations()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mItem:Lcom/dchoc/idead/items/Item;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->unload([Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/animation/Animations;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->unloadAnimations()V

    iput-object v1, p0, Lcom/dchoc/idead/animation/Animations;->mItem:Lcom/dchoc/idead/items/Item;

    goto :goto_0
.end method
