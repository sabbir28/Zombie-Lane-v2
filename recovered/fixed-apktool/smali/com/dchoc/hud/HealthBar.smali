.class public Lcom/dchoc/hud/HealthBar;
.super Ljava/lang/Object;


# static fields
.field private static final CHANGE_ARRAY_SIZE:I = 0xa

.field private static final COLOR_BLUE:I = 0x0

.field private static final COLOR_MAX:I = 0x2

.field private static final COLOR_RED:I = 0x1

.field private static final STATE_CHANGE:I = 0x2

.field private static final STATE_CLOSING:I = 0x3

.field private static final STATE_NONE:I = -0x1

.field private static final STATE_OPENED:I = 0x1

.field private static final STATE_OPENING:I = 0x0

.field public static final TOUCH_TYPE_HOLD:I = 0x0

.field public static final TOUCH_TYPE_NONE:I = -0x1

.field public static final TOUCH_TYPE_TAPPED:I = 0x1

.field public static final TOUCH_TYPE_TAPPED_AUTO:I = 0x2

.field private static smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smBoxAreaHeight:[I

.field private static smBoxAreaWidth:[I

.field private static smPieceLeft:[I

.field private static smPieceRight:[I

.field private static smRedBar:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSlash:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSlashWidth:I

.field private static smSliceBoxWidth:[I

.field private static smSliceBoxX:[I


# instance fields
.field private mBarColor:I

.field private mBarHeight:I

.field private mBarScale:F

.field private mBarSegmentWidth:F

.field private mBarWidth:I

.field private mBarX:I

.field private mBarY:I

.field private mChangeIndex:I

.field private mChangeTimer:I

.field private mChanges:[I

.field private mChangingBarWidth:F

.field private mCloseAfterOpening:Z

.field private mCloseAfterValueChanges:Z

.field private mCloseTimer:I

.field private mCounterWidth:I

.field private mEnableBar:Z

.field private mForcedCloseTimer:I

.field private mHealthCount:I

.field private mMaxCount:I

.field private mNewChangeIndex:I

.field private mNumberX:I

.field private mNumberY:I

.field private mPlayerCoins:I

.field private mPlayerStones:I

.field private mPositionType:I

.field private mScaleTimeEnd:I

.field private mScaleTimer:I

.field private mScaling:Z

.field private mStartCount:I

.field private mState:I

.field private mTappedCount:I

.field private mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private mTargetX:F

.field private mTargetY:F

.field public mTouchType:I

.field private mValue:Lcom/dchoc/hud/HUDInteger;

.field private mValueMax:Lcom/dchoc/hud/HUDInteger;

.field private mValueMaxWidth:I

.field private mValueWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x2

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smPieceLeft:[I

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smPieceRight:[I

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smSliceBoxWidth:[I

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smBoxAreaHeight:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const v2, 0x10041

    const/4 v1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mPositionType:I

    const/16 v0, 0xa

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setCenterType(B)V

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setCenterType(B)V

    return-void
.end method

.method private static calculateLayout(Lcom/dchoc/spriteobject/SpriteObject;I)V
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    aput v3, v2, p1

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smBoxAreaHeight:[I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    aput v1, v2, p1

    if-eqz v0, :cond_0

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    aput v2, v1, p1

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smSliceBoxWidth:[I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    aput v0, v1, p1

    :goto_0
    sget-object v0, Lcom/dchoc/hud/HealthBar;->smPieceLeft:[I

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    aget v1, v1, p1

    aput v1, v0, p1

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smPieceRight:[I

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    aget v1, v1, p1

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    aget v2, v2, p1

    sget-object v3, Lcom/dchoc/hud/HealthBar;->smSliceBoxWidth:[I

    aget v3, v3, p1

    add-int/2addr v2, v3

    sub-int/2addr v1, v2

    aput v1, v0, p1

    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    aget v0, v0, p1

    div-int/lit8 v0, v0, 0x3

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v2

    sub-int v2, v0, v2

    aput v2, v1, p1

    sget-object v1, Lcom/dchoc/hud/HealthBar;->smSliceBoxWidth:[I

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    aget v2, v2, p1

    rem-int/lit8 v2, v2, 0x3

    add-int/2addr v0, v2

    aput v0, v1, p1

    goto :goto_0
.end method

.method private drawBar(Lcom/dchoc/spriteobject/SpriteObject;IIIZ)V
    .locals 17

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smPieceLeft:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    aget v7, v2, v3

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smPieceRight:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    aget v6, v2, v3

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smSliceBoxWidth:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    aget v5, v2, v3

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smSliceBoxX:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    aget v4, v2, v3

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smBoxAreaWidth:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    aget v2, v2, v3

    move-object/from16 v0, p0

    iget v14, v0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    if-eqz v8, :cond_d

    int-to-float v7, v7

    move-object/from16 v0, p0

    iget v8, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v7, v8

    float-to-int v8, v7

    int-to-float v6, v6

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v6, v7

    float-to-int v7, v6

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v5, v6

    float-to-int v6, v5

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v4, v5

    float-to-int v5, v4

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v2, v4

    float-to-int v4, v2

    if-eqz p5, :cond_0

    if-lez v8, :cond_0

    if-lez v7, :cond_0

    if-lez v6, :cond_0

    :cond_0
    move/from16 v0, p4

    int-to-float v2, v0

    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v2, v9

    float-to-int v9, v2

    int-to-float v2, v3

    move-object/from16 v0, p0

    iget v10, v0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    mul-float/2addr v2, v10

    float-to-int v2, v2

    sub-int v10, p4, v9

    div-int/lit8 v10, v10, 0x2

    add-int p2, p2, v10

    sub-int/2addr v3, v2

    div-int/lit8 v3, v3, 0x2

    add-int p3, p3, v3

    move v10, v4

    move v11, v5

    move v3, v6

    move v12, v7

    move v13, v8

    move/from16 v16, v2

    move v2, v9

    move/from16 v9, v16

    :goto_0
    if-eqz v13, :cond_1

    if-eqz v12, :cond_1

    if-nez v3, :cond_2

    :cond_1
    :goto_1
    return-void

    :cond_2
    if-nez p5, :cond_4

    sub-int v4, v14, v12

    if-gt v2, v4, :cond_3

    sub-int v4, v2, v13

    :goto_2
    if-gez v4, :cond_c

    sub-int/2addr v2, v4

    const/4 v4, 0x0

    move v8, v2

    :goto_3
    if-eqz v4, :cond_1

    const/4 v2, 0x1

    if-le v4, v3, :cond_b

    div-int v5, v4, v3

    rem-int v2, v4, v3

    if-lez v2, :cond_5

    const/4 v2, 0x1

    :goto_4
    add-int/2addr v2, v5

    move v5, v2

    move v2, v3

    :goto_5
    add-int v7, p2, v13

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v5, :cond_6

    move/from16 v0, p3

    invoke-static {v7, v0, v2, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sub-int v15, v7, v11

    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-virtual {v0, v15, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v7, v2

    goto :goto_6

    :cond_3
    sub-int v4, v14, v13

    sub-int/2addr v4, v12

    goto :goto_2

    :cond_4
    sub-int v4, v2, v13

    sub-int/2addr v4, v12

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    goto :goto_4

    :cond_6
    if-eqz p5, :cond_8

    move/from16 v0, p2

    move/from16 v1, p3

    invoke-static {v0, v1, v13, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    invoke-virtual/range {p1 .. p3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :goto_7
    if-eqz p5, :cond_a

    add-int v2, p2, v8

    sub-int/2addr v2, v12

    invoke-direct/range {p0 .. p0}, Lcom/dchoc/hud/HealthBar;->getBarAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v3

    move/from16 v0, p3

    invoke-static {v2, v0, v3, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p2, v8

    sub-int/2addr v2, v10

    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_7
    :goto_8
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_1

    :cond_8
    if-lt v8, v13, :cond_9

    move/from16 v0, p2

    move/from16 v1, p3

    invoke-static {v0, v1, v13, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_9
    invoke-virtual/range {p1 .. p3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_7

    :cond_9
    move/from16 v0, p2

    move/from16 v1, p3

    invoke-static {v0, v1, v8, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_9

    :cond_a
    sub-int v2, v14, v12

    if-le v8, v2, :cond_7

    sub-int v2, v8, v13

    sub-int/2addr v2, v4

    add-int v4, p2, v14

    sub-int/2addr v4, v10

    add-int/2addr v4, v13

    add-int/2addr v3, v4

    move/from16 v0, p3

    invoke-static {v3, v0, v2, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    add-int v2, p2, v14

    sub-int/2addr v2, v10

    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_8

    :cond_b
    move v5, v2

    move v2, v4

    goto/16 :goto_5

    :cond_c
    move v8, v2

    goto/16 :goto_3

    :cond_d
    move v9, v3

    move v10, v2

    move v11, v4

    move v12, v6

    move v13, v7

    move v3, v5

    move/from16 v2, p4

    goto/16 :goto_0
.end method

.method private getBarAnimation()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_0
    sget-object v0, Lcom/dchoc/hud/HealthBar;->smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :pswitch_1
    sget-object v0, Lcom/dchoc/hud/HealthBar;->smRedBar:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private getProgressCount()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private increaseTappedCount()V
    .locals 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    if-ge v3, v4, :cond_9

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mPlayerStones:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v5

    mul-int/2addr v4, v5

    sub-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v4

    if-lt v3, v4, :cond_9

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mPlayerCoins:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v5

    mul-int/2addr v4, v5

    sub-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v0

    if-lt v3, v0, :cond_9

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-ltz v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    array-length v3, v3

    if-ne v1, v3, :cond_1

    :cond_0
    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    aput v0, v1, v2

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_4

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x1

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    if-gt v0, v3, :cond_9

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    move v0, v1

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    :cond_5
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_9

    const/4 v0, -0x1

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    goto :goto_0

    :cond_6
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v1}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isKilledOnlyCraftable()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isKilledOnlyCraftable()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->isCrafted()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_7
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v0, v3

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v3

    sub-int/2addr v0, v3

    if-ltz v0, :cond_8

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v0

    neg-int v0, v0

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v1

    add-int/2addr v1, v3

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    goto/16 :goto_0

    :cond_8
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v0, v1

    neg-int v0, v0

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v3, v4

    add-int/2addr v1, v3

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    goto/16 :goto_0

    :cond_9
    move v0, v2

    goto/16 :goto_0
.end method

.method private initCounters(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 4

    const/4 v2, 0x1

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    array-length v3, v3

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    aput v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-nez v0, :cond_2

    check-cast p1, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getRequiredClicks()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/ConstructionObject;->getClicks()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getStone()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mPlayerStones:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mPlayerCoins:I

    move v1, v2

    :cond_1
    :goto_1
    return v1

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_3

    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    move v1, v2

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_4

    check-cast p1, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FenceObject;->getMaxHealth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    move v1, v2

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_5

    check-cast p1, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/LootObject;->getMaxHealth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/LootObject;->getHealth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    move v1, v2

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    check-cast p1, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/ZombieCharacter;->getHealthMax()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/ZombieCharacter;->getHealth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    move v1, v2

    goto :goto_1
.end method

.method public static loadAnimations()V
    .locals 2

    const v0, 0x10813

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smSlash:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smSlash:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    sput v0, Lcom/dchoc/hud/HealthBar;->smSlashWidth:I

    const v0, 0x1326f

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1326b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HealthBar;->smRedBar:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dchoc/hud/HealthBar;->calculateLayout(Lcom/dchoc/spriteobject/SpriteObject;I)V

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smRedBar:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/dchoc/hud/HealthBar;->calculateLayout(Lcom/dchoc/spriteobject/SpriteObject;I)V

    return-void
.end method

.method private setBarColor()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarColor:I

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private setBarSize()V
    .locals 3

    const/16 v1, 0x46

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPAD()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPHONE4()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    mul-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->getBarAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarHeight:I

    return-void

    :pswitch_1
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :pswitch_2
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :pswitch_3
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getHealthMax()I

    move-result v1

    const/4 v2, 0x2

    if-gt v1, v2, :cond_2

    const/16 v0, 0x32

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getHealthMax()I

    move-result v0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_3

    const/16 v0, 0x41

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :cond_3
    const/16 v0, 0x50

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private switchState(I)V
    .locals 4

    const/16 v3, 0xfa

    const/4 v2, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    iput p1, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    return-void

    :pswitch_1
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iput-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mPositionType:I

    goto :goto_0

    :pswitch_2
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    iput-boolean v2, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHighlighted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    :cond_0
    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    iput-boolean v2, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    goto :goto_0

    :pswitch_4
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    if-lez v0, :cond_1

    const/16 v0, 0x12c

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    goto :goto_0

    :cond_1
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    goto :goto_0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method private updateCounterWidth()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mValueWidth:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mValueMaxWidth:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    sget v1, Lcom/dchoc/hud/HealthBar;->smSlashWidth:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    return-void
.end method

.method private updateNumbers(Z)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mValueWidth:I

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMaxWidth:I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/windows/WindowTooltip;->updateCounterText(II)V

    :cond_1
    return-void
.end method

.method private updatePosition()V
    .locals 4

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    sub-float v1, v3, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetX:F

    cmpl-float v1, v2, v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetY:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_1

    :cond_0
    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mTargetX:F

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetY:F

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->updatePositionWithTarget()V

    :cond_1
    return-void
.end method

.method private updatePositionWithTarget()V
    .locals 9

    const/4 v7, 0x1

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mPositionType:I

    invoke-virtual {p0}, Lcom/dchoc/hud/HealthBar;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HealthBar;->getHeight()I

    move-result v3

    const/4 v8, -0x1

    move v5, v4

    move v6, v4

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I

    move-result-object v0

    aget v1, v0, v4

    invoke-virtual {p0}, Lcom/dchoc/hud/HealthBar;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mBarX:I

    aget v1, v0, v7

    invoke-virtual {p0}, Lcom/dchoc/hud/HealthBar;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mBarY:I

    const/4 v1, 0x2

    aget v0, v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mPositionType:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarX:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNumberX:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarY:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mBarHeight:I

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNumberY:I

    return-void
.end method


# virtual methods
.method public checkCloseAfterAction(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-nez v0, :cond_1

    iput-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterOpening:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :cond_2
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    goto :goto_0

    :cond_3
    iput-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterValueChanges:Z

    goto :goto_0
.end method

.method public checkCloseAfterRelease(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterOpening:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    if-nez v0, :cond_0

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    goto :goto_0
.end method

.method public close()V
    .locals 3

    const/4 v2, 0x3

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eq v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-nez v0, :cond_1

    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0, v2}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    goto :goto_0
.end method

.method public draw()V
    .locals 11

    const/4 v8, 0x5

    const/4 v5, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x2

    const/4 v6, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->getBarAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v8, :cond_4

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->getProgressCount()I

    move-result v2

    mul-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    div-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eq v2, v9, :cond_9

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    div-int/2addr v2, v3

    :goto_0
    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-ne v3, v9, :cond_6

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mBarSegmentWidth:F

    iget-object v4, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    iget v7, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    aget v4, v4, v7

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    rsub-int v4, v4, 0x12c

    int-to-float v4, v4

    mul-float/2addr v4, v3

    const/high16 v7, 0x43960000    # 300.0f

    div-float/2addr v4, v7

    cmpl-float v7, v4, v3

    if-lez v7, :cond_7

    :goto_1
    iget-object v4, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v4

    if-ne v4, v8, :cond_5

    :cond_2
    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mChangingBarWidth:F

    add-float/2addr v2, v3

    float-to-int v2, v2

    if-le v2, v0, :cond_6

    move v7, v0

    move v8, v0

    :goto_2
    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mBarX:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mBarY:I

    invoke-virtual {v1, v9}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HealthBar;->drawBar(Lcom/dchoc/spriteobject/SpriteObject;IIIZ)V

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    move-object v0, p0

    move v4, v7

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HealthBar;->drawBar(Lcom/dchoc/spriteobject/SpriteObject;IIIZ)V

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    move-object v0, p0

    move v4, v8

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HealthBar;->drawBar(Lcom/dchoc/spriteobject/SpriteObject;IIIZ)V

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mNumberX:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNumberY:I

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDInteger;->getValueHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int v3, v1, v3

    invoke-virtual {v2, v0, v3}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mValue:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDInteger;->draw()V

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mValueWidth:I

    sget v3, Lcom/dchoc/hud/HealthBar;->smSlashWidth:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    add-int/2addr v0, v2

    sget-object v2, Lcom/dchoc/hud/HealthBar;->smSlash:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget v2, Lcom/dchoc/hud/HealthBar;->smSlashWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    iget-object v3, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDInteger;->getValueHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mValueMax:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    if-eqz v0, :cond_3

    invoke-static {v10, v10}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_3
    return-void

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->getProgressCount()I

    move-result v2

    mul-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    div-int v2, v0, v2

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eq v0, v9, :cond_8

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    mul-int/2addr v0, v3

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    div-int/2addr v0, v3

    goto/16 :goto_0

    :cond_5
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangingBarWidth:F

    sub-float/2addr v0, v3

    float-to-int v0, v0

    if-ge v0, v2, :cond_6

    move v7, v2

    move v8, v2

    goto/16 :goto_2

    :cond_6
    move v7, v0

    move v8, v2

    goto/16 :goto_2

    :cond_7
    move v3, v4

    goto/16 :goto_1

    :cond_8
    move v0, v6

    goto/16 :goto_0

    :cond_9
    move v2, v6

    goto/16 :goto_0
.end method

.method public getCloseTimer()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    return v0
.end method

.method public getHealthCount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    return v0
.end method

.method public getHeight()I
    .locals 2

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HealthBar;->smBlueBar:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getMaxCount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    return v0
.end method

.method public getPositionType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mPositionType:I

    return v0
.end method

.method public getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    return-object v0
.end method

.method public getTouchType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    return v0
.end method

.method public initNewBar(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 2

    const/4 v0, 0x1

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetX:F

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetY:F

    iget-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eq v1, p1, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/hud/HealthBar;->initCounters(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v1

    if-eqz v1, :cond_0

    iput-object p1, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iput-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    :cond_0
    iget-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->increaseTappedCount()V

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCloseAfterOpening()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterOpening:Z

    return v0
.end method

.method public isClosed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 7

    const/4 v0, 0x0

    const/4 v6, 0x3

    const/4 v5, -0x1

    const/4 v4, 0x1

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-nez v1, :cond_1

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-ne v1, v4, :cond_1

    :cond_0
    invoke-direct {p0, v6}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    :cond_1
    iget-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    if-ge v1, v2, :cond_e

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    if-lt v1, v2, :cond_3

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-nez v1, :cond_2

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    :cond_2
    iput-boolean v3, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    :cond_3
    :goto_0
    iget-boolean v1, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    int-to-float v1, v1

    const/high16 v2, 0x437a0000    # 250.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_f

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_4
    :goto_1
    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarScale:F

    :cond_5
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-ne v0, v4, :cond_7

    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterOpening:Z

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v1, :cond_6

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-ne v0, v5, :cond_7

    :cond_6
    iput-boolean v3, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterOpening:Z

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    :cond_7
    :goto_2
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    if-lez v0, :cond_8

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    if-gtz v0, :cond_8

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    :cond_8
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeTimer:I

    if-nez v0, :cond_c

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    aget v1, v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HealthBar;->updateNumbers(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->updateCounterWidth()V

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangingBarWidth:F

    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    aget v1, v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mBarSegmentWidth:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mChangingBarWidth:F

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v1, :cond_9

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget-object v1, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    array-length v1, v1

    if-ne v0, v1, :cond_9

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    :cond_9
    iget-boolean v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterValueChanges:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v1, :cond_b

    :cond_a
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    if-gtz v0, :cond_c

    :cond_b
    iput-boolean v3, p0, Lcom/dchoc/hud/HealthBar;->mCloseAfterValueChanges:Z

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    :cond_c
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eq v0, v5, :cond_d

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->updatePosition()V

    :cond_d
    return-void

    :cond_e
    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    if-le v1, v2, :cond_3

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimer:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    if-gt v1, v2, :cond_3

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    iput-boolean v3, p0, Lcom/dchoc/hud/HealthBar;->mScaling:Z

    goto/16 :goto_0

    :cond_f
    cmpg-float v2, v1, v0

    if-ltz v2, :cond_4

    move v0, v1

    goto/16 :goto_1

    :cond_10
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    if-lez v0, :cond_11

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    if-gtz v0, :cond_7

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mCloseTimer:I

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    goto/16 :goto_2

    :cond_11
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    if-lez v0, :cond_7

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    if-gtz v0, :cond_7

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    goto/16 :goto_2
.end method

.method public setBar()V
    .locals 4

    const/4 v3, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->setBarColor()V

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->getBarAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-nez v0, :cond_1

    iput-boolean v3, p0, Lcom/dchoc/hud/HealthBar;->mEnableBar:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->setBarSize()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HealthBar;->updateNumbers(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->updateCounterWidth()V

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mBarSegmentWidth:F

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mMaxCount:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mHealthCount:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mBarSegmentWidth:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    int-to-float v0, v0

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mChangingBarWidth:F

    invoke-direct {p0}, Lcom/dchoc/hud/HealthBar;->updatePosition()V

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarX:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mBarWidth:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mCounterWidth:I

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNumberX:I

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mBarY:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mBarHeight:I

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mNumberY:I

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/16 v0, 0xfa

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mScaleTimeEnd:I

    goto :goto_0
.end method

.method public setTouchType(I)V
    .locals 1

    iput p1, p0, Lcom/dchoc/hud/HealthBar;->mTouchType:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    :goto_0
    return-void

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HealthBar;->mForcedCloseTimer:I

    goto :goto_0
.end method

.method public updateAtActionStart(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/dchoc/hud/HealthBar;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    if-eq v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v1, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v1, :cond_0

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HealthBar;->switchState(I)V

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public updateDamage(I)V
    .locals 5

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/hud/HealthBar;->mChangeIndex:I

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mState:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    array-length v2, v2

    if-ne v0, v2, :cond_0

    move v0, v1

    :cond_0
    iput v1, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    iget-object v4, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    aget v4, v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mNewChangeIndex:I

    if-eq v0, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    aget v2, v2, v0

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v2, v3

    sub-int/2addr v2, p1

    if-ltz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    neg-int v3, p1

    aput v3, v2, v0

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    array-length v2, v2

    if-ne v0, v2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/dchoc/hud/HealthBar;->mChanges:[I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v3, v4

    neg-int v3, v3

    aput v3, v2, v0

    iget v2, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    iget v3, p0, Lcom/dchoc/hud/HealthBar;->mStartCount:I

    iget v4, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    sub-int/2addr v3, v4

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/hud/HealthBar;->mTappedCount:I

    goto :goto_2

    :cond_4
    return-void
.end method
