.class public final Lcom/dchoc/windows/WindowDailyBonus;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final COLLISION_ID_COLLECT_BUTTON:I = 0x6

.field private static final COLLISION_ID_HEADER:I = 0x5

.field private static final COLLISION_ID_REWARD_AMOUNT:I = 0x4

.field private static final COLLISION_ID_REWARD_BACKGROUND:I = 0x7

.field private static final COLLISION_ID_REWARD_ICON:I = 0x2

.field private static final COLLISION_ID_SUB_HEADER:I = 0x1

.field private static final COLLISION_ID_TODAY_YOU_WON:I = 0x3


# instance fields
.field private mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mCollectButton:Lcom/dchoc/hud/HUDButton;

.field private mDescriptionTextLeft:Lcom/dchoc/hud/HUDAutoTextField;

.field private mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

.field private mProgress:I

.field private mRaysOfLight:Lcom/dchoc/hud/HUDImage;

.field private mRewardBG:Lcom/dchoc/hud/RoundRectangle;

.field private mRewardIcon:Lcom/dchoc/hud/HUDImage;

.field private mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

.field private mTitleText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v2, 0x5

    const/4 v5, 0x4

    const/4 v1, 0x0

    const/4 v4, 0x3

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    iput v1, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10994

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowDailyBonus;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardBG:Lcom/dchoc/hud/RoundRectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardBG:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x24

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x2b

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextLeft:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextLeft:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextLeft:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x3e

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x2329

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mCollectButton:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mCollectButton:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x1093b

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRaysOfLight:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRaysOfLight:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/windows/WindowDailyBonus;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 2

    iget v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    goto :goto_0
.end method

.method public giveRewards()V
    .locals 8

    const/16 v7, 0x6b

    const/16 v6, 0x9

    const/4 v5, 0x7

    iget v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    if-ltz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getDailyRewards()Lcom/dchoc/idead/player/DailyRewards;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v1

    const/4 v2, -0x1

    iget v3, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v5, :cond_2

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Daily Rewards - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Cash"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Cash"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    :goto_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v5, :cond_4

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_4

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Cash"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_1
    :goto_1
    return-void

    :cond_2
    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v6, :cond_3

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Daily Rewards - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Coins"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Coins"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_0

    :cond_3
    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v7, :cond_0

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Daily Rewards - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Energy"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Energy"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_0

    :cond_4
    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v6, :cond_5

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_5

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_5
    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v2

    if-ne v2, v7, :cond_1

    iget v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    if-lez v2, :cond_1

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Energy"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Earn Energy"

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRaysOfLight:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->logicUpdate(I)V

    :cond_0
    return-void
.end method

.method public setProgress(I)V
    .locals 12

    const/4 v11, 0x5

    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v1, 0x0

    iput p1, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    new-array v0, v11, [Lcom/dchoc/hud/HUDDailyRewardPanel;

    iput-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getDailyRewards()Lcom/dchoc/idead/player/DailyRewards;

    move-result-object v2

    move v0, v1

    :goto_0
    if-ge v0, v11, :cond_0

    iget-object v3, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    new-instance v4, Lcom/dchoc/hud/HUDDailyRewardPanel;

    iget-object v5, p0, Lcom/dchoc/windows/WindowDailyBonus;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    iget v6, p0, Lcom/dchoc/windows/WindowDailyBonus;->mProgress:I

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v7

    invoke-direct {v4, v5, v0, v6, v7}, Lcom/dchoc/hud/HUDDailyRewardPanel;-><init>(Lcom/dchoc/spriteobject/SpriteObject;III)V

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2, p1}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    invoke-virtual {v2, p1}, Lcom/dchoc/idead/player/DailyRewards;->getRewardType(I)I

    move-result v0

    invoke-virtual {v2, p1}, Lcom/dchoc/idead/player/DailyRewards;->getRewardAmount(I)I

    move-result v2

    invoke-static {v0, v2}, Lcom/dchoc/idead/player/PlayerProfile;->getRewardIcon(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v8}, Lcom/dchoc/windows/WindowDailyBonus;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v2, v0, v3, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v9}, Lcom/dchoc/hud/HUDImage;->setCenterType(B)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRaysOfLight:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextTop:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mDescriptionTextLeft:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mCollectButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    aget-object v2, v2, v10

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    aget-object v2, v2, v9

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    aget-object v2, v2, v8

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowDailyBonus;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowDailyBonus;->mRewardPanels:[Lcom/dchoc/hud/HUDDailyRewardPanel;

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method
