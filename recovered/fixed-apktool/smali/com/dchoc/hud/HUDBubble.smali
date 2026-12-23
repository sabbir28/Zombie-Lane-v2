.class public final Lcom/dchoc/hud/HUDBubble;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final PIPKA_BOTTOM_CENTER:I = 0xa

.field public static final PIPKA_BOTTOM_LEFT:I = 0x9

.field public static final PIPKA_BOTTOM_RIGHT:I = 0xb

.field public static final PIPKA_LEFT_BOTTOM:I = 0x2

.field public static final PIPKA_LEFT_CENTER:I = 0x1

.field public static final PIPKA_LEFT_TOP:I = 0x0

.field public static final PIPKA_NONE:I = -0x1

.field public static final PIPKA_RIGHT_BOTTOM:I = 0x5

.field public static final PIPKA_RIGHT_CENTER:I = 0x4

.field public static final PIPKA_RIGHT_TOP:I = 0x3

.field public static final PIPKA_TOP_CENTER:I = 0x7

.field public static final PIPKA_TOP_LEFT:I = 0x6

.field public static final PIPKA_TOP_RIGHT:I = 0x8

.field private static final TOOLTIP_PIPKA_SCALE_IPAD:I = 0x41

.field private static final TOOLTIP_PIPKA_SCALE_IPHONE:I = 0x41

.field private static mBubbleBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mPipka:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private mCenterScale:Z

.field private mPipkaPosType:I

.field private mPipkaPosX:I

.field private mPipkaPosY:I

.field private mScaleFactor:F

