.class public final Lcom/dchoc/windows/WindowOutOfAmmo;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static mItems:[Lcom/dchoc/hud/HUDSlot;

.field private static mRectangle:Lcom/dchoc/hud/RoundRectangle;

.field private static mSomeText:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smEvent:Lcom/dchoc/idead/tracking/PopupEvent;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10bf8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowOutOfAmmo;->initCollisions()V

    const/16 v0, 0x4e20

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowOutOfAmmo;->constructCloseButton(I)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xb7

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mSomeText:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mSomeText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mSomeText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa7d

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v4}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    const/16 v1, 0x1e

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/hud/HUDSlot;

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v4

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v3

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    aput-object v1, v0, v5

    sput-object v0, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mRectangle:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mSomeText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowOutOfAmmo;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public open()V
    .locals 8

    const/16 v4, 0x816

    const/16 v6, 0x28

    const/16 v7, 0x1e

    const/4 v1, 0x0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDSlot;->setVisible(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    const/16 v0, 0x55

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const/16 v0, 0x812

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->isLockedByLevel()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    invoke-static {v4}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->isLockedByLevel()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v2

    if-gtz v2, :cond_2

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    const/16 v0, 0x839

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->isLockedByLevel()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    move v0, v1

    move v2, v1

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v0, v4, :cond_4

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    array-length v4, v4

    if-ge v0, v4, :cond_4

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v0

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5, p0}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v0

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/dchoc/hud/HUDSlot;->setVisible(Z)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v0

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    div-int v2, v0, v2

    move v0, v1

    :goto_2
    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    array-length v4, v4

    if-ge v1, v4, :cond_6

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->isVisible()Z

    move-result v4

    if-eqz v4, :cond_5

    sget-object v4, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v4, v4, v1

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowOutOfAmmo;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    mul-int v6, v0, v2

    add-int/2addr v5, v6

    sget-object v6, Lcom/dchoc/windows/WindowOutOfAmmo;->mItems:[Lcom/dchoc/hud/HUDSlot;

    aget-object v6, v6, v1

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDSlot;->getWidth()I

    move-result v6

    sub-int v6, v2, v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {v4, v5, v3}, Lcom/dchoc/hud/HUDSlot;->setPosition(II)V

    add-int/lit8 v0, v0, 0x1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method
