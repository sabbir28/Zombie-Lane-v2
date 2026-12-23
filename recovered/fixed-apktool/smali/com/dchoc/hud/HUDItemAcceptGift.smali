.class public Lcom/dchoc/hud/HUDItemAcceptGift;
.super Lcom/dchoc/hud/HUDItemMailbox;


# instance fields
.field private mGift:Lcom/dchoc/idead/player/NeighborGift;

.field private mHireReward:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDItemMailbox;-><init>(B)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mHireReward:Z

    return-void
.end method

.method private addGift()V
    .locals 8

    const/16 v7, 0x6b

    const/16 v6, 0x9

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v4

    mul-int/2addr v3, v4

    invoke-static {v1, v2, v3}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v3

    mul-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v5, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Accept Gift - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v3

    mul-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v5, :cond_5

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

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

    :cond_1
    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v0

    invoke-static {v1, v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    aput v0, v1, v2

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    const/16 v2, 0x32

    const/16 v3, 0x9a6

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v1, v4}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    :cond_2
    return-void

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v6, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Accept Gift - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v7, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Accept Gift - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v6, :cond_6

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    goto/16 :goto_1

    :cond_6
    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v3

    if-ne v3, v7, :cond_1

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Energy"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    goto/16 :goto_1
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const/4 v1, 0x1

    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mHireReward:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborGift;->accept(Z)V

    goto :goto_0
.end method

.method public getGift()Lcom/dchoc/idead/player/NeighborGift;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 3

    const/4 v1, 0x1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDItemMailbox;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->isAccepting()Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v1

    :goto_1
    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemAcceptGift;->isAccepted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->isAccepted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItemAcceptGift;->addGift()V

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDItemAcceptGift;->setAccepted(Z)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setGift(Lcom/dchoc/idead/player/NeighborGift;)V
    .locals 8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v0

    const/16 v1, 0x80f

    if-ne v0, v1, :cond_2

    move v0, v4

    :goto_1
    iput-boolean v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mHireReward:Z

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x71f

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    const/16 v7, 0x9d2

    if-ne v3, v7, :cond_3

    move v3, v4

    :goto_2
    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getFacebookID()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    :goto_3
    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/hud/HUDItemAcceptGift;->setValues(Ljava/lang/String;IZZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mHireReward:Z

    if-eqz v0, :cond_5

    const/16 v0, 0x899

    move v1, v0

    :goto_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_5
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemAcceptGift;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v3, 0x3

    const/4 v4, -0x1

    invoke-virtual {v2, v1, v3, v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    goto :goto_0

    :cond_2
    move v0, v5

    goto :goto_1

    :cond_3
    move v3, v5

    goto :goto_2

    :cond_4
    move v4, v5

    goto :goto_3

    :cond_5
    const/16 v0, 0x6fe

    move v1, v0

    goto :goto_4

    :cond_6
    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v2

    mul-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method
