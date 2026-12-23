.class public final Lcom/dchoc/hud/HUDCombo;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final GLOWING_DELAY:I = 0xfa

.field private static final STATE_ACTIVE:I = 0x2

.field private static final STATE_APPEARING:I = 0x1

.field private static final STATE_DISAPPEARING:I = 0x4

.field private static final STATE_FADING_OUT:I = 0x3

.field private static final STATE_INACTIVE:I = 0x0

.field private static final TIME_OF_FADING_OUT:I = 0xfa0

.field private static final WAITING_TIME_IN_ACTIVE_STATE:I = 0xbb8

.field private static smState:I


# instance fields
.field private mClickCount:I

.field private mComboAnimationMoveIn:Lcom/dchoc/spriteobject/SpriteObject;

.field private mComboAnimationMoveOut:Lcom/dchoc/spriteobject/SpriteObject;

.field private mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

.field private mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

.field private mComboState:Lcom/dchoc/hud/HUDInteger;

.field private mCurrentAnimationGlowIndex:I

.field private mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLastClickTime:J

.field private mLastGlowTime:J

.field private mLevel:I

.field private mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

.field private mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

.field private mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;


# direct methods
.method public constructor <init>(II)V
    .locals 9

    const/4 v8, -0x1

    const/4 v4, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-direct {p0, v8}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10051

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x13b0c

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5, v5, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_0
    const/4 v0, 0x5

    new-array v0, v0, [[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v1, v4, [Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10084

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x1008c

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10098

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v7

    aput-object v1, v0, v5

    new-array v1, v4, [Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10080

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100b8

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100a4

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v7

    aput-object v1, v0, v6

    new-array v1, v4, [Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100b4

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100ac

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10088

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v7

    aput-object v1, v0, v7

    new-array v1, v4, [Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10090

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100b0

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100a8

    invoke-direct {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v2, v1, v7

    aput-object v1, v0, v4

    const/4 v1, 0x4

    new-array v2, v4, [Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v3, Lcom/dchoc/spriteobject/SpriteObject;

    const v4, 0x1009c

    invoke-direct {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v3, v2, v5

    new-instance v3, Lcom/dchoc/spriteobject/SpriteObject;

    const v4, 0x100a0

    invoke-direct {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v3, v2, v6

    new-instance v3, Lcom/dchoc/spriteobject/SpriteObject;

    const v4, 0x100bc

    invoke-direct {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    aput-object v3, v2, v7

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10059

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboAnimationMoveIn:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x1005d

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboAnimationMoveOut:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10170

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5, v8, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboAnimationMoveIn:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    const v1, 0x10031

    const v2, 0x10029

    invoke-direct {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(II)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDCombo;->changeLevel(I)V

    iput p1, p0, Lcom/dchoc/hud/HUDCombo;->mPosX:I

    iput p2, p0, Lcom/dchoc/hud/HUDCombo;->mPosY:I

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    return-void
.end method

.method private changeLevel(I)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/idead/tuner/Tuner;->getNextCombo(I)Lcom/dchoc/idead/tuner/ComboDefinition;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    iput p1, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    iget v1, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    return-void
.end method

.method private setState(I)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    sput p1, Lcom/dchoc/hud/HUDCombo;->smState:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboAnimationMoveIn:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDCombo;->changeLevel(I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboAnimationMoveOut:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private updatePosition()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDCombo;->mPosY:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    sget v1, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v1, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-eq v1, v7, :cond_2

    sget v1, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-ne v1, v8, :cond_3

    :cond_2
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/dchoc/hud/HUDCombo;->mLastClickTime:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    add-int/lit16 v1, v1, -0xbb8

    int-to-float v1, v1

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v1, v2

    const/high16 v2, 0x457a0000    # 4000.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_3
    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mPosX:I

    iget v3, p0, Lcom/dchoc/hud/HUDCombo;->mPosY:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v1, v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mPosX:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/HUDCombo;->mPosY:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCombo;->mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mPosX:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v2, v3

    div-int/lit8 v1, v1, 0x2

    sub-int v1, v2, v1

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mPosY:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v4, p0, Lcom/dchoc/hud/HUDCombo;->mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    invoke-virtual {v3, v4, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mSymbolX:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDInteger;->setAlpha(F)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_4
    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-eq v0, v7, :cond_5

    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-ne v0, v8, :cond_0

    :cond_5
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_0
.end method

.method public increase()V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    :goto_0
    :pswitch_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/hud/HUDCombo;->mLastClickTime:J

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/ComboDefinition;->getRequiredItems()I

    move-result v1

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/ComboDefinition;->getRewardType()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    invoke-virtual {v2}, Lcom/dchoc/idead/tuner/ComboDefinition;->getRewards()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/objects/LootRewardManager;->addComboReward(II)V

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCombo;->changeLevel(I)V

    const/16 v0, 0x9b2

    const/16 v1, 0x50

    invoke-static {v0, v1, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const v0, 0x7f040021

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    if-lt v0, v3, :cond_0

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    iget v1, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    return-void

    :pswitch_2
    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x0

    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-eqz v0, :cond_5

    sget v0, Lcom/dchoc/hud/HUDCombo;->smState:I

    if-eq v0, v5, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterBack:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/hud/HUDCombo;->mLastGlowTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/hud/HUDCombo;->mLastGlowTime:J

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v1, v1, v2

    array-length v1, v1

    if-lt v0, v1, :cond_2

    iput v4, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, v4

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v1

    iget v0, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    mul-int/2addr v0, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    invoke-virtual {v2}, Lcom/dchoc/idead/tuner/ComboDefinition;->getRequiredItems()I

    move-result v2

    div-int/2addr v0, v2

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_3

    iget v1, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    iget-object v2, p0, Lcom/dchoc/hud/HUDCombo;->mNextCombo:Lcom/dchoc/idead/tuner/ComboDefinition;

    invoke-virtual {v2}, Lcom/dchoc/idead/tuner/ComboDefinition;->getRequiredItems()I

    move-result v2

    if-ge v1, v2, :cond_3

    add-int/lit8 v0, v0, -0x1

    :cond_3
    if-nez v0, :cond_4

    iget v1, p0, Lcom/dchoc/hud/HUDCombo;->mClickCount:I

    if-eqz v1, :cond_4

    add-int/lit8 v0, v0, 0x1

    :cond_4
    iget-object v1, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mLevel:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v1, v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationGlowIndex:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDCombo;->mComboMeterFills:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v4

    aget-object v2, v2, v4

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mComboState:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mStarExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_5
    return-void

    :pswitch_1
    invoke-direct {p0}, Lcom/dchoc/hud/HUDCombo;->updatePosition()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    goto/16 :goto_0

    :pswitch_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/hud/HUDCombo;->mLastClickTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCollectingRewards()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_6
    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    goto/16 :goto_0

    :pswitch_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/hud/HUDCombo;->mLastClickTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1b58

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    goto/16 :goto_0

    :pswitch_4
    invoke-direct {p0}, Lcom/dchoc/hud/HUDCombo;->updatePosition()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCombo;->mCurrentAnimationMove:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDCombo;->setState(I)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method
