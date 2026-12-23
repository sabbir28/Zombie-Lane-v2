.class public final Lcom/dchoc/windows/WindowCreateCharacter;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final BOX_ID_BUTTON_FEMALE:I = 0x4

.field private static final BOX_ID_BUTTON_MALE:I = 0x3

.field private static final BOX_ID_RECTANGLE:I = 0x2

.field private static final BOX_ID_TITLE:I = 0x1

.field private static final BOX_ID_WOOD:I = 0x0

.field private static final ENABLE_CUSTOM_BUTTON:Z = false

.field private static final MARGIN_SMALL:I = 0x5

.field private static mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

.field private static mButtonCustom:Lcom/dchoc/hud/HUDButton;

.field private static mButtonPlay:Lcom/dchoc/hud/HUDButton;

.field private static mButtonRandom:Lcom/dchoc/hud/HUDButton;

.field private static mGenderIndex:I

.field private static mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private static mPaperDollCenterX:I

.field private static mPaperDollCenterY:I

.field private static mPaperDollHeightMax:[I

.field private static mRectangle:Lcom/dchoc/hud/RoundRectangle;

.field private static mSexButtonHeight:I

.field private static mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

.field private static mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 15

    const/4 v9, 0x4

    const/4 v14, 0x3

    const/4 v13, 0x2

    const/4 v12, 0x1

    const/4 v10, 0x0

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x139c2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->initCollisions()V

    invoke-virtual {p0, v12}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v12, v10}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8e

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->getY()I

    move-result v1

    add-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setPositionY(I)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x2af8

    const v2, 0x13a90

    invoke-direct {v0, v1, v10, v10, v2}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x862

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    invoke-virtual {p0, v13}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v1, v10}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/RoundRectangle;->setSize(II)V

    invoke-virtual {p0, v10}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v3}, Lcom/dchoc/hud/RoundRectangle;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getFont()Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x5

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/RoundRectangle;->setPosition(II)V

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v1

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getY()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v3}, Lcom/dchoc/hud/RoundRectangle;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    new-array v0, v13, [Lcom/dchoc/hud/HUDOptionButton;

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-virtual {p0, v13}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {p0, v14}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    sub-int v7, v0, v1

    sget-object v8, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1391e

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v2

    add-int/2addr v2, v7

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v4}, Lcom/dchoc/hud/RoundRectangle;->getY()I

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    sub-int/2addr v3, v5

    add-int/2addr v3, v4

    const/16 v4, 0xc28

    sget-object v5, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v8, v10

    invoke-virtual {p0, v9}, Lcom/dchoc/windows/WindowCreateCharacter;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v8, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x13912

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    sub-int/2addr v4, v5

    add-int/2addr v2, v4

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v4}, Lcom/dchoc/hud/RoundRectangle;->getY()I

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    sub-int/2addr v3, v5

    add-int/2addr v3, v4

    const/16 v4, 0xc29

    sget-object v5, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v8, v12

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v10

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v10

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->getImage()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    move v0, v10

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v0

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->getX()I

    move-result v3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDOptionButton;->getY()I

    move-result v4

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Lcom/dchoc/hud/HUDOptionButton;->setPosition(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v2

    sput v2, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtonHeight:I

    :goto_1
    new-array v2, v13, [I

    sput-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollHeightMax:[I

    sput v12, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget v2, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    invoke-static {v2}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    sput-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollHeightMax:[I

    sget v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    aput v4, v2, v3

    sput v10, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget v2, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    invoke-static {v2}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    sput-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollHeightMax:[I

    sget v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    aput v4, v2, v3

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v12

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDOptionButton;->getX()I

    move-result v2

    div-int/lit8 v3, v1, 0x2

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v10

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->getX()I

    move-result v3

    div-int/lit8 v4, v1, 0x2

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v10

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->getX()I

    move-result v3

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    sput v1, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollCenterX:I

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOptionButton;->getY()I

    move-result v1

    div-int/lit8 v2, v0, 0x2

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v10

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->getY()I

    move-result v3

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    sub-int v0, v2, v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollCenterY:I

    new-array v0, v13, [Lcom/dchoc/spriteobject/SpriteObject;

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10af6

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v10

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x115f7

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v12

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x2af9

    const v2, 0x10491

    invoke-direct {v0, v1, v10, v10, v2}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x119

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    const v0, 0x13916

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v11

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOptionButton;->getY()I

    move-result v1

    sget v2, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtonHeight:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v2

    sub-int/2addr v2, v1

    mul-int/lit8 v3, v11, 0x4

    add-int/lit8 v3, v3, 0xf

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v4

    add-int/2addr v4, v0

    const/4 v5, 0x6

    sub-int v6, v2, v4

    div-int v5, v6, v5

    mul-int/lit8 v6, v5, 0x2

    add-int/2addr v4, v6

    sget-object v6, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v6}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v6

    sget-object v8, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v8}, Lcom/dchoc/hud/RoundRectangle;->getWidth()I

    move-result v8

    add-int/2addr v6, v8

    sub-int/2addr v6, v7

    sub-int/2addr v6, v3

    sub-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    sget-object v4, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v6

    invoke-virtual {v2, v3, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v1

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v2, v5, 0x2

    add-int/2addr v1, v2

    div-int/lit8 v0, v0, 0x2

    add-int v3, v1, v0

    div-int/lit8 v0, v11, 0x2

    add-int v2, v6, v0

    new-array v0, v9, [Lcom/dchoc/hud/HUDOptionButton;

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    sget-object v6, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x13916

    const/16 v4, 0xc2a

    sget-object v5, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v10

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v4, Lcom/dchoc/hud/HUDOptionButton;

    const v5, 0x1390e

    add-int/lit8 v1, v11, 0x5

    mul-int/lit8 v1, v1, 0x1

    add-int v6, v2, v1

    const/16 v8, 0xc2b

    sget-object v9, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    move v7, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v4, v0, v12

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v4, Lcom/dchoc/hud/HUDOptionButton;

    const v5, 0x1391a

    add-int/lit8 v1, v11, 0x5

    mul-int/lit8 v1, v1, 0x2

    add-int v6, v2, v1

    const/16 v8, 0xc2c

    sget-object v9, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    move v7, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v4, v0, v13

    sget-object v6, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1392e

    add-int/lit8 v4, v11, 0x5

    mul-int/lit8 v4, v4, 0x3

    add-int/2addr v2, v4

    const/16 v4, 0xc2d

    sget-object v5, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v14

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonRandom:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v10

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v12

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v13

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v14

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v10

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v12

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void

    :cond_1
    move v0, v10

    move v1, v10

    goto/16 :goto_1
.end method

.method private randomizeCharacter()V
    .locals 13

    const/16 v12, 0x19

    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v1, 0x0

    const/16 v0, 0x777

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v4

    const/4 v0, 0x7

    new-array v5, v0, [I

    fill-array-data v5, :array_0

    array-length v0, v5

    new-array v6, v0, [Ljava/util/Vector;

    move v0, v1

    :goto_0
    array-length v2, v6

    if-ge v0, v2, :cond_0

    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    aput-object v2, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    invoke-virtual {v4, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    move v3, v1

    :goto_2
    array-length v7, v5

    if-ge v3, v7, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v7

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v8

    if-ne v7, v8, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v7

    aget v8, v5, v3

    if-ne v7, v8, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getRequiredLevel()I

    move-result v7

    if-gtz v7, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->isAvailableForPurchase()Z

    move-result v7

    if-eqz v7, :cond_1

    aget-object v7, v6, v3

    invoke-virtual {v7, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_3
    move v2, v1

    :goto_3
    array-length v0, v6

    if-ge v2, v0, :cond_5

    aget-object v0, v6, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_4

    aget-object v0, v6, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v0

    aget-object v3, v6, v2

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;)V

    :cond_4
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x782

    if-ne v0, v2, :cond_6

    new-array v0, v11, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v12}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x89f

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v9

    const/16 v2, 0x89e

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v10

    :goto_4
    move v2, v1

    :goto_5
    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v3, v3

    if-ge v2, v3, :cond_7

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->unpress()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_6
    new-array v0, v11, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v12}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x87a

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v9

    const/16 v2, 0x87b

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v10

    goto :goto_4

    :cond_7
    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    :goto_6
    array-length v2, v0

    if-ge v1, v2, :cond_8

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    :cond_8
    return-void

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    nop

    :array_0
    .array-data 4
        0x84b
        0x846
        0x845
        0x849
        0x843
        0x84a
        0x848
    .end array-data
.end method

.method private refreshSkintoneButtons()V
    .locals 7

    const/16 v6, 0x19

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v1, 0x782

    if-ne v0, v1, :cond_0

    new-array v0, v5, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v1, 0x89f

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v3

    const/16 v1, 0x89e

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v4

    :goto_0
    move v1, v2

    :goto_1
    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v3, v3

    if-ge v1, v3, :cond_1

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOptionButton;->unpress()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    new-array v0, v5, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v1, 0x87a

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v3

    const/16 v1, 0x87b

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v4

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    :goto_2
    array-length v1, v0

    if-ge v2, v1, :cond_2

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    add-int/lit8 v1, v2, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    :cond_2
    return-void

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method


# virtual methods
.method public callback(I)V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/16 v4, 0x19

    const/4 v3, 0x0

    const/4 v2, 0x1

    sparse-switch p1, :sswitch_data_0

    :cond_0
    :goto_0
    return-void

    :sswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x781

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    sput v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget v0, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->refreshSkintoneButtons()V

    goto :goto_0

    :sswitch_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x782

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    sput v2, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    sget v0, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->refreshSkintoneButtons()V

    goto :goto_0

    :sswitch_2
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    goto :goto_0

    :sswitch_3
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    goto :goto_0

    :sswitch_4
    invoke-direct {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->randomizeCharacter()V

    goto :goto_0

    :sswitch_5
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    sget-object v0, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    const/16 v1, 0x84b

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->unequipItem(I)V

    goto :goto_0

    :sswitch_6
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v1, 0x782

    if-ne v0, v1, :cond_1

    new-array v0, v6, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v4}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v3

    const/16 v1, 0x89f

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v1, 0x89e

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v5

    :goto_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    sput-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

    add-int/lit16 v2, p1, -0xc2b

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;)V

    goto/16 :goto_0

    :cond_1
    new-array v0, v6, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v4}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v3

    const/16 v1, 0x87a

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v1, 0x87b

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v0, v5

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0xc28 -> :sswitch_0
        0xc29 -> :sswitch_1
        0xc2a -> :sswitch_5
        0xc2b -> :sswitch_6
        0xc2c -> :sswitch_6
        0xc2d -> :sswitch_6
        0x2af8 -> :sswitch_2
        0x2af9 -> :sswitch_4
        0x2afa -> :sswitch_3
    .end sparse-switch
.end method

.method public draw()V
    .locals 6

    const/4 v5, 0x1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    iget v0, p0, Lcom/dchoc/windows/WindowCreateCharacter;->mState:I

    if-eq v0, v5, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->getX()I

    move-result v0

    sget v1, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollCenterX:I

    add-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCreateCharacter;->getY()I

    move-result v1

    sget v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollCenterY:I

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollBodyBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowCreateCharacter;->mPaperDollHeightMax:[I

    sget v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    aget v2, v2, v3

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    sget v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    if-nez v3, :cond_1

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-static {v0, v1, v2, v5, v3}, Lcom/dchoc/hud/PaperDoll;->drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;ZLcom/dchoc/spriteobject/SpriteObject;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v3, Lcom/dchoc/windows/WindowCreateCharacter;->mGenderIndex:I

    if-ne v3, v5, :cond_0

    sget-object v3, Lcom/dchoc/windows/WindowCreateCharacter;->mShotgunAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, v5

    invoke-static {v0, v1, v2, v5, v3}, Lcom/dchoc/hud/PaperDoll;->drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;ZLcom/dchoc/spriteobject/SpriteObject;)V

    goto :goto_0
.end method
