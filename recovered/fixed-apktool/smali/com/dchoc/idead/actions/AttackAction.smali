.class public Lcom/dchoc/idead/actions/AttackAction;
.super Lcom/dchoc/idead/actions/Action;


# static fields
.field public static final STATE_ATTACK:I = 0x1

.field public static final STATE_ATTACKED:I = 0x3

.field public static final STATE_ATTACKING:I = 0x0

.field public static final STATE_COMPLETED:I = 0x6

.field public static final STATE_COUNTER_ATTACK:I = 0x4

.field public static final STATE_COUNTER_ATTACKED:I = 0x5

.field public static final STATE_FINISH_ATTACK:I = 0x2


# instance fields
.field private mDamage:I

.field private mState:I

.field private mWeapon:Lcom/dchoc/idead/items/WeaponItem;

.field private mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/actions/Action;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected addReward(FFLcom/dchoc/idead/items/Item;)V
    .locals 5

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getXpMultiplier()I

    move-result v1

    if-le v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getXpMultiplier()I

    move-result v0

    :cond_0
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

    move-result v2

    invoke-virtual {v1, p1, p2, v2}, Lcom/dchoc/idead/objects/LootRewardManager;->addCoins(FFI)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Kill Zombie - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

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

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardCoins()I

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

    :cond_1
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardXp()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardXp()I

    move-result v2

    mul-int/2addr v0, v2

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->addXp(FFI)V

    :cond_2
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v0

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getRewardEnergy()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->addEnergy(FFI)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Kill Zombie - "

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
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByMission()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_4

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->addItem(FFLcom/dchoc/idead/items/CollectibleItem;)V

    :cond_4
    return-void
.end method

