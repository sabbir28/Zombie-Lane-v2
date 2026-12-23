.class public Lcom/dchoc/idead/actions/ConstructAction;
.super Lcom/dchoc/idead/actions/Action;


# static fields
.field public static final STATE_COMPLETED:I = 0x2

.field public static final STATE_CONSTRUCT:I = 0x0

.field public static final STATE_CONSTRUCTED:I = 0x1


# instance fields
.field private mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

.field private mState:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/idead/actions/Action;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected addReward(FFLcom/dchoc/idead/items/Item;)V
    .locals 2

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x93

    if-eq v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    check-cast p3, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {p3}, Lcom/dchoc/idead/items/ConstructionItem;->getClickRewardXp()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/ConstructionItem;->getClickRewardXp()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addXp(FFI)V

    goto :goto_0
.end method

.method public cancel()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/ConstructAction;->closeTooltip()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->setHighlighted(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->stop()V

    :cond_0
    return-void
.end method

.method public changeState(I)V
    .locals 3

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    iput p1, p0, Lcom/dchoc/idead/actions/ConstructAction;->mState:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ConstructionObject;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ConstructionObject;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->turnTo(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->repair()V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->hasMoreActions(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->setHighlighted(Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public consumeCost(I)Z
    .locals 5

    const v4, 0x7f04002b

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getStone()I

    move-result v3

    if-le v2, v3, :cond_1

    const/16 v0, 0x6a9

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    move v0, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v3

    if-le v2, v3, :cond_2

    const/16 v0, 0x6aa

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    move v0, v1

    goto :goto_0

    :cond_2
    const-string v2, "Build Object"

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/actions/ConstructAction;->setFlurryParam(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->consumeCost(I)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->removeStone(I)V

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Build Object - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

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

    const-string v2, "Spend Coins"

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

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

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

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_4
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/ConstructAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v1

    const/16 v2, 0x19

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getID()I

    move-result v0

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v0, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const/4 v0, 0x1

    goto/16 :goto_0

    :cond_5
    move v0, v1

    goto/16 :goto_0
.end method

.method public init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/actions/Action;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    check-cast p2, Lcom/dchoc/idead/objects/ConstructionObject;

    iput-object p2, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    return-void
.end method

.method public isCompleted()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mState:I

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
    .locals 4

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->logicUpdate(I)I

    iget v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    return v3

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/actions/ConstructAction;->changeState(I)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->increaseClicks(I)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->hasMoreActions(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/objects/ConstructionObject;->setHighlighted(Z)V

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/ConstructAction;->updateCounters()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ConstructionObject;->getScreenY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/actions/ConstructAction;->addReward(FFLcom/dchoc/idead/items/Item;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->changeState(I)V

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

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->setHighlighted(Z)V

    return-void
.end method

.method public start()V
    .locals 4

    const/4 v3, 0x1

    const/16 v2, 0x6af

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->start()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v0

    if-lt v0, v3, :cond_3

    :cond_2
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isLockedByLevel()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isLockedByMission()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->isAlerted()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x6ae

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/actions/ConstructAction;->consumeCost(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->changeState(I)V

    goto :goto_0
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/ConstructAction;->changeState(I)V

    return-void
.end method

.method protected updateCounters()V
    .locals 3

    const/16 v2, 0x9bd

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/ConstructAction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getID()I

    move-result v0

    invoke-static {v2, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v2, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto :goto_0
.end method
