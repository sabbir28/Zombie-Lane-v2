.class public Lcom/dchoc/idead/player/Inventory;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_ITEMS_CAPACITY:I = 0x40

.field public static final INITIAL_WEAPONS_CAPACITY:I = 0x10


# instance fields
.field mItems:Lcom/dchoc/collection/HashTable;

.field private mWeaponItems:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/dchoc/collection/HashTable;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Lcom/dchoc/collection/HashTable;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mWeaponItems:Ljava/util/Vector;

    return-void
.end method

.method private debugWeapons()V
    .locals 2

    const/16 v1, 0xa

    const/16 v0, 0x55

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x812

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x839

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x813

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x814

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7a9

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x80d

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7a7

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7a8

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x95

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x816

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x9c

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7aa

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0xa3

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x9f

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7ab

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x98

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x842

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0x7ac

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0xa7

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0xacc

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    const/16 v0, 0xacb

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    return-void
.end method


# virtual methods
.method public addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;
    .locals 4

    const/16 v3, 0x9bb

    if-nez p1, :cond_1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0, p2}, Lcom/dchoc/idead/player/InventoryItem;->increaseAmount(I)V

    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    invoke-static {v3, v1, p2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    invoke-static {v3, v1, p2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v1

    invoke-static {v3, v1, p2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v1, 0x50

    invoke-static {v3, v1, p2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x773

    if-ne v1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V

    goto :goto_0

    :cond_3
    if-lez p2, :cond_2

    new-instance v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-direct {v0, p1, p2}, Lcom/dchoc/idead/player/InventoryItem;-><init>(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->isWeapon()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/player/Inventory;->mWeaponItems:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public getItem(I)Lcom/dchoc/idead/player/InventoryItem;
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/HashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    goto :goto_0
.end method

.method public getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/Inventory;->getItem(I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    goto :goto_0
.end method

.method public getItemCount(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/player/Inventory;->getItem(I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItemCount(Lcom/dchoc/idead/items/Item;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v0

    goto :goto_0
.end method

.method public getItemWithSubTypeCount(I)I
    .locals 6

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v1}, Lcom/dchoc/collection/HashTable;->getNodes()[Lcom/dchoc/collection/HashTableNode;

    move-result-object v4

    move v1, v0

    :goto_0
    array-length v2, v4

    if-ge v1, v2, :cond_2

    aget-object v2, v4, v1

    move-object v3, v2

    move v2, v0

    :goto_1
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getSubType()I

    move-result v5

    if-ne v5, p1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v0

    add-int/2addr v2, v0

    :cond_0
    invoke-virtual {v3}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    move-object v3, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v0, v2

    goto :goto_0

    :cond_2
    return v0
.end method

.method public getItems()Lcom/dchoc/collection/HashTable;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    return-object v0
.end method

.method public getWeaponItems()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mWeaponItems:Ljava/util/Vector;

    return-object v0
.end method

.method public load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 6

    :try_start_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    new-instance v4, Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lcom/dchoc/idead/player/InventoryItem;-><init>(Lcom/dchoc/idead/items/Item;I)V

    iget-object v3, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v3, v2, v4}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/InventoryItem;->isWeapon()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/player/Inventory;->mWeaponItems:Ljava/util/Vector;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/EOFException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public removeItem(Lcom/dchoc/idead/items/Item;I)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/player/InventoryItem;I)V

    return-void
.end method

.method public removeItem(Lcom/dchoc/idead/player/InventoryItem;I)V
    .locals 2

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1, p2}, Lcom/dchoc/idead/player/InventoryItem;->decreaseAmount(I)V

    invoke-virtual {p1}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/InventoryItem;->isWeapon()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mWeaponItems:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/InventoryItem;->getID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/collection/HashTable;->remove(I)V

    goto :goto_0
.end method

.method public save(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 5

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTable;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTable;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/Inventory;->mItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTable;->getNodes()[Lcom/dchoc/collection/HashTableNode;

    move-result-object v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, v3

    if-ge v1, v0, :cond_2

    aget-object v0, v3, v1

    move-object v2, v0

    :goto_1
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    :cond_0
    invoke-virtual {v2}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    move-object v2, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    return-void
.end method
