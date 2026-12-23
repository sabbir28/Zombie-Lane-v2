.class public final Lcom/dchoc/windows/WindowOutOfEnergy;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static mButtonGetEnergy:Lcom/dchoc/hud/HUDButton;

.field private static mItems:[Lcom/dchoc/hud/HUDSlot;

.field private static mRectangle:Lcom/dchoc/hud/RoundRectangle;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# instance fields
.field private mEvent:Lcom/dchoc/idead/tracking/PopupEvent;


# direct methods
.method public constructor <init>()V
    .locals 8

    const/4 v7, 0x2

    const/4 v1, 0x0

    const/4 v6, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x10bb2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowOutOfEnergy;->initCollisions()V

    const/16 v0, 0x32c8

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowOutOfEnergy;->constructCloseButton(I)V

    const/4 v0, 0x3

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowOutOfEnergy;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->searchScale(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x6a1

    const/4 v4, 0x5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    const/16 v3, 0x14

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowOutOfEnergy;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    array-length v0, v2

    new-array v0, v0, [Lcom/dchoc/hud/HUDSlot;

    sput-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    move v0, v1

    :goto_0
    sget-object v3, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    aget v3, v2, v0

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v3

    sget-object v4, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    new-instance v5, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v5, v3, p0}, Lcom/dchoc/hud/HUDSlot;-><init>(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    aput-object v5, v4, v0

    sget-object v3, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v5, v0, 0xa

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDSlot;->setPositionX(I)V

    sget-object v3, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v5, v0, 0xa

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDSlot;->setPositionY(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowOutOfEnergy;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowOutOfEnergy;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v7

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xdea8

    iget-object v2, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v7}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mButtonGetEnergy:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfEnergy;->mButtonGetEnergy:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xb26    # 4.0E-42f

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfEnergy;->mButtonGetEnergy:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x783
        0x784
        0x788
    .end array-data
.end method


# virtual methods
.method public callback(I)V
    .locals 4

    iget v0, p0, Lcom/dchoc/windows/WindowOutOfEnergy;->mState:I

    if-nez v0, :cond_0

    const v0, 0xdea8

    if-ne p1, v0, :cond_0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Level"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Tapjoy Get Free Energy Clicked"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Tapjoy Get Free Energy Clicked"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "0"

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

    invoke-static {}, Lcom/dchoc/TapjoyWrapper;->getInstance()Lcom/dchoc/TapjoyWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/TapjoyWrapper;->showMarketPlace()V

    :cond_0
    return-void
.end method

.method public open()V
    .locals 4

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Level"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Out Of Energy Shown"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Out Of Energy Shown"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "0"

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

    const-string v3, "Purchase Energy"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowOutOfEnergy;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDSlot;->refresh()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
