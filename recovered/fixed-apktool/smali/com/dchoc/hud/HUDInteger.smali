.class public final Lcom/dchoc/hud/HUDInteger;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field private mAlpha:F

.field private mDigits:Lcom/dchoc/spriteobject/SpriteObject;

.field private mDigitsChanged:I

.field private mEffect:Lcom/dchoc/spriteobject/SpriteObject;

.field private mEffectTimer:I

.field private mIsAnimated:Z

.field private mValue:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDInteger;->mIsAnimated:Z

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/dchoc/hud/HUDInteger;->init(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDInteger;->mIsAnimated:Z

    invoke-direct {p0, p1, p2}, Lcom/dchoc/hud/HUDInteger;->init(II)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDInteger;->mIsAnimated:Z

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/dchoc/hud/HUDInteger;->init(II)V

    return-void
.end method

.method private static calculateDigitsCount(I)I
    .locals 2

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v0, 0x1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-lez v1, :cond_0

    div-int/lit8 v1, v1, 0xa

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private calculateWidth()V
    .locals 4

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v3, p0, Lcom/dchoc/hud/HUDInteger;->mWidth:I

    :cond_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    rem-int/lit8 v2, v0, 0xa

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/hud/HUDInteger;->mWidth:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HUDInteger;->mWidth:I

    div-int/lit8 v0, v0, 0xa

    if-nez v0, :cond_0

    return-void
.end method

.method private init(II)V
    .locals 2

    const/4 v1, 0x0

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {p2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDInteger;->setHeight(I)V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    iput v1, p0, Lcom/dchoc/hud/HUDInteger;->mDigitsChanged:I

    iput v1, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mAlpha:F

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDInteger;->setCenterType(B)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 14

    const/4 v10, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget v2, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    invoke-virtual {v0, v1, v2, v10}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v3

    const/4 v2, 0x3

    iget v4, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    invoke-virtual {v0, v2, v4, v10}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    const/4 v4, 0x4

    iget v5, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    invoke-virtual {v0, v4, v5, v10}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getX()I

    move-result v5

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getY()I

    move-result v4

    iget-byte v6, p0, Lcom/dchoc/hud/HUDInteger;->mCenterType:B

    packed-switch v6, :pswitch_data_0

    :goto_1
    :pswitch_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v7

    iget v6, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    move v8, v7

    move v7, v6

    move v6, v1

    :cond_0
    iget-object v9, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    rem-int/lit8 v11, v7, 0xa

    invoke-virtual {v9, v11}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v9, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v11

    invoke-virtual {v11}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v9

    sub-int/2addr v8, v9

    iget v9, p0, Lcom/dchoc/hud/HUDInteger;->mAlpha:F

    const/high16 v12, 0x3f800000    # 1.0f

    cmpl-float v9, v9, v12

    if-eqz v9, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v9, p0, Lcom/dchoc/hud/HUDInteger;->mAlpha:F

    invoke-static {v9}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    move v9, v10

    :goto_2
    iget-object v12, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    add-int v13, v5, v8

    invoke-virtual {v11}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v11

    sub-int v11, v13, v11

    invoke-virtual {v12, v11, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    if-eqz v9, :cond_1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_1
    div-int/lit8 v7, v7, 0xa

    add-int/lit8 v6, v6, 0x1

    if-nez v7, :cond_0

    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_2

    const v0, 0xff00

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    sub-int v0, v4, v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getHeight()I

    move-result v2

    invoke-static {v5, v0, v1, v2}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_2
    return-void

    :pswitch_1
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v6

    shr-int/lit8 v6, v6, 0x1

    sub-int/2addr v5, v6

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDInteger;->getHeight()I

    move-result v6

    shr-int/lit8 v6, v6, 0x1

    add-int/2addr v4, v6

    goto :goto_1

    :cond_3
    iget-boolean v9, p0, Lcom/dchoc/hud/HUDInteger;->mIsAnimated:Z

    if-eqz v9, :cond_4

    iget-object v9, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v9, :cond_4

    iget v9, p0, Lcom/dchoc/hud/HUDInteger;->mDigitsChanged:I

    if-ge v6, v9, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v2, v0}, Lcom/dchoc/opengl/OGL;->setScaleInt(II)V

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    move v9, v10

    goto :goto_2

    :cond_4
    move v9, v1

    goto :goto_2

    :cond_5
    move v0, v1

    move v2, v1

    move v3, v1

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    return v0
.end method

.method public getValueHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mDigits:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    return v0
.end method

.method public logicUpdate(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDInteger;->mEffect:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mDigitsChanged:I

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setAlpha(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDInteger;->mAlpha:F

    return-void
.end method

.method public setAnimated(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDInteger;->mIsAnimated:Z

    return-void
.end method

.method public setValue(I)V
    .locals 2

    const v1, 0x7fffffff

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    sub-int v0, p1, v0

    invoke-static {v0}, Lcom/dchoc/hud/HUDInteger;->calculateDigitsCount(I)I

    move-result v0

    :goto_0
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mDigitsChanged:I

    iput p1, p0, Lcom/dchoc/hud/HUDInteger;->mValue:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDInteger;->mEffectTimer:I

    invoke-direct {p0}, Lcom/dchoc/hud/HUDInteger;->calculateWidth()V

    :cond_1
    return-void

    :cond_2
    invoke-static {p1}, Lcom/dchoc/hud/HUDInteger;->calculateDigitsCount(I)I

    move-result v0

    goto :goto_0
.end method
