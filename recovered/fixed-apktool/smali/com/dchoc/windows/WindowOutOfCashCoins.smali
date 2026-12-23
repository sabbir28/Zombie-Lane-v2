.class public final Lcom/dchoc/windows/WindowOutOfCashCoins;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final MODE_CASH:I = 0x0

.field public static final MODE_COINS:I = 0x1

.field private static buttonBuy:Lcom/dchoc/hud/HUDButton;

.field private static buttonSkip:Lcom/dchoc/hud/HUDButton;

.field private static mButtonTitles:[I

.field private static mEvents:[Lcom/dchoc/idead/tracking/PopupEvent;

.field private static mImages:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static mMessage:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mMode:I

.field private static mRectangle:Lcom/dchoc/hud/RoundRectangle;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mTitles:[I


# direct methods
.method public constructor <init>()V
    .locals 8

    const/4 v7, 0x6

    const/4 v6, 0x3

    const/4 v5, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x10c38

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowOutOfCashCoins;->initCollisions()V

    new-array v0, v3, [Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10c24

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v5

    const v1, 0x10c34

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mImages:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitles:[I

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa7d

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-array v0, v3, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mButtonTitles:[I

    new-array v0, v3, [Lcom/dchoc/idead/tracking/PopupEvent;

    new-instance v1, Lcom/dchoc/idead/tracking/PopupEvent;

    invoke-direct {v1, v6}, Lcom/dchoc/idead/tracking/PopupEvent;-><init>(I)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/dchoc/idead/tracking/PopupEvent;

    invoke-direct {v1, v3}, Lcom/dchoc/idead/tracking/PopupEvent;-><init>(I)V

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mEvents:[Lcom/dchoc/idead/tracking/PopupEvent;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x4650

    iget-object v2, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v7}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonSkip:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x4651

    iget-object v2, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonBuy:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonSkip:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x68

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v5}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonBuy:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonSkip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    return-void

    :array_0
    .array-data 4
        0xa21
        0xa20
    .end array-data

    :array_1
    .array-data 4
        0x9a8
        0x731
    .end array-data
.end method

.method public static getMode()I
    .locals 1

    sget v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    return v0
.end method


# virtual methods
.method public callback(I)V
    .locals 5

    const/16 v1, 0x16

    const/16 v0, 0x4651

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    sget v3, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    if-nez v3, :cond_1

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    const-string v0, "Level"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Out Of Cash Buy Clicked"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v1, "Game"

    const-string v3, "Out Of Cash Buy Clicked"

    invoke-virtual {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v3, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    const-string v0, "Level"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Out Of Coins Buy Clicked"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v1, "Game"

    const-string v3, "Out Of Coins Buy Clicked"

    invoke-virtual {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto :goto_0
.end method

.method public draw()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    iget v0, p0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mImages:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    aget-object v0, v0, v1

    const/16 v1, 0x1e

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->drawImageCentered(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/CollisionBox;)V

    :cond_0
    return-void
.end method

.method public setMode(I)V
    .locals 5

    const/4 v4, 0x1

    sput p1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mTitles:[I

    sget v2, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    aget v1, v1, v2

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->buttonBuy:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mButtonTitles:[I

    sget v2, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfCashCoins;->mEvents:[Lcom/dchoc/idead/tracking/PopupEvent;

    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowOutOfCashCoins;->addTrackingEvent(Lcom/dchoc/idead/tracking/WindowEvent;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    if-nez v1, :cond_2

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

    const-string v1, "Out Of Cash Shown"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    :goto_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    if-nez v1, :cond_3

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

    const-string v2, "Game"

    const-string v3, "Out Of Cash Shown"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_1
    :goto_1
    return-void

    :cond_2
    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    if-ne v1, v4, :cond_0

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

    const-string v1, "Out Of Coins Shown"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_3
    sget v1, Lcom/dchoc/windows/WindowOutOfCashCoins;->mMode:I

    if-ne v1, v4, :cond_1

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

    const-string v2, "Game"

    const-string v3, "Out Of Coins Shown"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto :goto_1
.end method