.method public cancel()V
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/AttackAction;->closeTooltip()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHighlighted(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFreezed(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->stop()V

    :cond_0
    return-void
.end method

.method public changeState(I)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    iput p1, p0, Lcom/dchoc/idead/actions/AttackAction;->mState:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->turnTo(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->attack(Lcom/dchoc/idead/items/WeaponItem;)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHighlighted(Z)V

    goto :goto_0

    :pswitch_2
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isKilledOnlyCraftable()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isKilledOnlyCraftable()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->isCrafted()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    iget v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->removeHealth(I)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->updateHealthBarAtActionStart(Lcom/dchoc/idead/isometric/IsometricObject;)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->hit(Lcom/dchoc/idead/items/WeaponItem;)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->playDyingSound()V

    :cond_2
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->getScreenX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->getScreenY()F

    move-result v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/dchoc/idead/actions/AttackAction;->addReward(FFLcom/dchoc/idead/items/Item;)V

    :cond_3
    :goto_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-eqz v1, :cond_4

    iget v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addNeighbrAction(Lcom/dchoc/idead/items/Item;I)V

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->useWeapon(Lcom/dchoc/idead/items/WeaponItem;)Z

    move-result v0

    if-nez v0, :cond_5

    const/16 v0, 0xb7

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->stop(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_5
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/AttackAction;->updateCounters()V

    goto/16 :goto_0

    :cond_6
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isKilledOnlyCraftable()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->isCrafted()Z

    move-result v1

    if-nez v1, :cond_3

    const/16 v1, 0x6ad

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/actions/AttackAction;->addFloater(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setAlerted(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    goto/16 :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->hit()V

    goto/16 :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFreezed(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHighlighted(Z)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->alert()V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public consumeCost(I)Z
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->isUsable()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->stop(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/actions/AttackAction;->getEvent()Lcom/dchoc/idead/tracking/ActionEvent;

    move-result-object v0

    const/16 v1, 0x15

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParams(III)V

    const-string v0, "Attack Zombie"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->setFlurryParam(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->consumeCost(I)Z

    move-result v0

    goto :goto_0
.end method

.method public getDamage()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    return v0
.end method

.method public getWeapon()Lcom/dchoc/idead/items/WeaponItem;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    return-object v0
.end method

.method public init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 6

    const/4 v5, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/actions/Action;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    move-object v0, p2

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    iput-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->hasSpecialDamages()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getSpecialDamages()[[I

    move-result-object v2

    move v0, v1

    :goto_1
    array-length v3, v2

    if-ge v0, v3, :cond_0

    invoke-virtual {p2}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    aget-object v4, v2, v0

    aget v4, v4, v1

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v3

    if-ne v4, v3, :cond_2

    aget-object v0, v2, v0

    aget v0, v0, v5

    iput v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    :cond_0
    :goto_2
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    iput-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    iput v5, p0, Lcom/dchoc/idead/actions/AttackAction;->mDamage:I

    goto :goto_2
.end method

.method public isCompleted()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mState:I

    const/4 v1, 0x6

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

    const/4 v3, 0x6

    const/4 v2, 0x1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->logicUpdate(I)I

    iget v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    :cond_1
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-static {v0, v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->calculateDistance(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)I

    move-result v0

    if-gt v0, v2, :cond_2

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public prepare()V
    .locals 2

    const/4 v1, 0x1

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->prepare()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFreezed(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHighlighted(Z)V

    return-void
.end method

.method public start()V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->start()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCollectingRewards()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x6af

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->stop(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    invoke-virtual {p0, v1}, Lcom/dchoc/idead/actions/AttackAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-nez v0, :cond_4

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/actions/AttackAction;->stop(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->consumeCost(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    goto :goto_0
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/actions/Action;->stop(Ljava/lang/String;)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/actions/AttackAction;->changeState(I)V

    return-void
.end method

.method protected updateCounters()V
    .locals 11

    const/16 v10, 0xa21

    const/16 v9, 0x76

    const/16 v8, 0x50

    const/16 v7, 0x4e

    const/4 v6, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mHired:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v1

    invoke-static {v7, v9, v1, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v0

    invoke-static {v7, v9, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-static {v7, v9, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mZombie:Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v3

    const/16 v4, 0x786

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v4, 0x786

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v4, 0x786

    invoke-static {v10, v4, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    const/16 v5, 0x786

    if-eq v4, v5, :cond_2

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v5

    invoke-static {v10, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    invoke-static {v10, v3, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_2
    iget-object v3, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/WeaponItem;->isCrafted()Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v3, 0xa62

    iget-object v4, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v5

    invoke-static {v3, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v3, 0xa62

    iget-object v4, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v4

    invoke-static {v3, v4, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v3, 0xa62

    iget-object v4, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/WeaponItem;->getSubType()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v5

    invoke-static {v3, v4, v5, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v3, 0xa62

    iget-object v4, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/WeaponItem;->getSubType()I

    move-result v4

    invoke-static {v3, v4, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_3
    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v2

    if-nez v2, :cond_0

    :cond_4
    const/16 v2, 0x5f

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x5f

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v3

    invoke-static {v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x5f

    invoke-static {v2, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-boolean v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mHired:Z

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    invoke-static {v7, v9, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v2

    invoke-static {v7, v9, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-static {v7, v9, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_5
    iget-object v2, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_6

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v3

    invoke-static {v7, v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v3

    invoke-static {v7, v2, v3, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v1

    invoke-static {v7, v1, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    :cond_6
    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->isNeighbor()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    invoke-static {v7, v1, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v2

    invoke-static {v7, v1, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v1

    invoke-static {v7, v1, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getSubType()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    invoke-static {v7, v1, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->getSubType()I

    move-result v1

    invoke-static {v7, v1, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/actions/AttackAction;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->isCrafted()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa65

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    invoke-static {v7, v1, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v1, 0xa65

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v0

    invoke-static {v7, v1, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    const/16 v0, 0xa65

    invoke-static {v7, v0, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x9b9

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    invoke-static {v1, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v1, 0x9b9

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getSubType()I

    move-result v0

    invoke-static {v1, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x9b9

    invoke-static {v0, v8, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto/16 :goto_0
.end method
