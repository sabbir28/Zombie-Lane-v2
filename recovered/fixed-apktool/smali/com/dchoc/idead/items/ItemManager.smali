.class public Lcom/dchoc/idead/items/ItemManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_COLLECTION_CAPACITY:I = 0xa

.field public static final INITIAL_ITEM_CAPACITY:I = 0x30

.field public static final INITIAL_ITEM_TYPE_CAPACITY:I = 0x10

.field public static final ITEM_NONE:I

.field public static smCollections:Ljava/util/Vector;

.field public static smItems:Lcom/dchoc/collection/HashTable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addItem(Lcom/dchoc/idead/items/Item;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public static calculateItem(I[[I)Lcom/dchoc/idead/items/Item;
    .locals 7

    const/4 v3, 0x0

    const/4 v6, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v0, v3

    :goto_0
    return-object v0

    :cond_0
    move v0, v1

    move v2, v1

    :goto_1
    array-length v4, p1

    if-ge v0, v4, :cond_1

    aget-object v4, p1, v0

    aget v4, v4, v6

    add-int/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v4

    move v0, v1

    move v2, v1

    :goto_2
    array-length v5, p1

    if-ge v0, v5, :cond_2

    if-gt v2, v4, :cond_3

    aget-object v5, p1, v0

    aget v5, v5, v6

    add-int/2addr v5, v2

    if-gt v4, v5, :cond_3

    aget-object v0, p1, v0

    aget v1, v0, v1

    :cond_2
    if-eqz v1, :cond_5

    const/4 v0, -0x1

    if-eq p0, v0, :cond_4

    invoke-static {p0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    goto :goto_0

    :cond_3
    aget-object v5, p1, v0

    aget v5, v5, v6

    add-int/2addr v2, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    goto :goto_0

    :cond_5
    move-object v0, v3

    goto :goto_0
.end method

.method public static getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;
    .locals 1

    const/16 v0, 0x777

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    return-object v0
.end method

.method public static getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;
    .locals 1

    const/16 v0, 0x2f

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    return-object v0
.end method

.method public static getCollectionByCollectible(Lcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/idead/items/Collection;
    .locals 6

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Collection;

    move v3, v2

    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v4

    array-length v4, v4

    if-ge v3, v4, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/CollectibleItem;->getID()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v5

    aget v5, v5, v3

    if-ne v4, v5, :cond_0

    :goto_2
    return-object v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_2
.end method

.method public static getConstruction(I)Lcom/dchoc/idead/items/ConstructionItem;
    .locals 1

    const/16 v0, 0x93

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    return-object v0
.end method

.method public static getCrafting(I)Lcom/dchoc/idead/items/CraftingItem;
    .locals 1

    const/16 v0, 0x779

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/CraftingItem;

    return-object v0
.end method

.method public static getDecoration(I)Lcom/dchoc/idead/items/DecorationItem;
    .locals 1

    const/16 v0, 0x195

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DecorationItem;

    return-object v0
.end method

.method public static getDestructible(I)Lcom/dchoc/idead/items/DestructibleItem;
    .locals 1

    const/16 v0, 0x32

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    return-object v0
.end method

.method public static getEdible(I)Lcom/dchoc/idead/items/EdibleItem;
    .locals 1

    const/16 v0, 0x65

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/EdibleItem;

    return-object v0
.end method

.method public static getFarming(I)Lcom/dchoc/idead/items/FarmingItem;
    .locals 1

    const/16 v0, 0x62f

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    return-object v0
.end method

.method public static getFence(I)Lcom/dchoc/idead/items/FenceItem;
    .locals 1

    const/16 v0, 0x450

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FenceItem;

    return-object v0
.end method

.method public static getGift(I)Lcom/dchoc/idead/items/GiftItem;
    .locals 1

    const/16 v0, 0x775

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/GiftItem;

    return-object v0
.end method

.method public static getItem(I)Lcom/dchoc/idead/items/Item;
    .locals 7

    const/4 v4, 0x0

    const/4 v2, 0x0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    move-object v0, v4

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    move v1, v2

    :goto_1
    sget-object v0, Lcom/dchoc/idead/items/Item;->TYPES:[I

    array-length v0, v0

    if-ge v1, v0, :cond_3

    sget-object v0, Lcom/dchoc/idead/items/Item;->TYPES:[I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v5

    if-eqz v5, :cond_2

    move v3, v2

    :goto_2
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_2

    invoke-virtual {v5, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v6

    if-eq v6, p0, :cond_0

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    move-object v0, v4

    goto :goto_0
.end method

.method public static getItem(II)Lcom/dchoc/idead/items/Item;
    .locals 5

    const/4 v2, 0x0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-static {p0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v3

    if-eqz v3, :cond_2

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v4

    if-eq v4, p1, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public static getItemPositionInCollection(Lcom/dchoc/idead/items/CollectibleItem;Lcom/dchoc/idead/items/Collection;)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/CollectibleItem;->getID()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v2

    aget v2, v2, v0

    if-ne v1, v2, :cond_0

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_1
.end method

.method public static getItems(I)Ljava/util/Vector;
    .locals 1

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smItems:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/HashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    goto :goto_0
.end method

.method public static getPlayer(I)Lcom/dchoc/idead/items/PlayerItem;
    .locals 1

    const/16 v0, 0x345

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/PlayerItem;

    return-object v0
.end method

.method public static getWeapon(I)Lcom/dchoc/idead/items/WeaponItem;
    .locals 1

    const/16 v0, 0x773

    invoke-static {v0, p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    return-object v0
.end method

.method public static getZombie(I)Lcom/dchoc/idead/items/ZombieItem;
    .locals 1

    invoke-static {p0}, Lcom/dchoc/idead/items/ItemManager;->getDestructible(I)Lcom/dchoc/idead/items/DestructibleItem;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    return-object v0
.end method

.method public static init()V
    .locals 5

    new-instance v0, Lcom/dchoc/collection/HashTable;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lcom/dchoc/collection/HashTable;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/items/ItemManager;->smItems:Lcom/dchoc/collection/HashTable;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/idead/items/Item;->TYPES:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/idead/items/ItemManager;->smItems:Lcom/dchoc/collection/HashTable;

    sget-object v2, Lcom/dchoc/idead/items/Item;->TYPES:[I

    aget v2, v2, v0

    new-instance v3, Ljava/util/Vector;

    const/16 v4, 0x30

    invoke-direct {v3, v4}, Ljava/util/Vector;-><init>(I)V

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/items/ItemManager;->loadData()V

    return-void
.end method

.method public static isItem(II)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static loadData()V
    .locals 3

    const v0, 0x1492d

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_0
    :try_start_0
    new-instance v1, Lcom/dchoc/idead/items/DecorationItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/DecorationItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const v0, 0x14927

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_1
    :try_start_1
    new-instance v1, Lcom/dchoc/idead/items/PaymentItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/PaymentItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const v0, 0x1492b

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_2
    :try_start_2
    new-instance v1, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/ConstructionItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    const v0, 0x1492f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_3
    :try_start_3
    new-instance v1, Lcom/dchoc/idead/items/ZombieItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/ZombieItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    const v0, 0x14930

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_4
    :try_start_4
    new-instance v1, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/DestructibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v0

    const v0, 0x14936

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_5
    :try_start_5
    new-instance v1, Lcom/dchoc/idead/items/AvatarItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/AvatarItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v0

    const v0, 0x14929

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_6
    :try_start_6
    new-instance v1, Lcom/dchoc/idead/items/EdibleItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/EdibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v0

    const v0, 0x14934

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_7
    :try_start_7
    new-instance v1, Lcom/dchoc/idead/items/WeaponItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/WeaponItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    move-exception v0

    const v0, 0x14928

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_8
    :try_start_8
    new-instance v1, Lcom/dchoc/idead/items/PlayerItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/PlayerItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_8

    :catch_8
    move-exception v0

    const v0, 0x14931

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_9
    :try_start_9
    new-instance v1, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/CollectibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_9

    :catch_9
    move-exception v0

    const v0, 0x1492a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_a
    :try_start_a
    new-instance v1, Lcom/dchoc/idead/items/FarmingItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/FarmingItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    goto :goto_a

    :catch_a
    move-exception v0

    const v0, 0x1492e

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_b
    :try_start_b
    new-instance v1, Lcom/dchoc/idead/items/FenceItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/FenceItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_b

    :catch_b
    move-exception v0

    const v0, 0x1492c

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_c
    :try_start_c
    new-instance v1, Lcom/dchoc/idead/items/CraftingItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/CraftingItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_c

    goto :goto_c

    :catch_c
    move-exception v0

    const v0, 0x14932

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_d
    :try_start_d
    new-instance v1, Lcom/dchoc/idead/items/GiftItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/GiftItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->addItem(Lcom/dchoc/idead/items/Item;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    goto :goto_d

    :catch_d
    move-exception v0

    const v0, 0x1491f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_e
    :try_start_e
    new-instance v1, Lcom/dchoc/idead/items/Collection;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/Collection;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_e

    goto :goto_e

    :catch_e
    move-exception v0

    return-void
.end method

.method public static numberOfCompletedCollections(Lcom/dchoc/idead/items/Collection;)I
    .locals 5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v3

    const/4 v0, 0x0

    aget v0, v3, v0

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v1

    const/4 v0, 0x1

    :goto_0
    array-length v4, v3

    if-ge v0, v4, :cond_0

    aget v4, v3, v0

    invoke-virtual {v2, v4}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method
