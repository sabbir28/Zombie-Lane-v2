.class public Lcom/dchoc/idead/ScalingButton;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IButton;


# static fields
.field public static final ALIGNMENT_BOTTOM:I = 0x20

.field public static final ALIGNMENT_CENTER:I = 0x43

.field public static final ALIGNMENT_HCENTER:I = 0x1

.field public static final ALIGNMENT_LEFT:I = 0x4

.field public static final ALIGNMENT_RIGHT:I = 0x8

.field public static final ALIGNMENT_TOP:I = 0x10

.field public static final ALIGNMENT_VCENTER:I = 0x42

.field public static final BUTTON_DISPATCH_EVENT:I = 0x6

.field public static final BUTTON_HIGHLIGHTED:I = 0x1

.field public static final BUTTON_IDLE:I = 0x0

.field public static final BUTTON_LOCKED_HIGHLIGHTED:I = 0x4

.field public static final BUTTON_LOCKED_IDLE:I = 0x3

.field public static final BUTTON_LOCKED_SELECTED:I = 0x5

.field public static final BUTTON_SELECTED:I = 0x2

.field private static final COLLISION_BOX_AREA_LEFT:I = 0x0

.field private static final COLLISION_BOX_AREA_RIGHT:I = 0x1

.field private static final COLLISION_BOX_MARGIN:I = 0x2

.field public static final EVENT_DATA_EVENT_ID:I = 0x0

.field public static final EVENT_DATA_EVENT_TYPE:I = 0x1

.field private static final INDEX_TILE_WIDTH:I = 0x5

.field private static final INDEX_TILE_X:I = 0x4

.field private static final INDEX_X_LEFT:I = 0x0

.field private static final INDEX_X_RIGHT:I = 0x2

.field private static final INDEX_Y_LEFT:I = 0x1

.field private static final INDEX_Y_RIGHT:I = 0x3

.field private static final PRESSED_SIZE_INCREASE:I = 0xa

.field public static final SHRINK_TO_FIT:I = -0x1

.field public static final STATE_NONE:I = -0x1

.field private static final SWITCH_MARGIN:I = 0x1e

.field public static final SWITCH_NOT_USED:I = -0x1

.field private static final TEXT_XMARGIN:I = 0x3

.field private static final TEXT_YMARGIN:I = 0x3


# instance fields
.field private mAlignment:I

.field private mButtonCollisionXOffset:I

.field private mButtonCollisionYOffset:I

.field private mButtonHeight:I

.field private mButtonIcon:Lcom/dchoc/spriteobject/SpriteObject;

.field private mButtonTextAreaHeight:I

.field private mButtonTextAreaWidth:I

