.class public final Lcom/dchoc/windows/WindowCustomization;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final MODE_DOG:I = 0x2

.field public static final MODE_DOG_COLLAR:I = 0xc8

.field public static final MODE_DOG_HEAD:I = 0xc9

.field public static final MODE_FEMALE_BOTTOMS:I = 0x68

.field public static final MODE_FEMALE_HAIR:I = 0x65

.field public static final MODE_FEMALE_HATS:I = 0x64

.field public static final MODE_FEMALE_JACKETS:I = 0x66

.field public static final MODE_FEMALE_SHOES:I = 0x69

.field public static final MODE_FEMALE_SPECIAL:I = 0x6a

.field public static final MODE_FEMALE_TOPS:I = 0x67

.field public static final MODE_MAIN:I = 0x0

.field public static final MODE_MALE_BOTTOMS:I = 0x5

.field public static final MODE_MALE_FACE:I = 0x2

.field public static final MODE_MALE_HAIR:I = 0x1

.field public static final MODE_MALE_HATS:I = 0x0

.field public static final MODE_MALE_JACKETS:I = 0x3

.field public static final MODE_MALE_SHOES:I = 0x6

.field public static final MODE_MALE_SPECIAL:I = 0x7

.field public static final MODE_MALE_TOPS:I = 0x4

.field public static final MODE_SPOUSE:I = 0x1

