.class public abstract Lcom/dchoc/windows/Window;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final ALPHA_MAX:I = 0x80

.field public static final DEFAULT_AREA:Ljava/lang/String; = "main_view"

.field public static final STATE_CLOSED:I = 0x1

.field public static final STATE_CLOSING:I = 0x3

.field public static final STATE_OPENED:I = 0x0

.field public static final STATE_OPENING:I = 0x2

.field public static final STATE_WAITING:I = 0x4

.field private static final WINDOW_STATES:[Ljava/lang/String;


# instance fields
.field protected mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mButtonClose:Lcom/dchoc/hud/HUDButton;

.field protected mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

.field private mCurrentPosX:I

.field private mCurrentPosY:I

.field private mEnableFadeBackground:Z

.field protected mFadeBackground:Z

.field private mInvalidateSkipBackground:Z

.field protected mIsModal:Z

.field private mIsTooltipBubble:Z

.field protected mObjects:Lcom/dchoc/hud/HUDCollection;

.field private mPlayTooltipSound:Z

.field private mPrevPosY:[I

.field private mPrevStates:[I

.field protected mState:I

.field protected mTooltipScaleTimer:I

.field private mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "STATE_OPENED"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "STATE_CLOSED"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "STATE_OPENING"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "STATE_CLOSING"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "STATE_WAITING"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/windows/Window;->WINDOW_STATES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/16 v1, 0x8

    const/4 v3, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput-boolean v2, p0, Lcom/dchoc/windows/Window;->mFadeBackground:Z

    iput-boolean v2, p0, Lcom/dchoc/windows/Window;->mIsModal:Z

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    iput-boolean v3, p0, Lcom/dchoc/windows/Window;->mInvalidateSkipBackground:Z

    iput v2, p0, Lcom/dchoc/windows/Window;->mState:I

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x1083d

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x1082a

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iput-boolean v2, p0, Lcom/dchoc/windows/Window;->mEnableFadeBackground:Z

    new-instance v0, Lcom/dchoc/idead/tracking/WindowEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/WindowEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    return-void
.end method


# virtual methods
.method public addTrackingEvent(Lcom/dchoc/idead/tracking/WindowEvent;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    return-void
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method public close()V
    .locals 2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/Window;->setState(I)V

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getWindowName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/WindowEvent;->trackClose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public closeForced()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/Window;->setState(I)V

    return-void
.end method

.method protected constructCloseButton(I)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    const v3, 0x10549

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v0, p0, Lcom/dchoc/windows/Window;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    :cond_0
    return-void
.end method

.method public draw()V
    .locals 10

    const/4 v1, 0x1

    const/4 v9, 0x0

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    if-eq v0, v1, :cond_3

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v6

    invoke-static {v9, v9, v5, v6}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-boolean v5, p0, Lcom/dchoc/windows/Window;->mEnableFadeBackground:Z

    if-eqz v5, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->fadeBackground()V

    :cond_0
    iget-object v5, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iget v6, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iget v7, p0, Lcom/dchoc/windows/Window;->mWidth:I

    shr-int/lit8 v7, v7, 0x1

    add-int/2addr v6, v7

    iget v7, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    iget v8, p0, Lcom/dchoc/windows/Window;->mHeight:I

    shr-int/lit8 v8, v8, 0x1

    add-int/2addr v7, v8

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    iget-object v5, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDCollection;->draw()V

    sget-boolean v5, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v5, :cond_2

    const/high16 v5, 0xff0000

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget v5, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iget v6, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    iget v7, p0, Lcom/dchoc/windows/Window;->mWidth:I

    iget v8, p0, Lcom/dchoc/windows/Window;->mHeight:I

    invoke-static {v5, v6, v7, v8}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_2
    invoke-static {v0, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_3
    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->SKIP_GAME_REFRESH_BEHIND_WINDOWS:Z

    if-eqz v0, :cond_6

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    array-length v2, v2

    if-ge v0, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    iget-object v3, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    iget v2, p0, Lcom/dchoc/windows/Window;->mState:I

    aput v2, v0, v9

    :goto_1
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    array-length v0, v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    add-int/lit8 v3, v1, -0x1

    aget v2, v2, v3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    iget v1, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    aput v1, v0, v9

    :cond_6
    return-void
.end method

.method public drawImageCentered(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getX()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getY()I

    move-result v1

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    return-void
.end method

.method public drawStringCentered(ILjava/lang/String;I)V
    .locals 4

    invoke-static {p1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getX()I

    move-result v1

    invoke-virtual {p0, p3}, Lcom/dchoc/windows/Window;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0, p3}, Lcom/dchoc/windows/Window;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getY()I

    move-result v2

    invoke-virtual {p0, p3}, Lcom/dchoc/windows/Window;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    const/16 v3, 0x11

    invoke-virtual {v0, p2, v1, v2, v3}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    return-void
.end method

.method public enableFadeBackground(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/windows/Window;->mEnableFadeBackground:Z

    return-void
.end method

.method protected fadeBackground()V
    .locals 4

    const/high16 v3, 0x43000000    # 128.0f

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mFadeBackground:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    if-nez v0, :cond_2

    const/16 v0, 0x80

    :goto_0
    const/4 v2, 0x1

    sget-boolean v3, Lcom/dchoc/idead/tuner/Tuner;->SKIP_GAME_REFRESH_BEHIND_WINDOWS:Z

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->skipDrawingBackground()Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v1

    :cond_0
    if-eqz v2, :cond_1

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-static {v1, v1, v0, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_1
    return-void

    :cond_2
    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v2

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    mul-float/2addr v0, v3

    float-to-int v0, v0

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v2

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    mul-float/2addr v0, v3

    sub-float v0, v3, v0

    float-to-int v0, v0

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method public freeImages()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->freeImages()V

    return-void
.end method

.method public getActiveAreaName()Ljava/lang/String;
    .locals 1

    const-string v0, "main_view"

    return-object v0
.end method

.method public getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    return-object v0
.end method

.method public getCollisionBoxHeight(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    return v0
.end method

.method public getCollisionBoxWidth(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    return v0
.end method

.method public getCollisionBoxX(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    return v0
.end method

.method public getCollisionBoxY(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    return v0
.end method

.method public getOpenSoundEffect()I
    .locals 1

    const v0, 0x7f040016

    return v0
.end method

.method public getTrackingEvent()Lcom/dchoc/idead/tracking/WindowEvent;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    return-object v0
.end method

.method public getType()B
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getWindowName()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mId:I

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindowName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWindowTypeID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mId:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    return v0
.end method

.method protected initCollisions()V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/windows/Window;->mPosX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/windows/Window;->mPosY:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/windows/Window;->mWidth:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/Window;->mHeight:I

    goto :goto_0
.end method

.method public initialize()V
    .locals 0

    return-void
.end method

.method public invalidate()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/Window;->mInvalidateSkipBackground:Z

    return-void
.end method

.method public isClosed()Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/dchoc/windows/Window;->mState:I

    if-eq v2, v1, :cond_0

    iget v2, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    :goto_0
    return v0

    :cond_2
    iget v2, p0, Lcom/dchoc/windows/Window;->mState:I

    if-ne v2, v1, :cond_3

    :goto_1
    move v0, v1

    goto :goto_0

    :cond_3
    move v1, v0

    goto :goto_1
.end method

.method public isClosing()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isModal()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsModal:Z

    return v0
.end method

.method public isOpened()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isOpening()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isTooltipBubble()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 7

    const/16 v1, 0x2710

    const/4 v6, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    goto :goto_0

    :pswitch_2
    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mPlayTooltipSound:Z

    if-eqz v0, :cond_1

    iput-boolean v5, p0, Lcom/dchoc/windows/Window;->mPlayTooltipSound:Z

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getOpenSoundEffect()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    iget v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    const/16 v1, 0xfa

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/Window;->setState(I)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getOpenSoundEffect()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    iget v2, p0, Lcom/dchoc/windows/Window;->mPosX:I

    invoke-virtual {v0, v4, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iget v2, p0, Lcom/dchoc/windows/Window;->mPosY:I

    invoke-virtual {v0, v6, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    add-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/Window;->setState(I)V

    goto :goto_0

    :pswitch_3
    iput-boolean v5, p0, Lcom/dchoc/windows/Window;->mInvalidateSkipBackground:Z

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    iget v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    if-gtz v0, :cond_0

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/Window;->setState(I)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    iget v2, p0, Lcom/dchoc/windows/Window;->mPosX:I

    invoke-virtual {v0, v4, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iget v2, p0, Lcom/dchoc/windows/Window;->mPosY:I

    invoke-virtual {v0, v6, v1, v4}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    add-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/Window;->setState(I)V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public open()V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/Window;->mPlayTooltipSound:Z

    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/Window;->setState(I)V

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getWindowName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/WindowEvent;->trackShown(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public openForced()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/Window;->setState(I)V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsModal:Z

    invoke-virtual {p1, v0}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    return-void
.end method

.method protected setAsTooltipBubble()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    return-void
.end method

.method public setCurrentPosY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    return-void
.end method

.method protected setState(I)V
    .locals 4

    const/16 v3, 0x2710

    const/4 v2, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/windows/Window;->mState:I

    return-void

    :pswitch_0
    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xfa

    iput v0, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationOut:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto :goto_0

    :pswitch_1
    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mIsTooltipBubble:Z

    if-eqz v0, :cond_1

    iput v1, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iput v1, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    iput v1, p0, Lcom/dchoc/windows/Window;->mTooltipScaleTimer:I

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/Window;->mAnimationIn:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iput v3, p0, Lcom/dchoc/windows/Window;->mCurrentPosX:I

    iput v3, p0, Lcom/dchoc/windows/Window;->mCurrentPosY:I

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setWindowTypeID(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/windows/Window;->mId:I

    return-void
.end method

.method public skipDrawingBackground()Z
    .locals 6

    const/4 v2, 0x1

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->SKIP_GAME_REFRESH_BEHIND_WINDOWS:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    :sswitch_0
    return v1

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/Window;->mState:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/windows/Window;->mInvalidateSkipBackground:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/Window;->mId:I

    sparse-switch v0, :sswitch_data_0

    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    array-length v3, v3

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/windows/Window;->mPrevStates:[I

    aget v3, v3, v0

    if-nez v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_2
    iget-object v3, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    array-length v3, v3

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    aget v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/Window;->mPrevPosY:[I

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    if-ne v3, v4, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    move v1, v2

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_0
        0x6 -> :sswitch_0
        0x7 -> :sswitch_0
        0x11 -> :sswitch_0
        0x15 -> :sswitch_0
        0x1e -> :sswitch_0
    .end sparse-switch
.end method

.method public trackTab()V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/Window;->mWindowEvent:Lcom/dchoc/idead/tracking/WindowEvent;

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getWindowName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/windows/Window;->getActiveAreaName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/tracking/WindowEvent;->trackTab(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
