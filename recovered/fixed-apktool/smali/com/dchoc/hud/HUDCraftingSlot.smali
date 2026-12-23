.class public Lcom/dchoc/hud/HUDCraftingSlot;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final COLLISION_EQUAL:I = 0xc

.field public static final COLLISION_PLUS1:I = 0xa

.field public static final COLLISION_PLUS2:I = 0xb

.field public static final COLLISION_SLOT_ITEM:I = 0x2

.field public static final COLLISION_SLOT_ITEM_CREATES:I = 0x5

.field public static final COLLISION_TITLE:I = 0x1

.field public static final MAX_COLLECTIBLES:I = 0x3


# instance fields
.field private mCollection:Lcom/dchoc/hud/HUDCollection;

.field private mCraftable:Lcom/dchoc/idead/items/CraftingItem;

.field private mImageEqual:Lcom/dchoc/hud/HUDImage;

.field private mImagePlus1:Lcom/dchoc/hud/HUDImage;

.field private mImagePlus2:Lcom/dchoc/hud/HUDImage;

.field private mLayoutSlot2:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

.field private mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

.field private mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(IIII)V
    .locals 9

    const v8, 0x108d9

    const/4 v7, 0x3

    const/4 v6, 0x1

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/hud/HUDCraftingSlot;->setSizes(IIII)V

    new-instance v1, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    const v1, 0x1396e

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot2:Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x13972

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-array v1, v7, [Lcom/dchoc/hud/HUDCraftingSlotItem;

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    :goto_0
    if-ge v0, v7, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v2, v0, 0x2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    new-instance v3, Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-direct {v3, v4, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;-><init>(II)V

    aput-object v3, v2, v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDCraftingCreates;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/hud/HUDCraftingCreates;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v8, v2, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus1:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus1:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v8, v2, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus2:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus2:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x108e3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImageEqual:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImageEqual:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    return-void
.end method

.method private craftItem()V
    .locals 7

    const/4 v2, 0x0

    const/16 v6, 0x9de

    const/4 v3, 0x1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v4

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CraftingItem;->getCollectibleItems()[I

    move-result-object v1

    move v0, v2

    :goto_0
    array-length v5, v1

    if-ge v0, v5, :cond_0

    aget v5, v1, v0

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CraftingItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/CraftingItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v5, 0x773

    if-ne v0, v5, :cond_1

    move-object v0, v1

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getMaxAmmo()I

    move-result v0

    :goto_1
    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v5

    invoke-static {v6, v5, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v5

    invoke-static {v6, v5, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v5

    invoke-static {v6, v5, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v5, 0x50

    invoke-static {v6, v5, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    aput v4, v0, v2

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    aput v1, v0, v3

    new-instance v1, Lcom/dchoc/idead/events/TimedEvent;

    const/16 v2, 0x32

    const/16 v3, 0x9a6

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v1}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    return-void

    :cond_1
    move v0, v3

    goto :goto_1
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDCraftingSlot;->setCraftable(Lcom/dchoc/idead/items/CraftingItem;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCraftingSlot;->craftItem()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDCraftingSlot;->setCraftable(Lcom/dchoc/idead/items/CraftingItem;)V

    goto :goto_0
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCraftingSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCraftingSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCraftingSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method

.method public setCraftable(Lcom/dchoc/idead/items/CraftingItem;)V
    .locals 9

    const/4 v8, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/CraftingItem;->getTitle()I

    move-result v1

    invoke-static {v8}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/CraftingItem;->getCreatesType()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/items/CraftingItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

    invoke-virtual {v1, v0, v3}, Lcom/dchoc/hud/HUDCraftingCreates;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCraftingCreates;->enableCrafting(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mCraftable:Lcom/dchoc/idead/items/CraftingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CraftingItem;->getCollectibleItems()[I

    move-result-object v5

    array-length v0, v5

    if-ne v0, v8, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot2:Lcom/dchoc/spriteobject/SpriteObject;

    :goto_1
    move v4, v3

    :goto_2
    const/4 v1, 0x3

    if-ge v4, v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v6, v1, v4

    array-length v1, v5

    if-ge v4, v1, :cond_3

    move v1, v2

    :goto_3
    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setVisible(Z)V

    array-length v1, v5

    if-ge v4, v1, :cond_1

    add-int/lit8 v1, v4, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget-object v6, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v6, v6, v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v6, v7, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setPosition(II)V

    aget v1, v5, v4

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v1

    iget-object v6, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v6, v6, v4

    invoke-virtual {v6, v1, v2}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCollectibles:[Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->isValueReached()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mSlotItemCreates:Lcom/dchoc/hud/HUDCraftingCreates;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDCraftingCreates;->enableCrafting(Z)V

    :cond_1
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mLayoutSlot3:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_1

    :cond_3
    move v1, v3

    goto :goto_3

    :cond_4
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    iget-object v4, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus1:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v4, v6, v1}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImagePlus2:Lcom/dchoc/hud/HUDImage;

    array-length v4, v5

    if-le v4, v8, :cond_5

    :goto_4
    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingSlot;->mImageEqual:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto/16 :goto_0

    :cond_5
    move v2, v3

    goto :goto_4
.end method