.field private static SKINTONES:[Lcom/dchoc/idead/items/AvatarItem;

.field private static smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

.field private static smCashCounter:Lcom/dchoc/hud/HUDCounter;

.field private static smCoinsCounter:Lcom/dchoc/hud/HUDCounter;

.field private static smExtraPiece:Lcom/dchoc/hud/HUDImage;

.field private static smLeftPart:Lcom/dchoc/hud/RoundRectangle;

.field private static smLockedDogImage:Lcom/dchoc/hud/HUDImage;

.field private static smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

.field private static smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

.field private static smMode:I

.field private static smRightPart:Lcom/dchoc/hud/RoundRectangle;

.field private static smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

.field private static smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

.field private static smTabs:[Lcom/dchoc/hud/HUDTab;

.field private static smTitle:Lcom/dchoc/hud/HUDAutoTextField;


# instance fields
.field private mInitTouchAreas:Z


# direct methods
.method public constructor <init>()V
    .locals 8

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13aa4

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCustomization;->initCollisions()V

    const v0, 0x9470

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowCustomization;->constructCloseButton(I)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smLeftPart:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLeftPart:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLeftPart:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setRightPart(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLeftPart:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setGradient(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v1, Lcom/dchoc/windows/WindowCustomization;->smRightPart:Lcom/dchoc/hud/RoundRectangle;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smRightPart:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smRightPart:Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/RoundRectangle;->setLeftPart(Z)V

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smRightPart:Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/RoundRectangle;->setGradient(Z)V

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13982

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v1, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x1e

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowCustomization;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x81e

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x1

    const v2, 0x10498

    iget-object v3, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x16

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smCashCounter:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x0

    const v2, 0x1046f

    iget-object v3, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x17

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    const/4 v0, 0x3

    new-array v6, v0, [Lcom/dchoc/hud/HUDTab;

    const/4 v7, 0x0

    new-instance v0, Lcom/dchoc/hud/HUDTab;

    const/16 v1, 0x7d0

    iget-object v2, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    const v4, 0x1392a

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;IZ)V

    aput-object v0, v6, v7

    const/4 v7, 0x1

    new-instance v0, Lcom/dchoc/hud/HUDTab;

    const/16 v1, 0x7d1

    iget-object v2, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    const v4, 0x13922

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;IZ)V

    aput-object v0, v6, v7

    const/4 v7, 0x2

    new-instance v0, Lcom/dchoc/hud/HUDTab;

    const/16 v1, 0x7d2

    iget-object v2, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    const v4, 0x13926

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;IZ)V

    aput-object v0, v6, v7

    sput-object v6, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v0

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDTab;->setNeighbors([Lcom/dchoc/hud/HUDTab;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/dchoc/hud/HUDOptionButton;

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x0

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1391e

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc28

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x51

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x1

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x13912

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc29

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/hud/HUDOptionButton;

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x46

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x0

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x13916

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc2a

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x47

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x1

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1390e

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc2b

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x48

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x2

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1391a

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc2c

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x49

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v6, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    const/4 v7, 0x3

    new-instance v0, Lcom/dchoc/hud/HUDOptionButton;

    const v1, 0x1392e

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    const/16 v4, 0xc2d

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDOptionButton;-><init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V

    aput-object v0, v6, v7

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/hud/HUDMenuPanel;

    const/4 v1, 0x0

    new-instance v2, Lcom/dchoc/hud/HUDMenuPanel;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDMenuPanel;-><init>(I)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lcom/dchoc/hud/HUDMenuPanel;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDMenuPanel;-><init>(I)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-instance v2, Lcom/dchoc/hud/HUDMenuPanel;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lcom/dchoc/hud/HUDMenuPanel;-><init>(I)V

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v0, 0x0

    :goto_1
    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    array-length v3, v3

    if-ge v0, v3, :cond_1

    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v3, v3, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    sget-object v5, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDMenuPanel;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    sget-object v7, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v7, v7, v0

    invoke-virtual {v7}, Lcom/dchoc/hud/HUDMenuPanel;->getHeight()I

    move-result v7

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/hud/HUDMenuPanel;->setPosition(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x10a6c

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13a27

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogImage:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedDogImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v0, Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0xa

    add-int/2addr v1, v2

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x5

    sub-int/2addr v3, v5

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/spriteobject/CollisionBox;-><init>(IIIII)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x66a

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x66a

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCustomization;->initTouchAreas()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->initCollection()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refresh()V

    return-void
.end method

.method private getArrayIndexByItemSubtype(I)I
    .locals 1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 v0, -0x1

    :goto_0
    return v0

    :pswitch_1
    const/4 v0, 0x0

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x3

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_6
    const/4 v0, 0x5

    goto :goto_0

    :pswitch_7
    const/4 v0, 0x6

    goto :goto_0

    :pswitch_8
    const/4 v0, 0x7

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x843
        :pswitch_4
        :pswitch_8
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_7
        :pswitch_5
        :pswitch_6
        :pswitch_0
        :pswitch_8
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private getCharacterIndexByGender(I)I
    .locals 1

    sparse-switch p1, :sswitch_data_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :sswitch_0
    const/4 v0, 0x0

    goto :goto_0

    :sswitch_1
    const/4 v0, 0x1

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x2

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_2
        0x781 -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method

.method private initCollection()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLeftPart:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smRightPart:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smCashCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCustomization;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    aget-object v1, v1, v7

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    aget-object v1, v1, v7

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v4

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v5

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v5

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedDogImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private refresh()V
    .locals 7

    const/16 v3, 0x19

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v1, 0x0

    const/4 v4, 0x1

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDMenuPanel;->select(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    :goto_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x782

    if-ne v0, v2, :cond_4

    new-array v0, v6, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x89f

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v4

    const/16 v2, 0x89e

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v5

    :goto_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    :goto_4
    return-void

    :pswitch_0
    const/16 v0, 0xf

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x781

    if-ne v0, v2, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v0, v0, v4

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    goto :goto_1

    :pswitch_1
    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x781

    if-ne v0, v2, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v0, v0, v4

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    goto/16 :goto_1

    :pswitch_2
    const/16 v0, 0x2b

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smMenuPanels:[Lcom/dchoc/hud/HUDMenuPanel;

    aget-object v0, v0, v5

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setVisible(Z)V

    goto/16 :goto_1

    :pswitch_3
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    goto/16 :goto_2

    :pswitch_4
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    goto/16 :goto_2

    :cond_4
    new-array v0, v6, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x87a

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v4

    const/16 v2, 0x87b

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    aput-object v2, v0, v5

    goto/16 :goto_3

    :cond_5
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    aget-object v3, v0, v4

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v2

    if-eqz v2, :cond_6

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v5

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    goto/16 :goto_4

    :cond_6
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    aget-object v0, v0, v5

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    goto/16 :goto_4

    :cond_7
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->press()V

    goto/16 :goto_4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x781
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method private refreshTouchAreas()V
    .locals 8

    const/16 v7, 0xf

    const/4 v6, 0x2

    const/16 v5, 0x29

    const/4 v4, 0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    move v2, v1

    :goto_1
    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    array-length v3, v3

    if-ge v2, v3, :cond_0

    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    aget-object v3, v3, v2

    invoke-virtual {v3, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    packed-switch v0, :pswitch_data_0

    :cond_2
    :goto_2
    return-void

    :pswitch_0
    invoke-static {v7}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x781

    if-ne v0, v2, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto :goto_2

    :cond_3
    invoke-static {v7}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x782

    if-ne v0, v2, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v4

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v4

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto :goto_2

    :pswitch_1
    invoke-static {v5}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v5}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x781

    if-ne v0, v2, :cond_4

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto :goto_2

    :cond_4
    invoke-static {v5}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x782

    if-ne v0, v2, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v4

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v4

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto/16 :goto_2

    :pswitch_2
    const/16 v0, 0x2b

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto/16 :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private setMode(I)V
    .locals 4

    const/4 v3, 0x1

    const/4 v1, 0x0

    sput p1, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refreshTouchAreas()V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_1
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    packed-switch v0, :pswitch_data_0

    :cond_2
    :goto_2
    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refresh()V

    return-void

    :pswitch_0
    move v0, v1

    :goto_3
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v2, v2

    if-ge v0, v2, :cond_3

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    :goto_4
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v0, v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :pswitch_1
    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedSpouseText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_5
    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v2, v2

    if-ge v0, v2, :cond_5

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smSexButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v2, v2, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_5
    :goto_6
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v0, v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smSkinButtons:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDOptionButton;->setVisible(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :pswitch_2
    const/16 v0, 0x2b

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smLockedDogText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method


# virtual methods
.method public callback(I)V
    .locals 7

    const/16 v6, 0x19

    const/4 v5, 0x3

    const/4 v0, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    :goto_0
    return-void

    :sswitch_0
    const/16 v0, 0xf

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setActiveAvatar(I)V

    invoke-direct {p0, v1}, Lcom/dchoc/windows/WindowCustomization;->setMode(I)V

    goto :goto_0

    :sswitch_1
    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setActiveAvatar(I)V

    :cond_0
    invoke-direct {p0, v2}, Lcom/dchoc/windows/WindowCustomization;->setMode(I)V

    goto :goto_0

    :sswitch_2
    const/16 v1, 0x2b

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-eqz v1, :cond_1

    const/16 v1, 0x2b

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->setActiveAvatar(I)V

    :cond_1
    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowCustomization;->setMode(I)V

    goto :goto_0

    :sswitch_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v3

    sparse-switch v3, :sswitch_data_1

    move v0, v1

    :goto_1
    :sswitch_4
    move v3, v1

    :goto_2
    sget-object v4, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v4, v4, v0

    array-length v4, v4

    if-ge v3, v4, :cond_2

    sget-object v4, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v4, v4, v0

    aget-object v4, v4, v3

    invoke-virtual {v4, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :sswitch_5
    move v0, v1

    goto :goto_1

    :sswitch_6
    move v0, v2

    goto :goto_1

    :cond_2
    const/16 v1, 0xc8

    if-lt p1, v1, :cond_5

    add-int/lit16 v1, p1, -0xc8

    :goto_3
    const/16 v3, 0x64

    if-lt v1, v3, :cond_3

    add-int/lit8 v1, v1, -0x64

    :cond_3
    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v2, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v2, v0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto :goto_0

    :sswitch_7
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x781

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refresh()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refreshTouchAreas()V

    goto :goto_0

    :sswitch_8
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x782

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refresh()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refreshTouchAreas()V

    goto/16 :goto_0

    :sswitch_9
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x84b

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->unequipItem(I)V

    goto/16 :goto_0

    :sswitch_a
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v3

    const/16 v4, 0x782

    if-ne v3, v4, :cond_4

    new-array v3, v5, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v4

    aput-object v4, v3, v1

    const/16 v1, 0x89f

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v3, v2

    const/16 v1, 0x89e

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v3, v0

    sput-object v3, Lcom/dchoc/windows/WindowCustomization;->SKINTONES:[Lcom/dchoc/idead/items/AvatarItem;

    :goto_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->SKINTONES:[Lcom/dchoc/idead/items/AvatarItem;

    add-int/lit16 v2, p1, -0xc2b

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->SKINTONES:[Lcom/dchoc/idead/items/AvatarItem;

    goto/16 :goto_0

    :cond_4
    new-array v3, v5, [Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v4

    aput-object v4, v3, v1

    const/16 v1, 0x87a

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v3, v2

    const/16 v1, 0x87b

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    aput-object v1, v3, v0

    sput-object v3, Lcom/dchoc/windows/WindowCustomization;->SKINTONES:[Lcom/dchoc/idead/items/AvatarItem;

    goto :goto_4

    :cond_5
    move v1, p1

    goto/16 :goto_3

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_3
        0x2 -> :sswitch_3
        0x3 -> :sswitch_3
        0x4 -> :sswitch_3
        0x5 -> :sswitch_3
        0x6 -> :sswitch_3
        0x7 -> :sswitch_3
        0x64 -> :sswitch_3
        0x65 -> :sswitch_3
        0x66 -> :sswitch_3
        0x67 -> :sswitch_3
        0x68 -> :sswitch_3
        0x69 -> :sswitch_3
        0x6a -> :sswitch_3
        0xc8 -> :sswitch_3
        0xc9 -> :sswitch_3
        0x7d0 -> :sswitch_0
        0x7d1 -> :sswitch_1
        0x7d2 -> :sswitch_2
        0xc28 -> :sswitch_7
        0xc29 -> :sswitch_8
        0xc2a -> :sswitch_9
        0xc2b -> :sswitch_a
        0xc2c -> :sswitch_a
        0xc2d -> :sswitch_a
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x2b -> :sswitch_4
        0x781 -> :sswitch_5
        0x782 -> :sswitch_6
    .end sparse-switch
.end method

.method public draw()V
    .locals 5

    const/4 v4, 0x1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    iget v0, p0, Lcom/dchoc/windows/WindowCustomization;->mState:I

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowCustomization;->smExtraPiece:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    if-eqz v0, :cond_1

    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    if-ne v0, v4, :cond_0

    const/16 v0, 0x29

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    sget v0, Lcom/dchoc/windows/WindowCustomization;->smMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const/16 v0, 0x2b

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCustomization;->getX()I

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCustomization;->getY()I

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v1, v3

    invoke-static {v2, v1, v0, v4}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    :cond_2
    return-void
.end method

.method public initTouchAreas()V
    .locals 11

    const/4 v5, 0x3

    const/16 v4, 0x8

    const/4 v10, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    new-array v0, v5, [[Lcom/dchoc/hud/HUDTouchArea;

    new-array v3, v4, [Lcom/dchoc/hud/HUDTouchArea;

    aput-object v3, v0, v1

    const/4 v3, 0x7

    new-array v3, v3, [Lcom/dchoc/hud/HUDTouchArea;

    aput-object v3, v0, v2

    new-array v3, v10, [Lcom/dchoc/hud/HUDTouchArea;

    aput-object v3, v0, v10

    sput-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    new-array v9, v5, [[Ljava/util/Vector;

    new-array v0, v4, [Ljava/util/Vector;

    aput-object v0, v9, v1

    new-array v0, v4, [Ljava/util/Vector;

    aput-object v0, v9, v2

    new-array v0, v10, [Ljava/util/Vector;

    aput-object v0, v9, v10

    move v0, v1

    :goto_0
    array-length v3, v9

    if-ge v0, v3, :cond_1

    move v3, v1

    :goto_1
    aget-object v4, v9, v0

    array-length v4, v4

    if-ge v3, v4, :cond_0

    aget-object v4, v9, v0

    new-instance v5, Ljava/util/Vector;

    const/16 v6, 0x10

    invoke-direct {v5, v6}, Ljava/util/Vector;-><init>(I)V

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x5a

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    const/16 v0, 0x777

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v6

    move v3, v1

    :goto_2
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_5

    invoke-virtual {v6, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->isAvailableForPurchase()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v5, v0}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v5

    if-lez v5, :cond_4

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/dchoc/windows/WindowCustomization;->getCharacterIndexByGender(I)I

    move-result v7

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/dchoc/windows/WindowCustomization;->getArrayIndexByItemSubtype(I)I

    move-result v5

    if-ne v7, v2, :cond_3

    if-lt v5, v10, :cond_3

    add-int/lit8 v5, v5, -0x1

    :cond_3
    const/4 v8, -0x1

    if-eq v5, v8, :cond_4

    aget-object v7, v9, v7

    aget-object v5, v7, v5

    iget-object v7, p0, Lcom/dchoc/windows/WindowCustomization;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v8, 0x5a

    invoke-virtual {v7, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    invoke-static {v5, v0, v7, v10}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_4
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_5
    move v7, v1

    :goto_3
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    array-length v0, v0

    if-ge v7, v0, :cond_7

    move v8, v1

    :goto_4
    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    array-length v0, v0

    if-ge v8, v0, :cond_6

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v10, v0, v7

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v9, v7

    aget-object v5, v3, v8

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v10, v8

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    aget-object v0, v0, v8

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    aget-object v0, v0, v8

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDTouchArea;->setParent(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smAvatarItems:[[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    aget-object v0, v0, v8

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_4

    :cond_6
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_3

    :cond_7
    return-void
.end method

.method public open()V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowCustomization;->mInitTouchAreas:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowCustomization;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->removeObjects()V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCustomization;->initTouchAreas()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->initCollection()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCustomization;->refresh()V

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowCustomization;->mInitTouchAreas:Z

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0xf

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    const/16 v0, 0x7d0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowCustomization;->callback(I)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x29

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-ne v0, v1, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    const/16 v0, 0x7d1

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowCustomization;->callback(I)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/16 v1, 0x2b

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowCustomization;->smTabs:[Lcom/dchoc/hud/HUDTab;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    const/16 v0, 0x7d2

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowCustomization;->callback(I)V

    goto :goto_0
.end method

.method public setInitTouchAreas()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowCustomization;->mInitTouchAreas:Z

    return-void
.end method
