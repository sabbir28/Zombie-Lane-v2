.class public final Lcom/dchoc/windows/WindowSellItem;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static mButtonNo:Lcom/dchoc/hud/HUDButton;

.field private static mButtonYes:Lcom/dchoc/hud/HUDButton;

.field private static mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mItem:Lcom/dchoc/idead/items/Item;

.field private static mItemSlot:Lcom/dchoc/hud/HUDSlot;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smBackground:Lcom/dchoc/hud/RoundRectangle;

.field private static smObject:Lcom/dchoc/idead/isometric/IsometricObject;


# instance fields
.field private mEvent:Lcom/dchoc/idead/tracking/EarnEvent;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v6, 0x6

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x139ec

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSellItem;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x4a39

    iget-object v2, p0, Lcom/dchoc/windows/WindowSellItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mButtonNo:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x4a38

    iget-object v2, p0, Lcom/dchoc/windows/WindowSellItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mButtonYes:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mButtonNo:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mButtonYes:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSellItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x6c4

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDSlot;->disableButton(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDSlot;->disableDescription(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowSellItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v5}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowSellItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mButtonYes:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mButtonNo:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/idead/tracking/EarnEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/EarnEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mEvent:Lcom/dchoc/idead/tracking/EarnEvent;

    return-void
.end method

.method private static getSellPrice(Lcom/dchoc/idead/items/Item;)I
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getSellValuePercentage()I

    move-result v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getCashToCoinsRate()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getSellValuePercentage()I

    move-result v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 8

    const/16 v7, 0x9c8

    const/4 v6, 0x1

    iget v0, p0, Lcom/dchoc/windows/WindowSellItem;->mState:I

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    sget-object v2, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v2}, Lcom/dchoc/windows/WindowSellItem;->getSellPrice(Lcom/dchoc/idead/items/Item;)I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sell "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v4

    invoke-static {v4}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v4}, Lcom/dchoc/windows/WindowSellItem;->getSellPrice(Lcom/dchoc/idead/items/Item;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Coins"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Earn Coins"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v5}, Lcom/dchoc/windows/WindowSellItem;->getSellPrice(Lcom/dchoc/idead/items/Item;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    sget-object v2, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v2, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->changeState(I)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isAdult()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-static {v7, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v7, v0, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_1
    const/4 v0, 0x5

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSellItem;->mEvent:Lcom/dchoc/idead/tracking/EarnEvent;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    sget-object v2, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v3}, Lcom/dchoc/windows/WindowSellItem;->getSellPrice(Lcom/dchoc/idead/items/Item;)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/idead/tracking/EarnEvent;->trackEarn(III)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x4a38
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 5

    sput-object p1, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->smObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0}, Lcom/dchoc/windows/WindowSellItem;->getSellPrice(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x6c5

    const/4 v3, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, -0x1

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    sget-object v0, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0, v1, p0}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSellItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sget-object v4, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sget-object v4, Lcom/dchoc/windows/WindowSellItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getHeight()I

    move-result v4

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDSlot;->setPosition(II)V

    :cond_0
    return-void
.end method