.field private mTooltip:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mTooltip:Z

    const v0, 0x10bed

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10be9

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDBubble;->mBubbleBackground:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public static drawBubbleBackground(IIIILcom/dchoc/spriteobject/SpriteObject;ZF)V
    .locals 12

    if-eqz p5, :cond_0

    int-to-float v2, p2

    mul-float v2, v2, p6

    const/high16 v3, 0x3f800000    # 1.0f

    div-float/2addr v2, v3

    float-to-int v3, v2

    int-to-float v2, p3

    mul-float v2, v2, p6

    const/high16 v4, 0x3f800000    # 1.0f

    div-float/2addr v2, v4

    float-to-int v2, v2

    shr-int/lit8 v4, p2, 0x1

    add-int/2addr v4, p0

    shr-int/lit8 v5, v3, 0x1

    sub-int p0, v4, v5

    shr-int/lit8 v4, p3, 0x1

    add-int/2addr v4, p1

    shr-int/lit8 v5, v2, 0x1

    sub-int p1, v4, v5

    move p3, v2

    move p2, v3

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-boolean v2, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0xff0000

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {p0, p1, p2, p3}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_1
    const/4 v2, 0x3

    move-object/from16 v0, p4

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x2

    move-object/from16 v0, p4

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    if-eqz p5, :cond_c

    int-to-float v5, v5

    mul-float v5, v5, p6

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v5, v6

    float-to-int v5, v5

    int-to-float v4, v4

    mul-float v4, v4, p6

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v4, v6

    float-to-int v4, v4

    int-to-float v3, v3

    mul-float v3, v3, p6

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v3, v6

    float-to-int v3, v3

    int-to-float v2, v2

    mul-float v2, v2, p6

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v2, v6

    float-to-int v2, v2

    move v6, v5

    move v5, v4

    move v4, v3

    move v3, v2

    :goto_0
    mul-int/lit8 v2, v4, 0x2

    sub-int v7, v6, v2

    mul-int/lit8 v2, v3, 0x2

    sub-int v8, v5, v2

    if-eqz p5, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    move/from16 v0, p6

    move/from16 v1, p6

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_2
    invoke-static {p0, p1, v4, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    move-object/from16 v0, p4

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int v2, p0, p2

    sub-int/2addr v2, v4

    invoke-static {v2, p1, v4, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p0, p2

    sub-int/2addr v2, v6

    move-object/from16 v0, p4

    invoke-virtual {v0, v2, p1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int v2, p1, p3

    sub-int/2addr v2, v3

    invoke-static {p0, v2, v4, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p1, p3

    sub-int/2addr v2, v5

    move-object/from16 v0, p4

    invoke-virtual {v0, p0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int v2, p0, p2

    sub-int/2addr v2, v4

    add-int v9, p1, p3

    sub-int/2addr v9, v3

    invoke-static {v2, v9, v4, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p0, p2

    sub-int/2addr v2, v6

    add-int v9, p1, p3

    sub-int/2addr v9, v5

    move-object/from16 v0, p4

    invoke-virtual {v0, v2, v9}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    const/4 v2, 0x0

    const/4 v9, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v10

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v11

    invoke-static {v2, v9, v10, v11}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p0, v4

    :goto_1
    add-int v9, p0, p2

    sub-int/2addr v9, v4

    if-ge v2, v9, :cond_4

    add-int v9, v2, v7

    add-int v10, p0, p2

    sub-int/2addr v10, v4

    if-le v9, v10, :cond_3

    add-int v9, p0, p2

    sub-int/2addr v9, v4

    sub-int/2addr v9, v2

    invoke-static {v2, p1, v9, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_2
    sub-int v9, v2, v4

    move-object/from16 v0, p4

    invoke-virtual {v0, v9, p1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/2addr v2, v7

    goto :goto_1

    :cond_3
    invoke-static {v2, p1, v7, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_2

    :cond_4
    add-int v2, p0, v4

    :goto_3
    add-int v9, p0, p2

    sub-int/2addr v9, v4

    if-ge v2, v9, :cond_6

    add-int v9, v2, v7

    add-int v10, p0, p2

    sub-int/2addr v10, v4

    if-le v9, v10, :cond_5

    add-int v9, p1, p3

    sub-int/2addr v9, v3

    add-int v10, p0, p2

    sub-int/2addr v10, v4

    sub-int/2addr v10, v2

    invoke-static {v2, v9, v10, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_4
    sub-int v9, v2, v4

    add-int v10, p1, p3

    sub-int/2addr v10, v5

    move-object/from16 v0, p4

    invoke-virtual {v0, v9, v10}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/2addr v2, v7

    goto :goto_3

    :cond_5
    add-int v9, p1, p3

    sub-int/2addr v9, v3

    invoke-static {v2, v9, v7, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_4

    :cond_6
    add-int v2, p1, v3

    :goto_5
    add-int v5, p1, p3

    sub-int/2addr v5, v3

    if-ge v2, v5, :cond_8

    add-int v5, v2, v8

    add-int v7, p1, p3

    sub-int/2addr v7, v3

    if-le v5, v7, :cond_7

    add-int v5, p1, p3

    sub-int/2addr v5, v3

    sub-int/2addr v5, v2

    invoke-static {p0, v2, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_6
    sub-int v5, v2, v3

    move-object/from16 v0, p4

    invoke-virtual {v0, p0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/2addr v2, v8

    goto :goto_5

    :cond_7
    invoke-static {p0, v2, v4, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_6

    :cond_8
    add-int v2, p1, v3

    :goto_7
    add-int v5, p1, p3

    sub-int/2addr v5, v3

    if-ge v2, v5, :cond_a

    add-int v5, v2, v8

    add-int v7, p1, p3

    sub-int/2addr v7, v3

    if-le v5, v7, :cond_9

    add-int v5, p0, p2

    sub-int/2addr v5, v4

    add-int v7, p1, p3

    sub-int/2addr v7, v3

    sub-int/2addr v7, v2

    invoke-static {v5, v2, v4, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_8
    add-int v5, p0, p2

    sub-int/2addr v5, v6

    sub-int v7, v2, v3

    move-object/from16 v0, p4

    invoke-virtual {v0, v5, v7}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/2addr v2, v8

    goto :goto_7

    :cond_9
    add-int v5, p0, p2

    sub-int/2addr v5, v4

    invoke-static {v5, v2, v4, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_8

    :cond_a
    if-eqz p5, :cond_b

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_b
    const/4 v2, 0x0

    const/4 v5, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v7

    invoke-static {v2, v5, v6, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    const v2, 0xfff4d5

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    add-int v2, p0, v4

    add-int v5, p1, v3

    mul-int/lit8 v4, v4, 0x2

    sub-int v4, p2, v4

    mul-int/lit8 v3, v3, 0x2

    sub-int v3, p3, v3

    invoke-static {v2, v5, v4, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    return-void

    :cond_c
    move v6, v5

    move v5, v4

    move v4, v3

    move v3, v2

    goto/16 :goto_0
.end method

.method private static getTooltipPipkaScaleFactor()F
    .locals 2

    const v1, 0x3f266666    # 0.65f

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_0
    return v1
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public disablePipkaPosition()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    iput v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosY:I

    iput v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    return-void
.end method

.method public draw()V
    .locals 15

    const/4 v8, 0x0

    const/4 v11, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcom/dchoc/hud/HUDBubble;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/hud/HUDBubble;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDBubble;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    move v7, v0

    move v9, v1

    :goto_0
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mCenterScale:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    :cond_0
    :goto_1
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mWidth:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    mul-float/2addr v0, v1

    div-float/2addr v0, v10

    float-to-int v0, v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mHeight:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    mul-float/2addr v0, v1

    div-float/2addr v0, v10

    float-to-int v0, v0

    if-eqz v0, :cond_0

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mPosX:I

    add-int/2addr v0, v9

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPosY:I

    add-int/2addr v1, v7

    iget v2, p0, Lcom/dchoc/hud/HUDBubble;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/HUDBubble;->mHeight:I

    sget-object v4, Lcom/dchoc/hud/HUDBubble;->mBubbleBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iget-boolean v5, p0, Lcom/dchoc/hud/HUDBubble;->mCenterScale:Z

    iget v6, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    invoke-static/range {v0 .. v6}, Lcom/dchoc/hud/HUDBubble;->drawBubbleBackground(IIIILcom/dchoc/spriteobject/SpriteObject;ZF)V

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    if-eq v0, v11, :cond_5

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mTooltip:Z

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/dchoc/hud/HUDBubble;->getTooltipPipkaScaleFactor()F

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    cmpl-float v1, v1, v0

    if-lez v1, :cond_4

    :goto_2
    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPosX:I

    add-int v5, v9, v1

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPosY:I

    add-int v4, v7, v1

    iget v3, p0, Lcom/dchoc/hud/HUDBubble;->mWidth:I

    iget v2, p0, Lcom/dchoc/hud/HUDBubble;->mHeight:I

    sget-object v1, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v6

    sget-object v1, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v7

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    if-eq v1, v11, :cond_8

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    sub-int/2addr v1, v5

    :goto_3
    iget-boolean v9, p0, Lcom/dchoc/hud/HUDBubble;->mCenterScale:Z

    if-eqz v9, :cond_3

    iget v9, p0, Lcom/dchoc/hud/HUDBubble;->mWidth:I

    iget v12, p0, Lcom/dchoc/hud/HUDBubble;->mHeight:I

    int-to-float v2, v9

    iget v3, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    mul-float/2addr v2, v3

    div-float/2addr v2, v10

    float-to-int v3, v2

    int-to-float v2, v12

    iget v13, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    mul-float/2addr v2, v13

    div-float/2addr v2, v10

    float-to-int v2, v2

    shr-int/lit8 v9, v9, 0x1

    add-int/2addr v5, v9

    shr-int/lit8 v9, v3, 0x1

    sub-int/2addr v5, v9

    shr-int/lit8 v9, v12, 0x1

    add-int/2addr v4, v9

    shr-int/lit8 v9, v2, 0x1

    sub-int/2addr v4, v9

    if-eq v1, v11, :cond_3

    int-to-float v1, v1

    iget v9, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    mul-float/2addr v1, v9

    div-float/2addr v1, v10

    float-to-int v1, v1

    :cond_3
    int-to-float v6, v6

    mul-float/2addr v6, v0

    div-float/2addr v6, v10

    float-to-int v9, v6

    int-to-float v6, v7

    mul-float/2addr v6, v0

    div-float/2addr v6, v10

    float-to-int v7, v6

    sget-object v6, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v6

    sget-object v12, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v12}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v12

    sub-int v12, v6, v12

    sget-object v6, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v13

    cmpg-float v6, v0, v10

    if-gez v6, :cond_7

    sget-object v6, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v6

    sget-object v14, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v14}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v14

    sub-int/2addr v6, v14

    int-to-float v14, v6

    mul-float/2addr v14, v0

    div-float v10, v14, v10

    float-to-int v10, v10

    sub-int/2addr v6, v10

    div-int/lit8 v6, v6, 0x2

    :goto_4
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v10, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    packed-switch v10, :pswitch_data_0

    move v2, v8

    :goto_5
    if-eq v1, v11, :cond_6

    add-int/2addr v1, v5

    shr-int/lit8 v2, v9, 0x1

    sub-int/2addr v1, v2

    :goto_6
    invoke-static {v0, v0}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    packed-switch v0, :pswitch_data_1

    :goto_7
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    goto/16 :goto_2

    :pswitch_0
    add-int v3, v5, v6

    div-int/lit8 v2, v2, 0x3

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    sub-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_1
    add-int v3, v5, v6

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    add-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_2
    add-int v3, v5, v6

    add-int/2addr v4, v2

    div-int/lit8 v2, v2, 0x3

    shr-int/lit8 v2, v2, 0x1

    sub-int v2, v4, v2

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    sub-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_3
    add-int/2addr v3, v5

    sub-int/2addr v3, v6

    div-int/lit8 v2, v2, 0x3

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    sub-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_4
    add-int/2addr v3, v5

    sub-int/2addr v3, v6

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v4

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    add-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_5
    add-int/2addr v3, v5

    sub-int/2addr v3, v6

    add-int/2addr v4, v2

    div-int/lit8 v2, v2, 0x3

    shr-int/lit8 v2, v2, 0x1

    sub-int v2, v4, v2

    shr-int/lit8 v4, v7, 0x1

    sub-int/2addr v2, v4

    sub-int v8, v2, v13

    move v2, v3

    goto :goto_5

    :pswitch_6
    div-int/lit8 v2, v3, 0x3

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v5

    shr-int/lit8 v3, v9, 0x1

    sub-int/2addr v2, v3

    sub-int/2addr v2, v12

    add-int v8, v4, v6

    goto :goto_5

    :pswitch_7
    shr-int/lit8 v2, v3, 0x1

    add-int/2addr v2, v5

    shr-int/lit8 v3, v9, 0x1

    sub-int/2addr v2, v3

    sub-int/2addr v2, v12

    add-int v8, v4, v6

    goto :goto_5

    :pswitch_8
    add-int v2, v5, v3

    div-int/lit8 v3, v3, 0x3

    shr-int/lit8 v3, v3, 0x1

    sub-int/2addr v2, v3

    shr-int/lit8 v3, v9, 0x1

    sub-int/2addr v2, v3

    sub-int/2addr v2, v12

    add-int v8, v4, v6

    goto/16 :goto_5

    :pswitch_9
    div-int/lit8 v3, v3, 0x3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v5

    shr-int/lit8 v7, v9, 0x1

    sub-int/2addr v3, v7

    add-int/2addr v2, v4

    sub-int v8, v2, v6

    move v2, v3

    goto/16 :goto_5

    :pswitch_a
    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v5

    shr-int/lit8 v7, v9, 0x1

    sub-int/2addr v3, v7

    sub-int/2addr v3, v12

    add-int/2addr v2, v4

    sub-int v8, v2, v6

    move v2, v3

    goto/16 :goto_5

    :pswitch_b
    add-int v7, v5, v3

    div-int/lit8 v3, v3, 0x3

    shr-int/lit8 v3, v3, 0x1

    sub-int v3, v7, v3

    shr-int/lit8 v7, v9, 0x1

    sub-int/2addr v3, v7

    add-int/2addr v2, v4

    sub-int v8, v2, v6

    move v2, v3

    goto/16 :goto_5

    :pswitch_c
    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto/16 :goto_7

    :pswitch_d
    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    int-to-float v1, v1

    int-to-float v2, v8

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    goto/16 :goto_7

    :pswitch_e
    const/high16 v0, 0x42b40000    # 90.0f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAngle(F)V

    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    int-to-float v1, v1

    int-to-float v2, v8

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    goto/16 :goto_7

    :pswitch_f
    const/high16 v0, 0x43870000    # 270.0f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAngle(F)V

    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto/16 :goto_7

    :cond_5
    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    add-int/2addr v1, v9

    iget v2, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosY:I

    add-int/2addr v2, v7

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto/16 :goto_1

    :cond_6
    move v1, v2

    goto/16 :goto_6

    :cond_7
    move v6, v8

    goto/16 :goto_4

    :cond_8
    move v1, v11

    goto/16 :goto_3

    :cond_9
    move v0, v10

    goto/16 :goto_2

    :cond_a
    move v7, v8

    move v9, v8

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_f
        :pswitch_f
        :pswitch_f
    .end packed-switch
.end method

.method public enableCenterScale(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDBubble;->mCenterScale:Z

    return-void
.end method

.method public getBackground()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mBubbleBackground:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getPipkaHeight()I
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mTooltip:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/hud/HUDBubble;->getTooltipPipkaScaleFactor()F

    move-result v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getPipkaWidth()I
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mTooltip:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/hud/HUDBubble;->getTooltipPipkaScaleFactor()F

    move-result v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDBubble;->mPipka:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    goto :goto_0
.end method

.method public getPipkaX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    return v0
.end method

.method public getPipkaY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosY:I

    return v0
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setAsTooltip()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDBubble;->mTooltip:Z

    return-void
.end method

.method public setPipkaPosType(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosType:I

    return-void
.end method

.method public setPipkaPosition(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosX:I

    iput p2, p0, Lcom/dchoc/hud/HUDBubble;->mPipkaPosY:I

    return-void
.end method

.method public setScaleFactor(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDBubble;->mScaleFactor:F

    return-void
.end method
