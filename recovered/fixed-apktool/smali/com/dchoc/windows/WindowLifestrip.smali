.class public final Lcom/dchoc/windows/WindowLifestrip;
.super Lcom/dchoc/windows/Window;


# static fields
.field protected static final COLLISION_ID_BUTTON:I = 0x4

.field protected static final COLLISION_ID_DESCRIPTION:I = 0x1

.field protected static final COLLISION_ID_HEADER:I = 0xa

.field protected static final COLLISION_ID_ICON:I = 0x2

.field public static final STATE_CLOSING_2:I = 0x5

.field public static final STATE_OPENING_2:I = 0x4


# instance fields
.field private mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

.field private mBluePercentSign:Lcom/dchoc/spriteobject/SpriteObject;

.field private mButton:Lcom/dchoc/hud/HUDButton;

.field private mCurrentIcon:Lcom/dchoc/spriteobject/SpriteObject;

.field private mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

.field private mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

.field private mElapsedTime:I

.field private mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private mProgressCurrent:I

.field private mProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

.field private mProgressStart:I

.field private mProgressStop:I

.field private mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

.field private mXRays:Lcom/dchoc/spriteobject/SpriteObject;

.field private numberOfTicks:I


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13a5b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10a4c

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowLifestrip;->initCollisions()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    const v0, 0x1093b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mXRays:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    const v0, 0x10a04

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10a44

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1335a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBluePercentSign:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x5dc0

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowLifestrip;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDButton;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    const v1, 0x10041

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iput v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStart:I

    iput v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStop:I

    iput v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-nez v0, :cond_0

    const/16 v0, 0x5dc0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowLifestrip;->close()V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setReversedPlayback(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    const/4 v0, 0x3

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    return-void
.end method

.method public draw()V
    .locals 12

    const/4 v6, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x4

    const/4 v8, 0x1

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    shr-int/lit8 v2, v3, 0x1

    shr-int/lit8 v5, v4, 0x1

    invoke-virtual {v0, v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-eq v0, v9, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-ne v0, v6, :cond_2

    :cond_0
    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-ne v0, v9, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v2

    invoke-virtual {v0, v10, v2, v8}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    add-int/2addr v0, v1

    :goto_0
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x14

    add-int/lit8 v0, v0, -0x14

    move v11, v2

    move v2, v0

    move v0, v11

    :goto_1
    sget-boolean v5, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mXRays:Lcom/dchoc/spriteobject/SpriteObject;

    shr-int/lit8 v6, v3, 0x1

    shr-int/lit8 v4, v4, 0x1

    invoke-virtual {v5, v6, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    sub-int v5, v3, v5

    div-int/lit8 v5, v5, 0x2

    iget-object v6, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    sub-int v5, v3, v5

    div-int/lit8 v5, v5, 0x2

    iget-object v6, p0, Lcom/dchoc/windows/WindowLifestrip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v6

    add-int/2addr v6, v2

    add-int/2addr v0, v6

    invoke-virtual {v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    invoke-virtual {p0, v10}, Lcom/dchoc/windows/WindowLifestrip;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentIcon:Lcom/dchoc/spriteobject/SpriteObject;

    div-int/lit8 v5, v3, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-virtual {p0, v9}, Lcom/dchoc/windows/WindowLifestrip;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v5

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    sub-int/2addr v4, v0

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v5

    sub-int v5, v3, v5

    div-int/lit8 v5, v5, 0x2

    add-int v6, v2, v0

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    sub-int v4, v3, v4

    div-int/lit8 v4, v4, 0x2

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    iget-object v6, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v6

    mul-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x64

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v6

    invoke-static {v4, v1, v5, v6}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v5

    sub-int v5, v3, v5

    div-int/lit8 v5, v5, 0x2

    add-int v6, v2, v0

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {v1, v1, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    div-int/lit8 v1, v3, 0x2

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v1, v4

    add-int/2addr v0, v2

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    iget v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    invoke-virtual {v4, v5}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDInteger;->draw()V

    iget-object v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mBluePercentSign:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v5, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentPercentage:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v5

    add-int/2addr v1, v5

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v9}, Lcom/dchoc/windows/WindowLifestrip;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->draw()V

    :cond_2
    return-void

    :cond_3
    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-ne v0, v6, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v2

    invoke-virtual {v0, v10, v2, v8}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    add-int/2addr v0, v1

    goto/16 :goto_0

    :cond_4
    move v2, v0

    move v0, v1

    goto/16 :goto_1

    :cond_5
    move v0, v1

    goto/16 :goto_0
.end method

.method public logicUpdate(I)V
    .locals 5

    const/4 v4, 0x4

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mXRays:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentIcon:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-eq v0, v4, :cond_1

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->numberOfTicks:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->numberOfTicks:I

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->numberOfTicks:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    iget v1, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStop:I

    if-ge v0, v1, :cond_2

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    :cond_2
    iput v2, p0, Lcom/dchoc/windows/WindowLifestrip;->numberOfTicks:I

    :cond_3
    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_4
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iput v4, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_4

    iput v2, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    const/4 v0, 0x5

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_4

    iput v3, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    goto :goto_0

    :pswitch_5
    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mElapsedTime:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_0
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_4
    .end packed-switch
.end method

.method public open()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setReversedPlayback(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mBackgroundFront:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    const v0, 0x7f040023

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mState:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    return-void
.end method

.method public setOptions(IIII)V
    .locals 6

    const v5, 0x10a6c

    packed-switch p2, :pswitch_data_0

    :goto_0
    :pswitch_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/windows/WindowLifestrip;->setOptions(IIIII)V

    return-void

    :pswitch_1
    const v5, 0x13a27

    goto :goto_0

    :pswitch_2
    const v5, 0x119fa

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x135
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setOptions(IIIII)V
    .locals 4

    const/4 v3, 0x0

    iput p3, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStart:I

    iput p4, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStop:I

    iget v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressStart:I

    iput v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mProgressCurrent:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mTitleField:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x5

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mDescriptionField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iput v3, p0, Lcom/dchoc/windows/WindowLifestrip;->mElapsedTime:I

    iput v3, p0, Lcom/dchoc/windows/WindowLifestrip;->numberOfTicks:I

    invoke-static {p5}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLifestrip;->mCurrentIcon:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method
