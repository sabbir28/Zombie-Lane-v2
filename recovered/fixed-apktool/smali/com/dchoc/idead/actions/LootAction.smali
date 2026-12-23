.class public Lcom/dchoc/idead/actions/LootAction;
.super Lcom/dchoc/idead/actions/Action;


# static fields
.field public static final STATE_COMPLETED:I = 0x2

.field public static final STATE_LOOT:I = 0x0

.field public static final STATE_LOOTED:I = 0x1


# instance fields
.field private mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

.field private mState:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/idead/actions/Action;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected addReward(FFLcom/dchoc/idead/items/Item;)V
    .locals 4

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/actions/Action;->addReward(FFLcom/dchoc/idead/items/Item;)V

    if-nez p3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v0

    if-lez v0, :cond_2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Clear Object - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Coins"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Earn Coins"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_2
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v0

    if-lez v0, :cond_3

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Clear Object - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Energy"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Earn Energy"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Energy"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Earn Energy"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByMission()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->addItem(FFLcom/dchoc/idead/items/CollectibleItem;)V

    goto/16 :goto_0
.end method

.method public cancel()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/LootAction;->closeTooltip()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->setHighlighted(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/LootAction;->mStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->stop()V

    :cond_0
    return-void
.end method

.method public changeState(I)V
    .locals 6

    const/4 v5, 0x5

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    iput p1, p0, Lcom/dchoc/idead/actions/LootAction;->mState:I

    return-void

    :pswitch_0
    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v3}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->turnTo(FF)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v1

    if-ne v1, v5, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->repair()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/objects/FenceObject;->fix(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v1

    const/16 v2, 0x7c6

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    const/16 v1, 0x31

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->dig()V

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v1

    if-ne v1, v5, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1, v4}, Lcom/dchoc/idead/objects/ObjectWithHealth;->increaseHealth(I)V

    :goto_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0, v4}, Lcom/dchoc/idead/player/PlayerProfile;->addNeighbrAction(Lcom/dchoc/idead/items/Item;I)V

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/LootAction;->updateCounters()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getScreenX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getScreenY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/actions/LootAction;->addReward(FFLcom/dchoc/idead/items/Item;)V

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v1, v4}, Lcom/dchoc/idead/objects/ObjectWithHealth;->reduceHealth(I)V

    goto :goto_1

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->hasMoreActions(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->setHighlighted(Z)V

    goto/16 :goto_0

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

    check-cast p2, Lcom/dchoc/idead/objects/ObjectWithHealth;

    iput-object p2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    return-void
.end method

.method public isCompleted()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/actions/LootAction;->mState:I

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

    iget v0, p0, Lcom/dchoc/idead/actions/LootAction;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->changeState(I)V

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->changeState(I)V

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

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ObjectWithHealth;->setHighlighted(Z)V

    return-void
.end method

.method public start()V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x5

    const/4 v3, -0x1

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->start()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v1

    if-ne v1, v5, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v1

    const/16 v2, 0x31

    if-eq v1, v2, :cond_3

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v1

    if-ne v1, v4, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    const/16 v1, 0x7c6

    if-eq v0, v1, :cond_3

    :cond_1
    const/16 v0, 0x6af

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->stop(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->isAlive()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    invoke-virtual {p0, v6}, Lcom/dchoc/idead/actions/LootAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->isAlerted()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x6ae

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v0

    if-ne v0, v4, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->hasMaxHealth()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0, v6}, Lcom/dchoc/idead/actions/LootAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v0

    if-ne v0, v4, :cond_9

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/LootAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v0

    const/16 v1, 0x17

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const-string v0, "Repair Fence"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->setFlurryParam(Ljava/lang/String;)V

    :cond_8
    :goto_1
    invoke-virtual {p0, v5}, Lcom/dchoc/idead/actions/LootAction;->consumeCost(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->changeState(I)V

    goto :goto_0

    :cond_9
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/LootAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v0

    const/16 v1, 0x19

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const-string v0, "Build Object"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->setFlurryParam(Ljava/lang/String;)V

    goto :goto_1

    :cond_a
    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/LootAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v0

    const/16 v1, 0x18

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const-string v0, "Clear Object"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->setFlurryParam(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/LootAction;->changeState(I)V

    return-void
.end method

.method protected updateCounters()V
    .locals 11

    const/16 v10, 0xa25

    const/16 v9, 0x9d1

    const/16 v8, 0x786

    const/16 v7, 0x50

    const/4 v6, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v4}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v4

    invoke-static {v10, v8, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v4

    invoke-static {v10, v8, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-static {v10, v8, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    if-eq v4, v8, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    invoke-static {v10, v3, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_0
    :goto_0
    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mLoot:Lcom/dchoc/idead/objects/ObjectWithHealth;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ObjectWithHealth;->getType()I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_4

    const/16 v2, 0x9bf

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x9bf

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x9bf

    invoke-static {v2, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_2

    const/16 v2, 0x9e5

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v4

    invoke-static {v2, v3, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v2, 0x9e5

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    invoke-static {v2, v3, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v0, 0x9e5

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v1

    invoke-static {v0, v1, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_2
    :goto_1
    return-void

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v4

    invoke-static {v9, v8, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v4

    invoke-static {v9, v8, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-static {v9, v8, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    if-eq v4, v8, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v5

    invoke-static {v9, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v5

    invoke-static {v9, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    invoke-static {v9, v3, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    goto/16 :goto_0

    :cond_4
    const/16 v2, 0x70

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x70

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x70

    invoke-static {v2, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-object v2, p0, Lcom/dchoc/idead/actions/LootAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_2

    const/16 v2, 0x9f9

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getID()I

    move-result v4

    invoke-static {v2, v3, v4, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v2, 0x9f9

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v0

    invoke-static {v2, v3, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v0, 0x9f9

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v1

    invoke-static {v0, v1, v7, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    goto/16 :goto_1
.end method
