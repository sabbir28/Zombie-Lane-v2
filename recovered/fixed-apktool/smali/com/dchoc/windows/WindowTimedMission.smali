.class public final Lcom/dchoc/windows/WindowTimedMission;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_OK:I = 0x0

.field public static final COLLISION_BACKGROUND:I = 0x2

.field public static final COLLISION_DESCRIPTION:I = 0x4

.field public static final COLLISION_OK:I = 0xa

.field public static final COLLISION_TITLE:I = 0x1

.field private static final OBJECT_ID_TIMER:I = 0x1

.field private static final OBJECT_ID_TIMER_GLOW:I = 0x2


# instance fields
.field private mButtonOK:Lcom/dchoc/hud/HUDButton;

.field private mImageHordeComing:Lcom/dchoc/hud/HUDImage;

.field private mImageTimer:Lcom/dchoc/hud/HUDImage;

.field private mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mMissionExpired:Z

.field private mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

.field private mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 9

    const/4 v8, 0x0

    const/4 v7, 0x2

    const/4 v6, -0x1

    const/4 v5, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10c14

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTimedMission;->initCollisions()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v1, v8}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x10c20

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageHordeComing:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-direct {v1, v8, v0, v7}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a2f

    invoke-direct {v1, v2, v6, v6}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a33

    invoke-direct {v1, v2, v6, v6}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setPositionY(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->getPositionY()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setPositionY(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDImage;->setId(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDImage;->setId(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageHordeComing:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iput-boolean v8, p0, Lcom/dchoc/windows/WindowTimedMission;->mMissionExpired:Z

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMissionExpired:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->expirationEventFinished()V

    :cond_0
    :goto_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMissionExpired:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->openMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->introEventFinished()V

    goto :goto_0
.end method

.method public setMission(Lcom/dchoc/idead/missions/Mission;Z)V
    .locals 7

    const/4 v2, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/windows/WindowTimedMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    iput-boolean p2, p0, Lcom/dchoc/windows/WindowTimedMission;->mMissionExpired:Z

    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8f6

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8f7

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v5, v3}, Lcom/dchoc/hud/HUDCollection;->setObjectVisible(IZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDCollection;->setObjectVisible(IZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->getFont()Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getTextWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimerGlow:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTimedMission;->mImageTimer:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->getPositionX()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v1

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x37

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v5, v4}, Lcom/dchoc/hud/HUDCollection;->setObjectVisible(IZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTimedMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDCollection;->setObjectVisible(IZ)V

    goto/16 :goto_0
.end method
