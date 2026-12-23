.class public abstract Lcom/dchoc/hud/HUDProgressbar;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field private mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

.field private mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

.field private mBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mCurrentValue:I

.field private mCurrentWidthOfClip:I

.field private mFill:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mForcedPosition:Z

.field protected mForcedX:I

.field protected mForcedY:I

.field private mIsAnimated:Z

.field protected mMaxValue:I

.field private mRefDimensions:[I

.field protected mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

.field private mTargetWidthOfClip:I

.field protected specialPos1X:I

.field protected specialPos1Y:I

.field protected specialPos2X:I

.field protected specialPos2Y:I


# direct methods
.method public constructor <init>(III)V
    .locals 4

    const/4 v3, 0x1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {p2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {p3}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10061

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10065

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v3, v1, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v0

    iput v2, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos1X:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos1Y:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos2X:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos2Y:I

    iput-boolean v3, p0, Lcom/dchoc/hud/HUDProgressbar;->mIsAnimated:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedPosition:Z

    return-void
.end method

.method private updateClip()V
    .locals 3

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mIsAnimated:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mTargetWidthOfClip:I

    :goto_0
    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    if-gez v0, :cond_0

    iput v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->hasAnimationTimeline()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    goto :goto_0
.end method


# virtual methods
.method public draw()V
    .locals 7

    const/4 v6, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedX:I

    iget v3, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedY:I

    iget-boolean v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedPosition:Z

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v4

    sub-int v4, v2, v4

    iget v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    invoke-static {v4, v6, v5, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :goto_0
    invoke-static {v6, v6, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedPosition:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v2, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :goto_1
    return-void

    :cond_0
    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iget v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    iget-object v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    invoke-static {v4, v6, v5, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mFill:Lcom/dchoc/spriteobject/SpriteObject;

    iget v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_1
.end method

.method public enableForcedPosition(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedPosition:Z

    return-void
.end method

.method protected finishAnimation()V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mTargetWidthOfClip:I

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    return-void
.end method

.method public getBackground()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getRefDimensions()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    return-object v0
.end method

.method public isInside(II)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    aget v2, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    aget v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    iget-object v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v6, 0x3

    aget v5, v5, v6

    if-lt p1, v2, :cond_0

    add-int/2addr v2, v4

    if-gt p1, v2, :cond_0

    if-lt p2, v3, :cond_0

    add-int v2, v3, v5

    if-gt p2, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mIsAnimated:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mTargetWidthOfClip:I

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mTargetWidthOfClip:I

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mTargetWidthOfClip:I

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentWidthOfClip:I

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v3, v1, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v0

    iput v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    iget-object v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v0

    iput v2, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos1X:I

    iget-object v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/hud/HUDProgressbar;->specialPos2X:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDProgressbar;->setRefDimensions()V

    :cond_2
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;I)V
    .locals 7

    const/4 v6, 0x1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDProgressbar;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1, v6}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    aget v2, v0, v6

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v3, 0x2

    aget v3, v0, v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v4, 0x3

    aget v4, v0, v4

    move-object v0, p0

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/hud/HUDProgressbar;->createTooltip(IIIII)V

    invoke-virtual {p1, v6}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0
.end method

.method public setForcedX(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedX:I

    return-void
.end method

.method public setForcedY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDProgressbar;->mForcedY:I

    return-void
.end method

.method public setMaxValue(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    if-ne p1, v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iput p1, p0, Lcom/dchoc/hud/HUDProgressbar;->mMaxValue:I

    invoke-direct {p0}, Lcom/dchoc/hud/HUDProgressbar;->updateClip()V

    goto :goto_0
.end method

.method public setRefDimensions()V
    .locals 7

    const/4 v3, 0x0

    const/4 v6, 0x3

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mPosX:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int v4, v2, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int v2, v3, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    :goto_0
    iget-object v5, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    aput v4, v5, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v4, 0x1

    aput v2, v3, v4

    iget-object v2, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    const/4 v3, 0x2

    aput v1, v2, v3

    iget-object v1, p0, Lcom/dchoc/hud/HUDProgressbar;->mRefDimensions:[I

    aput v0, v1, v6

    return-void

    :cond_0
    move v4, v2

    move v2, v3

    goto :goto_0
.end method

.method public setValue(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    if-ne p1, v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iput p1, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentValue:I

    invoke-direct {p0}, Lcom/dchoc/hud/HUDProgressbar;->updateClip()V

    goto :goto_0
.end method

.method public switchMode(Z)V
    .locals 3

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDProgressbar;->mCurrentAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0
.end method
