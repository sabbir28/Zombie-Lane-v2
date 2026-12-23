.class public Lcom/dchoc/hud/HUDAcceptHelp;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final ACCEPT_NAME:Ljava/lang/String; = "Accept Help"

.field public static final BUTTON_ACCEPT:I = 0x0

.field public static final BUTTON_CANCEL:I = 0x1

.field private static final CANCEL_NAME:Ljava/lang/String; = "Cancel Help"

.field public static final COLLISION_ACCEPT:I = 0x4

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_CANCEL:I = 0x5

.field public static final COLLISION_DESCRIPTION:I = 0x3

.field public static final COLLISION_PORTRAIT:I = 0x1

.field public static final COLLISION_SIZE:I = 0xa

.field public static final COLLISION_TITLE:I = 0x2


# instance fields
.field private mButtonAccept:Lcom/dchoc/hud/HUDButton;

.field private mButtonCancel:Lcom/dchoc/hud/HUDButton;

.field private mCollection:Lcom/dchoc/hud/HUDCollection;

.field private mImageBackground:Lcom/dchoc/hud/HUDImage;

.field private mImageExtra:Lcom/dchoc/hud/HUDImage;

.field private mImagePortrait:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mTargetX:F

.field private mTargetY:F

.field private mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTrackAccept:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

.field private mTrackCancel:Lcom/dchoc/idead/tracking/ButtonPressedEvent;


# direct methods
.method public constructor <init>()V
    .locals 8

    const/4 v7, 0x0

    const/4 v6, 0x4

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, v4, v4}, Lcom/dchoc/hud/HUDAcceptHelp;->setPosition(II)V

    const v0, 0x139b6

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, v1, v4, v4, v4}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13ac0

    invoke-direct {v0, v1, v4, v4}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImageExtra:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImageExtra:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v3

    invoke-direct {v1, v7, v2, v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->searchScale(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->searchScale(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x60

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x139ba

    invoke-direct {v1, v4, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x1227e

    invoke-direct {v1, v5, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iput-object v7, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    new-instance v0, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v1, "Accept Help"

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTrackAccept:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    new-instance v0, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v1, "Cancel Help"

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTrackCancel:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    return-void
.end method

.method private updatePosition()V
    .locals 4

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/NeighborCharacter;->getScreenX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v3}, Lcom/dchoc/idead/characters/NeighborCharacter;->getScreenY()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    sub-float v1, v3, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetX:F

    cmpl-float v1, v2, v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetY:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_1

    :cond_0
    iput v2, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetX:F

    iput v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetY:F

    invoke-direct {p0}, Lcom/dchoc/hud/HUDAcceptHelp;->updatePositionWithTarget()V

    :cond_1
    return-void
.end method

.method private updatePositionWithTarget()V
    .locals 9

    const/4 v7, 0x1

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    const/4 v1, -0x1

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    move v5, v4

    move v6, v4

    move v8, v4

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I

    move-result-object v0

    aget v1, v0, v4

    iput v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mPosX:I

    aget v0, v0, v7

    iput v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mPosY:I

    iget v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mPosX:I

    iget v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mPosY:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDAcceptHelp;->setPosition(II)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 4

    const/4 v1, 0x1

    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->acceptActions(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTrackAccept:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-virtual {v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->trackEvent()V

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Neighbor Help Accepted AllJoyn"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Neighbor Help Accepted AllJoyn"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Neighbor Help Accepted"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Neighbor Help Accepted"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_2
    if-ne p1, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->acceptActions(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTrackCancel:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-virtual {v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->trackEvent()V

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Neighbor Help Declined AllJoyn"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Neighbor Help Declined AllJoyn"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_3
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Neighbor Help Declined"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Neighbor Help Declined"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAcceptHelp;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public getNeighbor()Lcom/dchoc/idead/characters/NeighborCharacter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDAcceptHelp;->updatePosition()V

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    return-void
.end method

.method public setNeighbor(Lcom/dchoc/idead/characters/NeighborCharacter;)V
    .locals 6

    const/16 v5, 0x9d2

    const/high16 v4, -0x40800000    # -1.0f

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mNeighbor:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v5, :cond_2

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v5, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x1397a

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    :cond_1
    iput v4, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetX:F

    iput v4, p0, Lcom/dchoc/hud/HUDAcceptHelp;->mTargetY:F

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method
