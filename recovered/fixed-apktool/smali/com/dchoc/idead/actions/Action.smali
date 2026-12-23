.class public Lcom/dchoc/idead/actions/Action;
.super Ljava/lang/Object;


# static fields
.field public static final COST_TYPE_ENERGY:I = 0x1

.field public static final COST_TYPE_NEIGHBOR_ACTION:I = 0x2

.field public static final COST_TYPE_NONE:I = 0x0

.field public static final TYPE_ATTACK:I = 0x2

.field public static final TYPE_CONSTRUCT:I = 0x3

.field public static final TYPE_FARMING:I = 0x5

.field public static final TYPE_LOOT:I = 0x4

.field public static final TYPE_MOVE:I = 0x1

.field public static final TYPE_NONE:I


# instance fields
.field private actionDesc:Ljava/lang/String;

.field protected mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

.field protected mClickCount:I

.field protected mElapsedTime:I

.field private mEvent:Lcom/dchoc/idead/tracking/ActionEvent;

.field protected mHealth:I

.field protected mHired:Z

.field protected mPrepared:Z

.field protected mScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field protected mStarted:Z

.field protected mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

.field protected mType:I


# direct methods
.method protected constructor <init>(I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/idead/actions/Action;->actionDesc:Ljava/lang/String;

    iput p1, p0, Lcom/dchoc/idead/actions/Action;->mType:I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    new-instance v0, Lcom/dchoc/idead/tracking/ActionEvent;

    iget v1, p0, Lcom/dchoc/idead/actions/Action;->mType:I

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/ActionEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/actions/Action;->mEvent:Lcom/dchoc/idead/tracking/ActionEvent;

    return-void
.end method


# virtual methods
.method protected addFloater(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v1, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getScreenX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getScreenY()F

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addFloater(Ljava/lang/String;FF)V

    return-void
.end method

.method protected addReward(FFLcom/dchoc/idead/items/Item;)V
    .locals 2

    if-nez p3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addCoins(FFI)V

    :cond_2
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardXp()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardXp()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addXp(FFI)V

    :cond_3
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardFood()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardFood()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addFood(FFI)V

    :cond_4
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardStone()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardStone()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addStone(FFI)V

    :cond_5
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addEnergy(FFI)V

    goto :goto_0
.end method

.method public cancel()V
    .locals 0

    return-void
.end method

.method protected closeTooltip()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->close()V

    :cond_1
    return-void
.end method

.method protected consumeCost(I)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v4

    if-lt v4, p1, :cond_2

    invoke-virtual {v3, p1}, Lcom/dchoc/idead/player/NeighborProfile;->decreaseActionsLeft(I)V

    :goto_1
    iget v1, p0, Lcom/dchoc/idead/actions/Action;->mType:I

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/idead/actions/Action;->mType:I

    if-eq v1, v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/actions/Action;->mEvent:Lcom/dchoc/idead/tracking/ActionEvent;

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->trackAction(Z)V

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dchoc/idead/actions/Action;->actionDesc:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    const-string v2, "Spend Energy"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Energy"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Spend Energy"

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    const/16 v0, 0x6b2

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    move v0, v1

    goto/16 :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v3

    if-lt v3, p1, :cond_4

    invoke-static {p1}, Lcom/dchoc/idead/player/PlayerProfile;->removeEnergy(I)V

    goto/16 :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    move v0, v1

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Neighbor Id - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " : Action - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dchoc/idead/actions/Action;->actionDesc:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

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

    invoke-virtual {v2, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Help Neighbor AllJoyn"

    invoke-static {v1, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Help Neighbor AllJoyn"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "90"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Recipient PUid"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Help Neighbor AllJoyn"

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_6
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Neighbor Id - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " : Action - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dchoc/idead/actions/Action;->actionDesc:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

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

    invoke-virtual {v2, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Help Neighbor"

    invoke-static {v1, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Help Neighbor"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "90"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Recipient PUid"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Help Neighbor"

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0
.end method

.method public getActor()Lcom/dchoc/idead/characters/CharacterObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    return-object v0
.end method

.method public getClickCount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    return v0
.end method

.method public getEvent()Lcom/dchoc/idead/tracking/ActionEvent;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mEvent:Lcom/dchoc/idead/tracking/ActionEvent;

    return-object v0
.end method

.method public getHealth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/Action;->mHealth:I

    return v0
.end method

.method public getTarget()Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    return-object v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/Action;->mType:I

    return v0
.end method

.method protected hasMoreActions(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    return v0
.end method

.method public init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/dchoc/idead/actions/Action;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iput-object p2, p0, Lcom/dchoc/idead/actions/Action;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    iput v1, p0, Lcom/dchoc/idead/actions/Action;->mElapsedTime:I

    iput-boolean v1, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/actions/Action;->mPrepared:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    iput v1, p0, Lcom/dchoc/idead/actions/Action;->mHealth:I

    iput-boolean v1, p0, Lcom/dchoc/idead/actions/Action;->mHired:Z

    return-void
.end method

.method public isCancelable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isCompleted()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isHired()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mHired:Z

    return v0
.end method

.method public isStarted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    return v0
.end method

.method public logicUpdate(I)I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/actions/Action;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/actions/Action;->mElapsedTime:I

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public prepare()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mPrepared:Z

    return-void
.end method

.method public setClickCount(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    return-void
.end method

.method protected setFlurryParam(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/actions/Action;->actionDesc:Ljava/lang/String;

    return-void
.end method

.method public setHealth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/actions/Action;->mHealth:I

    return-void
.end method

.method public setHired(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/actions/Action;->mHired:Z

    return-void
.end method

.method public setStarted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    return-void
.end method

.method public start()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    iget v0, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    return-void
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/actions/Action;->mStarted:Z

    iput v0, p0, Lcom/dchoc/idead/actions/Action;->mClickCount:I

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/actions/Action;->addFloater(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/Action;->closeTooltip()V

    return-void
.end method
