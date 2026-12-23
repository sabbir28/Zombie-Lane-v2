.class public Lcom/dchoc/windows/WindowLevelUpBase;
.super Lcom/dchoc/windows/Window;


# static fields
.field protected static final COLLISION_ID_BACKGROUND_RECTANGLE:I = 0x7

.field protected static final COLLISION_ID_CENTER_BUTTON_LARGE:I = 0x3c

.field protected static final COLLISION_ID_HEADER:I = 0x5

.field protected static final COLLISION_ID_LEVEL_NUMBER:I = 0xa

.field protected static final COLLISION_ID_REWARDS:I = 0xc

.field protected static final COLLISION_ID_SUB_HEADER:I = 0x1

.field protected static final ICON_ANIM:[I

.field protected static final ICON_TEXT:[I


# instance fields
.field protected mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

.field protected mRectangleRewards:Lcom/dchoc/hud/SlotBackground;

.field protected mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

.field protected mXRays:Lcom/dchoc/hud/HUDImage;

.field protected smButtonOk:Lcom/dchoc/hud/HUDButton;

.field protected smForegroundStars:Lcom/dchoc/hud/HUDImage;

.field protected smLevel:Lcom/dchoc/hud/HUDInteger;

.field protected smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

.field protected smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

.field protected smStarsX:I

.field protected smStarsY:I

.field protected smTitleText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x4

    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowLevelUpBase;->ICON_ANIM:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/windows/WindowLevelUpBase;->ICON_TEXT:[I

    return-void

    :array_0
    .array-data 4
        0x1347a
        0x13486
        0x13482
        0x1347e
    .end array-data

    :array_1
    .array-data 4
        0x8b1
        0x684
        0x67f
        0x682
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, p1, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x109a0

    invoke-direct {v0, v1, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smForegroundStars:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowLevelUpBase;->initCollisions()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x1093b

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mXRays:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mXRays:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected createObjects()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mXRays:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRectangleRewards:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smForegroundStars:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method public draw()V
    .locals 3

    iget v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsX:I

    iget v2, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsY:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_0
    return-void
.end method

.method public getOpenSoundEffect()I
    .locals 1

    const v0, 0x7f040024

    return v0
.end method

.method public init(I)V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    invoke-static {p1}, Lcom/dchoc/idead/tuner/Tuner;->getLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDRewardsPanel;->startAddingIcons()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    sget-object v2, Lcom/dchoc/windows/WindowLevelUpBase;->ICON_TEXT:[I

    aget v2, v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxEnergyIncrease()I

    move-result v1

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxEnergyIncrease()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/windows/WindowLevelUp;->ICON_TEXT:[I

    aget v2, v2, v4

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v2, v4, v1}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v1

    if-lez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/windows/WindowLevelUp;->ICON_TEXT:[I

    aget v2, v2, v5

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v2, v5, v1}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v1

    if-lez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowLevelUp;->ICON_TEXT:[I

    aget v1, v1, v6

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v1, v6, v0}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDRewardsPanel;->endAddingIcons()V

    return-void
.end method

.method protected initComponents()V
    .locals 7

    const/16 v6, 0xc

    const/4 v3, 0x5

    const/4 v0, 0x0

    const/4 v5, 0x1

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x7

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v1, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRectangleRewards:Lcom/dchoc/hud/SlotBackground;

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x6d0

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x70

    const/4 v3, 0x4

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x3a98

    const/16 v3, 0x3c

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x36

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v1, Lcom/dchoc/hud/HUDInteger;

    const v2, 0x10964

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smLevel:Lcom/dchoc/hud/HUDInteger;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v4

    invoke-virtual {v2, v3, v1}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    sget-boolean v1, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v1, :cond_0

    const v1, 0x10988

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v0, v5, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsY:I

    sget-object v1, Lcom/dchoc/windows/WindowLevelUpBase;->ICON_ANIM:[I

    array-length v1, v1

    new-array v1, v1, [Lcom/dchoc/spriteobject/SpriteObject;

    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/windows/WindowLevelUpBase;->ICON_ANIM:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowLevelUpBase;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-direct {v0, v2, v1, v3}, Lcom/dchoc/hud/HUDRewardsPanel;-><init>(Lcom/dchoc/spriteobject/CollisionBox;[Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/imagefont/ImageFont;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    return-void
.end method

.method public initialize()V
    .locals 0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowLevelUpBase;->initComponents()V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowLevelUpBase;->createObjects()V

    return-void
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsExplosion:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-static {v2, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-static {v2, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smStarsY:I

    :cond_0
    iget v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->mState:I

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpBase;->smForegroundStars:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->logicUpdate(I)V

    :cond_1
    return-void
.end method

.method protected setState(I)V
    .locals 3

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->setState(I)V

    if-nez p1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    :cond_0
    return-void
.end method
