.class public Lcom/dchoc/windows/WindowMarket;
.super Lcom/dchoc/windows/Window;

# interfaces
.implements Lcom/dchoc/toolkit/IPaymentListener;


# static fields
.field private static final INAPP_AMOUNTS:[I

.field public static final MODE_MARKET_BUILDINGS:I = 0x1

.field public static final MODE_MARKET_BUY_CASH:I = 0x6

.field public static final MODE_MARKET_BUY_COINS:I = 0x5

.field public static final MODE_MARKET_DECORATIONS:I = 0x4

.field public static final MODE_MARKET_ENERGY:I = 0x0

.field public static final MODE_MARKET_FARMING:I = 0x2

.field public static final MODE_MARKET_WEAPONS:I = 0x3

.field private static final MODE_NAMES:[Ljava/lang/String;

.field private static final PRODUCT_ORDER:[I

.field public static mCashItems:Ljava/util/Vector;

.field public static mCoinItems:Ljava/util/Vector;

.field private static mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

.field private static mCurrencyCash:Lcom/dchoc/hud/HUDCounter;

.field private static mCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

.field private static mCurrencyFood:Lcom/dchoc/hud/HUDCounter;

.field public static mFetchingProducts:Z

.field private static mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

.field public static mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

.field public static mMarketMode:I

.field private static mMenu:Lcom/dchoc/hud/HUDMenuPanel;

.field public static mPaymentInProgress:Z

.field public static mPaymentItems:Ljava/util/Vector;

.field public static mPaymentPosition:Z

.field private static mPreviousMarketMode:I

.field private static mRectangle:Lcom/dchoc/hud/RoundRectangle;

.field private static mTransactionConfirmationShown:Z

.field private static paymentTransactions:Ljava/util/Vector;

.field private static productResponses:Ljava/util/Vector;

.field private static smTitle:Lcom/dchoc/hud/HUDAutoTextField;


# instance fields
.field final MAX_SLOTS:I

.field final WIDTH_OF_TOUCH_AREAS:I

.field public flurryAdsAvailable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v6, 0x10

    const/4 v5, 0x3

    const/4 v4, 0x6

    const/4 v3, 0x0

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Energy"

    aput-object v1, v0, v3

    const/4 v1, 0x1

    const-string v2, "Buildings"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Farming"

    aput-object v2, v0, v1

    const-string v1, "Weapons"

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v2, "Decorations"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Coins"

    aput-object v2, v0, v1

    const-string v1, "Cash"

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->MODE_NAMES:[Ljava/lang/String;

    sput-boolean v3, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    sput-boolean v3, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v4}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mCashItems:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v4}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mCoinItems:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v5}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mPaymentItems:Ljava/util/Vector;

    sput-boolean v3, Lcom/dchoc/windows/WindowMarket;->mPaymentPosition:Z

    new-array v0, v6, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->INAPP_AMOUNTS:[I

    new-array v0, v6, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->PRODUCT_ORDER:[I

    return-void

    :array_0
    .array-data 4
        0x1f4
        0x3e8
        0x1388
        0x2710
        0x3a98
        0x7530
        0xc350
        0x186a0
        0x5
        0xa
        0x32
        0x64
        0xc8
        0x12c
        0x1f4
        0x3e8
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x1
        0x0
        0x3
        0x4
        0x5
        0x6
        0x7
        0xa
        0x9
        0x8
        0xb
        0xc
        0xd
        0xe
        0xf
    .end array-data
.end method

.method public constructor <init>()V
    .locals 13

    const/4 v10, 0x7

    const/4 v12, 0x6

    const/4 v11, 0x3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowMarket;->flurryAdsAvailable:Z

    iput v11, p0, Lcom/dchoc/windows/WindowMarket;->MAX_SLOTS:I

    const v0, 0x139f0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->initCollisions()V

    const v0, 0x8ca0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowMarket;->constructCloseButton(I)V

    new-instance v0, Ljava/util/Vector;

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->productResponses:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->paymentTransactions:Ljava/util/Vector;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDMenuPanel;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDMenuPanel;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mMenu:Lcom/dchoc/hud/HUDMenuPanel;

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMenu:Lcom/dchoc/hud/HUDMenuPanel;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowMarket;->mMenu:Lcom/dchoc/hud/HUDMenuPanel;

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDMenuPanel;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDMenuPanel;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x1e

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowMarket;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x66

    const/4 v4, 0x5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const v3, 0x10498

    iget-object v4, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x15

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mCurrencyCash:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const v3, 0x1046f

    iget-object v4, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x16

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v0, v1, v3, v4}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v3, 0x2

    const v4, 0x10462

    iget-object v5, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0x17

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-direct {v0, v3, v4, v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mCurrencyFood:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    const/16 v0, 0x62f

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v4

    const/16 v0, 0x450

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v5

    new-instance v7, Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/2addr v0, v3

    invoke-direct {v7, v0}, Ljava/util/Vector;-><init>(I)V

    move v3, v1

    :goto_0
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    invoke-virtual {v5, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FenceItem;->isShopItem()Z

    move-result v6

    if-eqz v6, :cond_0

    iget v6, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v7, v0, v6, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_0
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_4

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v5

    const/16 v6, 0x81

    if-eq v5, v6, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getTitle()I

    move-result v5

    const/16 v6, 0xdc

    if-ne v5, v6, :cond_3

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->isShopItem()Z

    move-result v5

    if-eqz v5, :cond_3

    iget v5, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v7, v0, v5, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_3
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_4
    const/16 v0, 0x195

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v5

    new-instance v8, Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/2addr v0, v3

    invoke-direct {v8, v0}, Ljava/util/Vector;-><init>(I)V

    move v3, v1

    :goto_2
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_6

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v6

    const/16 v9, 0x792

    if-ne v6, v9, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getTitle()I

    move-result v6

    const/16 v9, 0xdc

    if-eq v6, v9, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->isShopItem()Z

    move-result v6

    if-eqz v6, :cond_5

    iget v6, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v8, v0, v6, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_5
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_6
    move v3, v1

    :goto_3
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_8

    invoke-virtual {v5, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DecorationItem;->isShopItem()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DecorationItem;->getPrice()I

    move-result v4

    if-lez v4, :cond_7

    iget v4, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v8, v0, v4, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_7
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_8
    const/16 v0, 0x65

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v6

    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5, v6}, Ljava/util/Vector;-><init>(I)V

    move v3, v1

    :goto_4
    if-ge v3, v6, :cond_a

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isShopItem()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v9

    if-lez v9, :cond_9

    iget v9, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v5, v0, v9, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_9
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_4

    :cond_a
    new-array v0, v10, [Lcom/dchoc/hud/HUDTouchArea;

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    sget-object v9, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v9, v1

    sget-object v9, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    const/16 v3, 0x93

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v3

    iget v5, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-direct {p0, v3, v5, v11}, Lcom/dchoc/windows/WindowMarket;->createArrayForMarket(Ljava/util/Vector;II)Ljava/util/Vector;

    move-result-object v5

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v9, v2

    sget-object v9, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v10, 0x2

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    move v3, v2

    move-object v5, v7

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v9, v10

    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    const/16 v3, 0x773

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v3

    iget v5, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-direct {p0, v3, v5, v11}, Lcom/dchoc/windows/WindowMarket;->createArrayForMarket(Ljava/util/Vector;II)Ljava/util/Vector;

    move-result-object v5

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v11

    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v9, 0x4

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    move v3, v2

    move-object v5, v8

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v9

    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-eqz v0, :cond_c

    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v8, 0x5

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v8

    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v12

    :goto_5
    new-instance v0, Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDConnectToAppstore;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDConnectToAppstore;->getWidth()I

    move-result v3

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sget-object v5, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDConnectToAppstore;->getHeight()I

    move-result v5

    sub-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    sget-object v5, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    add-int/2addr v0, v6

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v5, v0, v3}, Lcom/dchoc/hud/HUDConnectToAppstore;->setPosition(II)V

    move v0, v1

    :goto_6
    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    array-length v3, v3

    if-ge v0, v3, :cond_10

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    if-eqz v3, :cond_b

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v3, v3, v0

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_c
    const/16 v0, 0xbbb

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v7

    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_FORTUMO_PURCHASE:Z

    if-eqz v0, :cond_d

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    move v3, v0

    :goto_7
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5, v3}, Ljava/util/Vector;-><init>(I)V

    move v6, v1

    :goto_8
    if-ge v6, v3, :cond_e

    invoke-virtual {v7, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/PaymentItem;

    iget v8, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v5, v0, v8, v11}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    sput-boolean v2, Lcom/dchoc/windows/WindowMarket;->mPaymentPosition:Z

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_8

    :cond_d
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    goto :goto_7

    :cond_e
    if-eqz v5, :cond_f

    sput-object v5, Lcom/dchoc/windows/WindowMarket;->mPaymentItems:Ljava/util/Vector;

    sput-boolean v2, Lcom/dchoc/windows/WindowMarket;->mPaymentPosition:Z

    :cond_f
    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v8, 0x5

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v8

    sget-object v7, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    aput-object v0, v7, v12

    goto/16 :goto_5

    :cond_10
    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMarket;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v3, v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v11

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v12

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMenu:Lcom/dchoc/hud/HUDMenuPanel;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mCurrencyCash:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mCurrencyFood:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMarket;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private createArrayForMarket(Ljava/util/Vector;II)Ljava/util/Vector;
    .locals 4

    new-instance v2, Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-direct {v2, v0}, Ljava/util/Vector;-><init>(I)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isShopItem()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v3

    if-lez v3, :cond_0

    invoke-static {v2, v0, p2, p3}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static getProductAmount(I)I
    .locals 1

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->INAPP_AMOUNTS:[I

    aget v0, v0, p0

    return v0
.end method

.method public static isCashProduct(I)Z
    .locals 1

    packed-switch p0, :pswitch_data_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :pswitch_0
    const/4 v0, 0x0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private processProductResponse(Lcom/dchoc/toolkit/ProductResponse;)V
    .locals 9

    const/4 v8, 0x3

    const/4 v0, 0x0

    const/4 v7, 0x6

    const/4 v6, 0x5

    sput-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopLoadingAnim()V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/ProductResponse;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/toolkit/ProductResponse;->getProducts()[Lcom/dchoc/toolkit/Product;

    move-result-object v1

    new-instance v2, Ljava/util/Vector;

    array-length v3, v1

    invoke-direct {v2, v3}, Ljava/util/Vector;-><init>(I)V

    new-instance v3, Ljava/util/Vector;

    array-length v4, v1

    invoke-direct {v3, v4}, Ljava/util/Vector;-><init>(I)V

    invoke-direct {p0, v1}, Lcom/dchoc/windows/WindowMarket;->sortProducts([Lcom/dchoc/toolkit/Product;)V

    :goto_0
    array-length v4, v1

    if-ge v0, v4, :cond_2

    aget-object v4, v1, v0

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_0

    invoke-static {v4}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v4

    if-eqz v4, :cond_1

    aget-object v4, v1, v0

    iget v5, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v2, v4, v5, v8}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    sget-boolean v4, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-nez v4, :cond_0

    sput-object v2, Lcom/dchoc/windows/WindowMarket;->mCashItems:Ljava/util/Vector;

    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    aget-object v4, v1, v0

    iget v5, p0, Lcom/dchoc/windows/WindowMarket;->WIDTH_OF_TOUCH_AREAS:I

    invoke-static {v3, v4, v5, v8}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    sget-boolean v4, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-nez v4, :cond_0

    sput-object v3, Lcom/dchoc/windows/WindowMarket;->mCoinItems:Ljava/util/Vector;

    goto :goto_1

    :cond_2
    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    :cond_3
    :goto_2
    invoke-direct {p0}, Lcom/dchoc/windows/WindowMarket;->updateConnectToAppstoreLabel()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    return-void

    :cond_4
    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v0, v7, :cond_5

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v7

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    goto :goto_2

    :cond_5
    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v0, v6, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v6

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    goto :goto_2
.end method

.method private processTransaction(Lcom/dchoc/toolkit/PaymentTransaction;)V
    .locals 7

    const/16 v6, 0x1b

    const/4 v1, 0x1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    if-nez v2, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/PaymentTransaction;->getPurchaseRequest()Lcom/dchoc/toolkit/PurchaseRequest;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/PaymentTransaction;->getPurchaseRequest()Lcom/dchoc/toolkit/PurchaseRequest;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v4

    if-eqz v4, :cond_1

    :goto_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/PaymentTransaction;->getPurchaseRequest()Lcom/dchoc/toolkit/PurchaseRequest;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v4

    invoke-static {v3}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    new-instance v5, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-direct {v5, v2, v0, v3, v4}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;-><init>(Ljava/lang/String;III)V

    sput-object v5, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/PaymentTransaction;->getStatus()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :goto_1
    return-void

    :cond_1
    move v0, v1

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/PaymentTransaction;->getPurchaseRequest()Lcom/dchoc/toolkit/PurchaseRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCash(I)V

    :goto_2
    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mTransactionConfirmationShown:Z

    if-nez v0, :cond_2

    invoke-static {v6}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowTransactionConfirmation;

    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x7

    :goto_3
    invoke-virtual {v0, v3, v2}, Lcom/dchoc/windows/WindowTransactionConfirmation;->setTransaction(II)V

    invoke-static {v6}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    sput-boolean v1, Lcom/dchoc/windows/WindowMarket;->mTransactionConfirmationShown:Z

    :cond_2
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackCompleted()V

    goto :goto_1

    :cond_3
    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCoins(I)V

    goto :goto_2

    :cond_4
    const/16 v2, 0x9

    goto :goto_3

    :pswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackError()V

    goto :goto_1

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackCancelled()V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private setFlurryAdsAvailable()V
    .locals 5

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "Zombie_Lane_Android_Video_Ad_Space"

    sget-object v2, Lcom/flurry/android/FlurryAdSize;->FULLSCREEN:Lcom/flurry/android/FlurryAdSize;

    const-wide/16 v3, 0x3e8

    invoke-static {v0, v1, v2, v3, v4}, Lcom/flurry/android/FlurryAgent;->isAdAvailable(Landroid/content/Context;Ljava/lang/String;Lcom/flurry/android/FlurryAdSize;J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowMarket;->flurryAdsAvailable:Z

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowMarket;->flurryAdsAvailable:Z

    goto :goto_0
.end method

.method private sortProducts([Lcom/dchoc/toolkit/Product;)V
    .locals 6

    const/4 v1, 0x0

    array-length v0, p1

    new-array v3, v0, [Lcom/dchoc/toolkit/Product;

    move v0, v1

    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_2

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v4

    move v2, v1

    :goto_1
    sget-object v5, Lcom/dchoc/windows/WindowMarket;->PRODUCT_ORDER:[I

    array-length v5, v5

    if-ge v2, v5, :cond_0

    sget-object v5, Lcom/dchoc/windows/WindowMarket;->PRODUCT_ORDER:[I

    aget v5, v5, v2

    if-ne v4, v5, :cond_1

    aget-object v4, p1, v0

    aput-object v4, v3, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    array-length v0, p1

    if-ge v1, v0, :cond_3

    aget-object v0, v3, v1

    aput-object v0, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private updateConnectToAppstoreLabel()V
    .locals 2

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    :cond_0
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDConnectToAppstore;->setVisible(Z)V

    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mConnectToAppstore:Lcom/dchoc/hud/HUDConnectToAppstore;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDConnectToAppstore;->setVisible(Z)V

    goto :goto_0
.end method


# virtual methods
.method public addPaymentItems()V
    .locals 4

    const/4 v1, 0x6

    const/4 v3, 0x5

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentPosition:Z

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mPaymentItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v3

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mPaymentItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    sput-boolean v2, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    sput-boolean v2, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    sput-boolean v2, Lcom/dchoc/hud/HUDSlot;->fortumoButtonPressed:Z

    return-void
.end method

.method public availableProductsReceived(Lcom/dchoc/toolkit/ProductResponse;)V
    .locals 1

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->productResponses:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public callback(I)V
    .locals 1

    sparse-switch p1, :sswitch_data_0

    :cond_0
    :goto_0
    return-void

    :sswitch_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :sswitch_1
    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-eq p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->trackTab()V

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x1 -> :sswitch_1
        0x2 -> :sswitch_1
        0x3 -> :sswitch_1
        0x4 -> :sswitch_1
        0x5 -> :sswitch_1
        0x6 -> :sswitch_1
        0x8ca0 -> :sswitch_0
    .end sparse-switch
.end method

.method public close()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->close()V

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopLoadingAnim()V

    :cond_0
    return-void
.end method

.method public draw()V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    iget v0, p0, Lcom/dchoc/windows/WindowMarket;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    if-eqz v0, :cond_0

    const v0, 0x3e99999a    # 0.3f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method public getActiveAreaName()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->MODE_NAMES:[Ljava/lang/String;

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/windows/WindowMarket;->mState:I

    if-nez v0, :cond_4

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/dchoc/toolkit/IPaymentManager;->logicUpdate(I)I

    :cond_1
    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->productResponses:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->productResponses:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/toolkit/ProductResponse;

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowMarket;->processProductResponse(Lcom/dchoc/toolkit/ProductResponse;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    sput-boolean v2, Lcom/dchoc/windows/WindowMarket;->mTransactionConfirmationShown:Z

    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->paymentTransactions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->paymentTransactions:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/toolkit/PaymentTransaction;

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowMarket;->processTransaction(Lcom/dchoc/toolkit/PaymentTransaction;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->productResponses:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->paymentTransactions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mTransactionConfirmationShown:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->close()V

    :cond_4
    return-void
.end method

.method public open()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowMarket;->setFlurryAdsAvailable()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->requestCashAndCoinds()V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->refreshMarket()V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    return-void
.end method

.method public productPurchased(Lcom/dchoc/toolkit/PaymentTransaction;)V
    .locals 1

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->paymentTransactions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public refreshMarket()V
    .locals 5

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    array-length v0, v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v4

    move v3, v2

    :goto_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDSetOfSlots;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSetOfSlots;->refresh()V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public requestCashAndCoinds()V
    .locals 2

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/dchoc/toolkit/IPaymentManager;->setPaymentListener(Lcom/dchoc/toolkit/IPaymentListener;)V

    invoke-interface {v0}, Lcom/dchoc/toolkit/IPaymentManager;->requestAvailableProducts()V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IPaymentManager;->logicUpdate(I)I

    :cond_1
    return-void
.end method

.method public savePreviousMode()V
    .locals 1

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    sput v0, Lcom/dchoc/windows/WindowMarket;->mPreviousMarketMode:I

    return-void
.end method

.method public setMode(I)V
    .locals 5

    const/4 v4, 0x6

    const/4 v3, 0x5

    const/4 v1, 0x0

    sput p1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->resetPosition()V

    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowMarket;->updateConnectToAppstoreLabel()V

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-eq v0, v3, :cond_2

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v0, v4, :cond_5

    :cond_2
    sget-boolean v0, Lcom/dchoc/windows/WindowMarket;->mFetchingProducts:Z

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    :goto_1
    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-nez v0, :cond_4

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-eq v0, v3, :cond_3

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v0, v4, :cond_4

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMarket;->addPaymentItems()V

    :cond_4
    sget-object v0, Lcom/dchoc/windows/WindowMarket;->mMenu:Lcom/dchoc/hud/HUDMenuPanel;

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDMenuPanel;->select(I)V

    return-void

    :cond_5
    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    goto :goto_1
.end method

.method public setPreviouMode()V
    .locals 1

    sget v0, Lcom/dchoc/windows/WindowMarket;->mPreviousMarketMode:I

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    return-void
.end method

.method public showFlurryVideoAds()V
    .locals 6

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-direct {v0, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "Zombie_Lane_Android_Video_Ad_Space"

    sget-object v3, Lcom/flurry/android/FlurryAdSize;->FULLSCREEN:Lcom/flurry/android/FlurryAdSize;

    const-wide/16 v4, 0x1388

    invoke-static/range {v0 .. v5}, Lcom/flurry/android/FlurryAgent;->getAd(Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;Lcom/flurry/android/FlurryAdSize;J)Z

    return-void
.end method

.method public startPurchase(Lcom/dchoc/toolkit/Product;Lcom/dchoc/idead/tracking/BuyCurrencyEvent;)V
    .locals 5

    const/4 v2, 0x1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    new-instance v0, Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-direct {v0, p1, v2}, Lcom/dchoc/toolkit/PurchaseRequest;-><init>(Lcom/dchoc/toolkit/Product;I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/dchoc/toolkit/IPaymentManager;->purchaseProduct(Lcom/dchoc/toolkit/PurchaseRequest;)V

    sput-object p2, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-virtual {v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackStarted()V

    sput-boolean v2, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getPaymentHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "ProductToBuyId"

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    return-void
.end method
