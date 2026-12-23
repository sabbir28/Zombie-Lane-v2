.class public final Lcom/dchoc/windows/WindowTransactionConfirmation;
.super Lcom/dchoc/windows/Window;


# static fields
.field protected static final COLLISION_ID_BACKGROUND_RECTANGLE:I = 0x7

.field protected static final COLLISION_ID_BUTTON_CLOSE:I = 0x6

.field protected static final COLLISION_ID_HEADER:I = 0x5

.field protected static final COLLISION_ID_ITEM_SLOT_1:I = 0xa

.field protected static final COLLISION_ID_TEXT:I = 0x2

.field private static mItemSlots:[Lcom/dchoc/hud/HUDSlot;

.field private static mItemsToShow:[Lcom/dchoc/idead/items/Item;


# instance fields
.field private mDescriptionText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

.field private mTitleText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v2, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b1c

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTransactionConfirmation;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v4}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa86

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mDescriptionText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mDescriptionText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa27

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mDescriptionText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    const v0, 0xa028

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowTransactionConfirmation;->constructCloseButton(I)V

    new-array v0, v6, [Lcom/dchoc/hud/HUDSlot;

    sput-object v0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    sget-object v0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v4

    sget-object v0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v3

    sget-object v0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v5

    new-array v0, v6, [Lcom/dchoc/idead/items/Item;

    sput-object v0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mDescriptionText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTransactionConfirmation;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private findItemsForType(III)V
    .locals 8

    const/4 v7, 0x2

    const/4 v2, 0x0

    const/4 v6, 0x1

    invoke-static {p3}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isShopItem()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v4

    if-ne v4, p1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    if-gt v4, p2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByLevel()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByMission()Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v4, v4, v2

    if-nez v4, :cond_1

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v2

    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v4, v4, v6

    if-nez v4, :cond_2

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v6

    goto :goto_1

    :cond_2
    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v4, v4, v7

    if-nez v4, :cond_3

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v7

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v5

    if-le v4, v5, :cond_4

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v6

    aput-object v5, v4, v7

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v2

    aput-object v5, v4, v6

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v2

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v5

    if-le v4, v5, :cond_5

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v6

    aput-object v5, v4, v7

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v6

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v7

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v5

    if-le v4, v5, :cond_0

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v4, v7

    goto :goto_1

    :cond_6
    return-void
.end method

.method private findItemsToShow(I)V
    .locals 4

    const/4 v3, 0x0

    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v0

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    const/4 v2, 0x0

    aput-object v3, v1, v2

    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    const/4 v2, 0x1

    aput-object v3, v1, v2

    sget-object v1, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    const/4 v2, 0x2

    aput-object v3, v1, v2

    const/16 v1, 0x65

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    const/16 v1, 0x773

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    const/16 v1, 0x195

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    const/16 v1, 0x62f

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    const/16 v1, 0x450

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    const/16 v1, 0x93

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsForType(III)V

    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v0

    goto :goto_0
.end method


# virtual methods
.method public setTransaction(II)V
    .locals 10

    const/4 v9, 0x7

    const/4 v3, 0x0

    invoke-direct {p0, p2}, Lcom/dchoc/windows/WindowTransactionConfirmation;->findItemsToShow(I)V

    move v1, v3

    move v0, v3

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v2, v2, v1

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDSlot;->setVisible(Z)V

    sget-object v2, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    move v1, v3

    :goto_1
    if-ge v2, v0, :cond_3

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v4, v4, v2

    if-eqz v4, :cond_2

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v2

    sget-object v5, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemsToShow:[Lcom/dchoc/idead/items/Item;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5, p0}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    const/16 v4, 0xa

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    sget-object v6, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v6, v6, v2

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDSlot;->getHeight()I

    move-result v6

    sub-int/2addr v4, v6

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v5

    invoke-virtual {p0, v9}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {p0, v9}, Lcom/dchoc/windows/WindowTransactionConfirmation;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/2addr v6, v0

    sget-object v7, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v7, v7, v2

    mul-int v8, v1, v6

    add-int/2addr v5, v8

    sget-object v8, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v8, v8, v2

    invoke-virtual {v8}, Lcom/dchoc/hud/HUDSlot;->getWidth()I

    move-result v8

    sub-int/2addr v6, v8

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {v7, v5, v4}, Lcom/dchoc/hud/HUDSlot;->setPosition(II)V

    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v2

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/dchoc/hud/HUDSlot;->setVisible(Z)V

    add-int/lit8 v1, v1, 0x1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    sget-object v4, Lcom/dchoc/windows/WindowTransactionConfirmation;->mItemSlots:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v2

    invoke-virtual {v4, v3}, Lcom/dchoc/hud/HUDSlot;->setVisible(Z)V

    goto :goto_2

    :cond_3
    return-void
.end method
