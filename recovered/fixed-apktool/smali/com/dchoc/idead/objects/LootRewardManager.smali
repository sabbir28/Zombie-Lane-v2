.class public Lcom/dchoc/idead/objects/LootRewardManager;
.super Ljava/lang/Object;


# static fields
.field public static final ANIMATION_BOUNDS:I = 0x5

.field public static final ANIMATION_COINS:I = 0x0

.field public static final ANIMATION_ENERGY:I = 0x4

.field public static final ANIMATION_FOOD:I = 0x2

.field public static final ANIMATION_STONE:I = 0x3

.field public static final ANIMATION_XP:I = 0x1

.field public static final INITIAL_LOOT_REWARDS_CAPACITY:I = 0x20

.field public static final INITIAL_LOOT_REWARD_POOL_CAPACITY:I = 0x20

.field public static final LOOT_REWARD_IDS:[I

.field public static final STATE_ACTIVE:I = 0x1

.field public static final STATE_INACTIVE:I

.field private static mState:I


# instance fields
.field private mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

.field private mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

.field private mHighlightLootRewards:Ljava/util/Vector;

.field private mLootRewardPool:Lcom/dchoc/collection/ObjectPool;

.field private mLootRewards:Ljava/util/Vector;

.field private mOffsetBounds:Lcom/dchoc/math/Rect2;

.field private mScene:Lcom/dchoc/idead/isometric/IsometricScene;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/objects/LootRewardManager;->LOOT_REWARD_IDS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x1039d
        0x103b2
        0x103ab
        0x1038d
        0x103a4
        0x103d4
    .end array-data
.end method

.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 8

    const/high16 v7, 0x43200000    # 160.0f

    const/high16 v6, 0x42a00000    # 80.0f

    const/high16 v5, -0x3d600000    # -80.0f

    const/high16 v4, -0x3de00000    # -40.0f

    const/16 v3, 0x20

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    new-instance v0, Lcom/dchoc/collection/ObjectPool;

    invoke-direct {v0, v3}, Lcom/dchoc/collection/ObjectPool;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewardPool:Lcom/dchoc/collection/ObjectPool;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewardPool:Lcom/dchoc/collection/ObjectPool;

    new-instance v2, Lcom/dchoc/idead/objects/LootReward;

    invoke-direct {v2, p1}, Lcom/dchoc/idead/objects/LootReward;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    invoke-virtual {v1, v2}, Lcom/dchoc/collection/ObjectPool;->add(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/objects/LootRewardManager;->LOOT_REWARD_IDS:[I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load([I)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/dchoc/math/Rect2;

    invoke-direct {v0, v5, v5, v7, v7}, Lcom/dchoc/math/Rect2;-><init>(FFFF)V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mOffsetBounds:Lcom/dchoc/math/Rect2;

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

    return-void

    :cond_1
    new-instance v0, Lcom/dchoc/math/Rect2;

    invoke-direct {v0, v4, v4, v6, v6}, Lcom/dchoc/math/Rect2;-><init>(FFFF)V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mOffsetBounds:Lcom/dchoc/math/Rect2;

    goto :goto_1
.end method

.method private collectRewards(Z)V
    .locals 4

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootReward;->isCollected()Z

    move-result v3

    if-nez v3, :cond_1

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/idead/objects/LootReward;->setCollected(ZZ)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getComboMeter()Lcom/dchoc/hud/HUDCombo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCombo;->increase()V

    if-eqz p1, :cond_1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private consumeEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 5

    const/4 v4, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_2

    move v1, v2

    move v3, v4

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootReward;->isCollected()Z

    move-result v0

    if-nez v0, :cond_0

    move v3, v2

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    invoke-virtual {p1, v4}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    :cond_2
    return-void
.end method

.method private getAnimation(ILcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-object v0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    goto :goto_0

    :pswitch_6
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/dchoc/idead/items/CollectibleItem;->getIconAnimationID()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_5
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public addCoins(FFI)V
    .locals 6

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public addComboReward(II)V
    .locals 5

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getScreenX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getScreenY()F

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {p0, v2, v3, v4}, Lcom/dchoc/idead/objects/LootRewardManager;->addCoins(FFI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Combo Reward - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    return-void
.end method

.method public addEnergy(FFI)V
    .locals 6

    const/4 v3, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public addFood(FFI)V
    .locals 6

    const/4 v3, 0x2

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public addItem(FFLcom/dchoc/idead/items/CollectibleItem;)V
    .locals 6

    const/4 v3, 0x6

    const/4 v4, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V
    .locals 8

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewardPool:Lcom/dchoc/collection/ObjectPool;

    invoke-virtual {v0}, Lcom/dchoc/collection/ObjectPool;->create()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/objects/LootReward;

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-direct {v0, v1}, Lcom/dchoc/idead/objects/LootReward;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    :cond_0
    invoke-direct {p0, p3, p5}, Lcom/dchoc/idead/objects/LootRewardManager;->getAnimation(ILcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    iget-object v3, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mOffsetBounds:Lcom/dchoc/math/Rect2;

    move v1, p1

    move v2, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/objects/LootReward;->init(FFLcom/dchoc/math/Rect2;Lcom/dchoc/spriteobject/SpriteObject;IILcom/dchoc/idead/items/CollectibleItem;)V

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addStone(FFI)V
    .locals 6

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public addXp(FFI)V
    .locals 6

    const/4 v3, 0x3

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/objects/LootRewardManager;->addLootReward(FFIILcom/dchoc/idead/items/CollectibleItem;)V

    return-void
.end method

.method public clearRewards()V
    .locals 2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootReward;->isCollected()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootReward;->addReward()V

    :cond_0
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->removeLootReward(Lcom/dchoc/idead/objects/LootReward;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 3

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootReward;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootReward;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public findClosestLootReward(FF)V
    .locals 9

    const/4 v8, 0x1

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v7, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/dchoc/idead/objects/LootReward;

    const/high16 v0, 0x3f800000    # 1.0f

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    int-to-float v2, v2

    mul-float v3, v2, v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v5, v2, v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mCollisionBounds:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v4, v2, v0

    invoke-virtual {v6}, Lcom/dchoc/idead/objects/LootReward;->getX()F

    move-result v0

    add-float v2, v0, v1

    invoke-virtual {v6}, Lcom/dchoc/idead/objects/LootReward;->getY()F

    move-result v0

    add-float/2addr v3, v0

    move v0, p1

    move v1, p2

    invoke-static/range {v0 .. v5}, Lcom/dchoc/math/Rect2;->isPointInside(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v6}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    sput v8, Lcom/dchoc/idead/objects/LootRewardManager;->mState:I

    invoke-virtual {v6, v8}, Lcom/dchoc/idead/objects/LootReward;->setHighlighted(Z)V

    add-int/lit8 v7, v7, -0x1

    :cond_0
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getOffsetBounds()Lcom/dchoc/math/Rect2;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mOffsetBounds:Lcom/dchoc/math/Rect2;

    return-object v0
.end method

.method public logicUpdate(I)I
    .locals 6

    const/4 v5, 0x1

    const/4 v3, 0x0

    const/4 v1, 0x0

    move v2, v3

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootReward;->logicUpdate(I)I

    move-result v4

    if-ne v4, v5, :cond_5

    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->removeLootReward(Lcom/dchoc/idead/objects/LootReward;)V

    :cond_1
    move-object v2, v1

    move v1, v3

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootReward;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootReward;->logicUpdate(I)I

    move-result v4

    if-ne v4, v5, :cond_2

    move-object v2, v0

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/objects/LootRewardManager;->removeLootReward(Lcom/dchoc/idead/objects/LootReward;)V

    :cond_4
    return v3

    :cond_5
    move-object v0, v1

    goto :goto_1
.end method

.method public processToucEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :goto_0
    sget v0, Lcom/dchoc/idead/objects/LootRewardManager;->mState:I

    if-ne v0, v4, :cond_0

    invoke-virtual {p1, v4}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    :cond_0
    return-void

    :pswitch_0
    invoke-virtual {p0, v2, v0}, Lcom/dchoc/idead/objects/LootRewardManager;->findClosestLootReward(FF)V

    invoke-direct {p0, v4}, Lcom/dchoc/idead/objects/LootRewardManager;->collectRewards(Z)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v5}, Lcom/dchoc/idead/objects/LootRewardManager;->collectRewards(Z)V

    sput v5, Lcom/dchoc/idead/objects/LootRewardManager;->mState:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public removeLootReward(Lcom/dchoc/idead/objects/LootReward;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootRewardManager;->mHighlightLootRewards:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    return-void
.end method
