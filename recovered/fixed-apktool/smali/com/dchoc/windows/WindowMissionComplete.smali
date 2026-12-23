.class public final Lcom/dchoc/windows/WindowMissionComplete;
.super Lcom/dchoc/windows/Window;


# static fields
.field protected static final COLLISION_DELIMETER:I = 0xd

.field protected static final COLLISION_ID_BACKGROUND_RECTANGLE:I = 0x7

.field protected static final COLLISION_ID_BUTTON:I = 0x6

.field protected static final COLLISION_ID_HEADER:I = 0x5

.field protected static final COLLISION_ID_MISSION_NAME:I = 0x1

.field protected static final COLLISION_ID_REWARDS:I = 0xc

.field protected static final COLLISION_ID_REWARDS_TEXT:I = 0x2


# instance fields
.field private mButtonOk:Lcom/dchoc/hud/HUDButton;

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mMissionName:Lcom/dchoc/hud/HUDAutoTextField;

.field private mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

.field private mRectangleDelimeter:Lcom/dchoc/hud/Rectangle;

.field private mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

.field private mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mXRays:Lcom/dchoc/hud/HUDImage;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v2, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10947

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMissionComplete;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v4}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x7d

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMissionName:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x70

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x1039d

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v4

    aget-object v1, v0, v4

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    const v1, 0x103b2

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v3

    aget-object v1, v0, v3

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    new-instance v1, Lcom/dchoc/hud/HUDRewardsPanel;

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lcom/dchoc/hud/HUDRewardsPanel;-><init>(Lcom/dchoc/spriteobject/CollisionBox;[Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/imagefont/ImageFont;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36b0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMissionComplete;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x1093b

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mXRays:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mXRays:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/windows/WindowMissionComplete;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_0
    new-instance v0, Lcom/dchoc/hud/Rectangle;

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowMissionComplete;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    const v2, 0xbdaa74

    invoke-direct {v0, v1, p0, v2}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRectangleDelimeter:Lcom/dchoc/hud/Rectangle;

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mXRays:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMissionName:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRectangleDelimeter:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public getOpenSoundEffect()I
    .locals 1

    const v0, 0x7f040022

    return v0
.end method

.method public setMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 5

    const/4 v4, 0x1

    iput-object p1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMissionName:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMissionName:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDRewardsPanel;->startAddingIcons()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getRewardCoins()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v3}, Lcom/dchoc/idead/missions/Mission;->getRewardCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x682

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getRewardXp()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowMissionComplete;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getRewardXp()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x683

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionComplete;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDRewardsPanel;->endAddingIcons()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    return-void
.end method
