.class public Lcom/dchoc/idead/actions/FarmingAction;
.super Lcom/dchoc/idead/actions/Action;


# static fields
.field public static final STATE_COMPLETED:I = 0x2

.field public static final STATE_HARVEST:I = 0x0

.field public static final STATE_HARVESTED:I = 0x1


# instance fields
.field private mCrop:Lcom/dchoc/idead/objects/FarmingObject;

.field private mState:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/idead/actions/Action;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected addReward(FFLcom/dchoc/idead/items/Item;)V
    .locals 5

    if-nez p3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move-object v0, p3

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardCoins()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardCoins()I

    move-result v2

    invoke-virtual {v1, p1, p2, v2}, Lcom/dchoc/idead/objects/LootRewardManager;->addCoins(FFI)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Harvest Crop - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardCoins()I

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

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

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

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardXp()I

    move-result v1

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardXp()I

    move-result v2

    invoke-virtual {v1, p1, p2, v2}, Lcom/dchoc/idead/objects/LootRewardManager;->addXp(FFI)V

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardFood()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getNeighborRewardFood()I

    move-result v0

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->addFood(FFI)V

    goto/16 :goto_0

    :cond_4
    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/actions/Action;->addReward(FFLcom/dchoc/idead/items/Item;)V

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardCoins()I

    move-result v1

    if-lez v1, :cond_5

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Harvest Crop - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardCoins()I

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

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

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

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardEnergy()I

    move-result v1

    if-lez v1, :cond_6

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Harvest Crop - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardEnergy()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Energy"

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

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardEnergy()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    const-string v4, "Earn Energy"

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_6
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardItemType()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardItem()I

    move-result v0

    invoke-static {v1, v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByMission()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->addItem(FFLcom/dchoc/idead/items/CollectibleItem;)V

    goto/16 :goto_0
.end method

.method public cancel()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/FarmingAction;->closeTooltip()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setHighlighted(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->stop()V

    :cond_0
    return-void
.end method

.method public changeState(I)V
    .locals 6

    const/4 v5, 0x1

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    iput p1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mState:I

    return-void

    :pswitch_0
    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/FarmingObject;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/objects/FarmingObject;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->turnTo(FF)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v1

    const/16 v2, 0x792

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getMaxAge()I

    move-result v0

    if-ltz v0, :cond_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->dig()V

    goto :goto_0

    :pswitch_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v1, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_2
    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/idead/objects/FarmingObject;->setRevived(Z)V

    const/16 v2, 0x8f3

    const/16 v3, 0x50

    invoke-static {v2, v3, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :goto_1
    if-eqz v1, :cond_3

    invoke-static {v0, v4}, Lcom/dchoc/idead/player/PlayerProfile;->addNeighbrAction(Lcom/dchoc/idead/items/Item;I)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->getScreenX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/FarmingObject;->getScreenY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/actions/FarmingAction;->addReward(FFLcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/FarmingAction;->updateCounters()V

    goto :goto_0

    :cond_4
    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/FarmingObject;->harvest()V

    goto :goto_1

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->hasMoreActions(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/objects/FarmingObject;->setHighlighted(Z)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/actions/Action;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    check-cast p2, Lcom/dchoc/idead/objects/FarmingObject;

    iput-object p2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    return-void
.end method

.method public isCompleted()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->logicUpdate(I)I

    iget v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->changeState(I)V

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->changeState(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public prepare()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->prepare()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setHighlighted(Z)V

    return-void
.end method

.method public start()V
    .locals 4

    const/16 v2, 0x6af

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->start()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->stop(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isAlerted()Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x6ae

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/FarmingAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v0

    const/16 v1, 0x19

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/FarmingObject;->getID()I

    move-result v2

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const-string v0, "Harvest Crop"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->setFlurryParam(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->consumeCost(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->changeState(I)V

    goto :goto_0
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/FarmingAction;->changeState(I)V

    return-void
.end method

.method protected updateCounters()V
    .locals 9

    const/16 v8, 0x9c2

    const/16 v7, 0x786

    const/16 v6, 0x50

    const/16 v4, 0x9cb

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/actions/FarmingAction;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getID()I

    move-result v2

    invoke-static {v4, v7, v2, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v2

    invoke-static {v4, v7, v2, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-static {v4, v7, v6, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v2

    if-eq v2, v7, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getID()I

    move-result v3

    invoke-static {v4, v2, v3, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    invoke-static {v4, v2, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    invoke-static {v4, v0, v6, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getID()I

    move-result v2

    invoke-static {v8, v2, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v2

    invoke-static {v8, v2, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {v8, v6, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-object v2, p0, Lcom/dchoc/idead/actions/FarmingAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_0

    const/16 v2, 0xa01

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getID()I

    move-result v4

    invoke-static {v2, v3, v4, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v2, 0xa01

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v0

    invoke-static {v2, v3, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v0, 0xa01

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v1

    invoke-static {v0, v1, v6, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    goto :goto_0
.end method