.field private mButtonTextPosition:[[I

.field private mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

.field private mButtonWidth:I

.field private mButtonX:I

.field private mButtonY:I

.field private mEvent:[I

.field private mFonts:[Lcom/dchoc/imagefont/ImageFont;

.field private mLabel:Ljava/lang/String;

.field private mLeftTileStart:I

.field private mMiddleTileStart:I

.field private mMiddleTileWidth:I

.field private mNextState:I

.field private mRightTileWidth:I

.field private mState:I

.field private mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

.field private mSwitchState:I

.field private mSwitchTexts:[Ljava/lang/String;

.field private mSwitchValueCount:I

.field private mTextAlignment:I

.field private mVisible:Z


# direct methods
.method public constructor <init>(IIIIIILjava/lang/String;[IIII[Lcom/dchoc/imagefont/ImageFont;I[Ljava/lang/String;)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mEvent:[I

    const/4 v1, -0x1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    const/4 v1, 0x6

    new-array v1, v1, [[I

    const/4 v2, 0x0

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_1

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_2

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_4

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const/4 v3, 0x6

    new-array v3, v3, [I

    fill-array-data v3, :array_5

    aput-object v3, v1, v2

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    const/4 v1, -0x1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    iput p1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iput p2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    iput p5, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    iput p6, p0, Lcom/dchoc/idead/ScalingButton;->mTextAlignment:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dchoc/idead/ScalingButton;->mVisible:Z

    iput-object p7, p0, Lcom/dchoc/idead/ScalingButton;->mLabel:Ljava/lang/String;

    const/4 v1, -0x1

    move/from16 v0, p13

    if-eq v0, v1, :cond_1

    new-instance v1, Lcom/dchoc/spriteobject/SpriteObject;

    move/from16 v0, p13

    invoke-direct {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mEvent:[I

    const/4 v2, 0x0

    aput p9, v1, v2

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mEvent:[I

    const/4 v2, 0x1

    aput p10, v1, v2

    move/from16 v0, p11

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    move-object/from16 v0, p12

    iput-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    new-instance v1, Lcom/dchoc/spriteobject/SpriteObject;

    move-object/from16 v0, p8

    invoke-direct {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>([I)V

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/ScalingButton;->mLeftTileStart:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonCollisionXOffset:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonCollisionYOffset:I

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    const/4 v1, 0x0

    :goto_1
    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v3, v3, v1

    const/4 v4, 0x0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    aput v5, v3, v4

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v3, v3, v1

    const/4 v4, 0x1

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    aput v5, v3, v4

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v4, v4, v1

    const/4 v5, 0x2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    iget v6, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    add-int/2addr v3, v6

    iget-object v6, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v6, v6, v1

    const/4 v7, 0x0

    aget v6, v6, v7

    sub-int/2addr v3, v6

    sub-int v2, v3, v2

    aput v2, v4, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    if-eqz p14, :cond_0

    move-object/from16 v0, p14

    iput-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    goto/16 :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {p0, p3, p4}, Lcom/dchoc/idead/ScalingButton;->setSize(II)V

    return-void

    :array_0
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data

    :array_2
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data

    :array_3
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data

    :array_4
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data

    :array_5
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        -0x1
        -0x1
    .end array-data
.end method


# virtual methods
.method public destroy()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonIcon:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonIcon:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonIcon:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    iput-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_2
    return-void
.end method

.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 6

    const/4 v1, 0x1

    const/4 v5, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/ScalingButton;->mVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    sub-int v3, v0, v3

    iget-object v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-virtual {p1, v2, v5, v3, v4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :goto_1
    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    sub-int/2addr v2, v3

    if-ge v0, v2, :cond_3

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    sub-int/2addr v3, v4

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-virtual {p1, v0, v5, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    sub-int v3, v0, v3

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    if-ge v2, v1, :cond_2

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    :cond_2
    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    add-int/2addr v0, v2

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    sub-int/2addr v0, v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-virtual {p1, v0, v5, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-virtual {p1, v5, v5, v0, v2}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v2, v2, v3

    aget v2, v2, v5

    add-int/2addr v2, v0

    const/4 v0, 0x4

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mTextAlignment:I

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_4

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaWidth:I

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v2

    move v2, v0

    move v0, v1

    :cond_4
    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    iget-object v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    iget v5, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v4, v4, v5

    aget v1, v4, v1

    add-int/2addr v1, v3

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaHeight:I

    iget-object v4, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    iget v5, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/ScalingButton;->mLabel:Ljava/lang/String;

    or-int/lit8 v0, v0, 0x10

    invoke-virtual {v3, v4, v2, v1, v0}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaWidth:I

    add-int/2addr v2, v3

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto/16 :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v0, v0, v3

    iget-object v3, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    aget-object v3, v3, v4

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaWidth:I

    add-int/2addr v2, v4

    const/16 v4, 0x18

    invoke-virtual {v0, v3, v2, v1, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto/16 :goto_0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    return v0
.end method

.method public getPivotX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPivotY()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSwitchValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    return v0
.end method

.method public getVisible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/ScalingButton;->mVisible:Z

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    return v0
.end method

.method public logicUpdate(I)[I
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    if-eq v0, v4, :cond_1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v0

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    invoke-virtual {v0, v1, v4, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileStart:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mMiddleTileWidth:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mRightTileWidth:I

    :cond_0
    iput v4, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    iput v3, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    if-lez v0, :cond_2

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    if-lt v0, v1, :cond_2

    iput v3, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mEvent:[I

    :goto_0
    return-object v0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pointerEventOccurred(III)Z
    .locals 7

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/ScalingButton;->mVisible:Z

    if-nez v0, :cond_0

    :goto_0
    return v1

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    if-ne v0, v2, :cond_6

    const/16 v0, 0xa

    :goto_1
    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    sub-int/2addr v3, v0

    iget v4, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    sub-int/2addr v4, v0

    iget v5, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    shl-int/lit8 v6, v0, 0x1

    add-int/2addr v5, v6

    iget v6, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    shl-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v6

    if-lt p1, v3, :cond_2

    add-int/2addr v3, v5

    if-gt p1, v3, :cond_2

    if-lt p2, v4, :cond_2

    add-int/2addr v0, v4

    if-gt p2, v0, :cond_2

    move v0, v2

    :goto_2
    if-ne p3, v2, :cond_3

    if-eqz v0, :cond_3

    const/4 v1, 0x2

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    :cond_1
    :goto_3
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_2

    :cond_3
    if-eq p3, v2, :cond_5

    if-eqz v0, :cond_5

    if-nez p3, :cond_4

    :cond_4
    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    if-eq v1, v2, :cond_1

    iput v2, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    goto :goto_3

    :cond_5
    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    if-eqz v2, :cond_1

    iput v1, p0, Lcom/dchoc/idead/ScalingButton;->mNextState:I

    goto :goto_3

    :cond_6
    move v0, v1

    goto :goto_1
.end method

.method public resetState()V
    .locals 4

    const/4 v3, 0x0

    iput v3, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    return-void
.end method

.method public setAlignment(I)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/ScalingButton;->setPosition(II)V

    return-void
.end method

.method public setFonts([Lcom/dchoc/imagefont/ImageFont;)V
    .locals 2

    iput-object p1, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/ScalingButton;->setSize(II)V

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/ScalingButton;->mLabel:Ljava/lang/String;

    return-void
.end method

.method public setPosition(II)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iput p2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    :cond_0
    :goto_0
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    :cond_1
    :goto_1
    return-void

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    and-int/lit8 v0, v0, 0x42

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    shr-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mAlignment:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    shr-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    goto :goto_1
.end method

.method public setSize(II)V
    .locals 12

    const/4 v11, 0x2

    const/4 v10, -0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int v4, v0, v2

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v0, v0, v1

    aget v0, v0, v1

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    aget-object v2, v2, v1

    aget v2, v2, v11

    add-int v7, v0, v2

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    move v0, v1

    move v2, v1

    move v3, v1

    :goto_0
    iget v5, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    if-ge v0, v5, :cond_1

    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v0, v10, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v5

    add-int/lit8 v5, v5, 0x1e

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    move v3, v1

    :cond_1
    move v0, v1

    :goto_1
    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    array-length v5, v5

    if-ge v0, v5, :cond_4

    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v5, :cond_3

    move v5, v3

    move v3, v1

    :goto_2
    iget v8, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchValueCount:I

    if-ge v3, v8, :cond_2

    iget-object v8, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v8, v8, v0

    iget-object v9, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    aget-object v9, v9, v3

    invoke-virtual {v8, v9}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1e

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    move v3, v5

    :cond_3
    iget-object v5, p0, Lcom/dchoc/idead/ScalingButton;->mFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v5, v5, v0

    iget-object v8, p0, Lcom/dchoc/idead/ScalingButton;->mLabel:Ljava/lang/String;

    invoke-virtual {v5, v8}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    add-int v0, v4, v3

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    add-int v0, v6, v2

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    if-eq p1, v10, :cond_5

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    :cond_5
    if-eq p2, v10, :cond_6

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonHeight:I

    :cond_6
    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonWidth:I

    iget-object v2, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    iget v3, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v2, v2, v3

    aget v1, v2, v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextPosition:[[I

    iget v2, p0, Lcom/dchoc/idead/ScalingButton;->mState:I

    aget-object v1, v1, v2

    aget v1, v1, v11

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaWidth:I

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTiles:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonTextAreaHeight:I

    iget v0, p0, Lcom/dchoc/idead/ScalingButton;->mButtonX:I

    iget v1, p0, Lcom/dchoc/idead/ScalingButton;->mButtonY:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/ScalingButton;->setPosition(II)V

    return-void
.end method

.method public setSwitchValue(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    iput p1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchGraphics:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchTexts:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iput p1, p0, Lcom/dchoc/idead/ScalingButton;->mSwitchState:I

    goto :goto_0
.end method

.method public setVisible(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/ScalingButton;->mVisible:Z

    return-void
.end method
