.class public Lcom/dchoc/idead/isometric/ObjectLoader;
.super Ljava/lang/Object;


# static fields
.field public static final VERSION_NUMBER:I = 0x67

.field private static mLastLoadedItemType:I

.field public static smLogLoading:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/isometric/ObjectLoader;->smLogLoading:Z

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/idead/isometric/ObjectLoader;->mLastLoadedItemType:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLastLoadedItemType()I
    .locals 1

    sget v0, Lcom/dchoc/idead/isometric/ObjectLoader;->mLastLoadedItemType:I

    return v0
.end method

.method public static load(Lcom/dchoc/toolkit/DChocByteArray;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v4, 0x0

    const/16 v2, 0x32

    const/4 v5, 0x0

    const/4 v3, 0x1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v7

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/idead/isometric/ObjectLoader;->mLastLoadedItemType:I

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v6

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/dchoc/toolkit/DChocByteArray;->skip(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    if-ne v0, v2, :cond_2

    move-object v0, v1

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    if-eqz v6, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isHideAtNeighbor()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/dchoc/toolkit/DChocByteArray;->skip(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v8

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v9

    sput v8, Lcom/dchoc/idead/isometric/ObjectLoader;->mLastLoadedItemType:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v10

    invoke-virtual {v7, v0, v10}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    :goto_1
    packed-switch v8, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v2

    invoke-virtual {v7, v1, v5, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FFI)Lcom/dchoc/idead/objects/ConstructionObject;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/objects/ConstructionObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->setClicks(I)V

    goto :goto_0

    :pswitch_1
    check-cast v1, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v7, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createFence(Lcom/dchoc/idead/items/FenceItem;FF)Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/objects/FenceObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FenceObject;->setHealth(I)V

    goto :goto_0

    :pswitch_2
    check-cast v1, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {v7, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createDecoration(Lcom/dchoc/idead/items/DecorationItem;FF)Lcom/dchoc/idead/objects/DecorationObject;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/objects/DecorationObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/DecorationObject;->setRotation(I)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    if-eqz v6, :cond_4

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v7, v4, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v7, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    const/4 v1, 0x2

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-static/range {v0 .. v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {v7, v1, v2, v0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    goto/16 :goto_0

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-ne v1, v2, :cond_5

    :goto_2
    invoke-virtual {v7, v1, v5, v0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    goto/16 :goto_0

    :cond_5
    const/4 v3, 0x0

    goto :goto_2

    :pswitch_4
    check-cast v1, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v7, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    move-result-object v1

    invoke-virtual {v1, v9}, Lcom/dchoc/idead/objects/LootObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/objects/LootObject;->setHealth(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    :goto_3
    invoke-virtual {v1, v0}, Lcom/dchoc/idead/objects/LootObject;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/objects/LootObject;->setSpawnID(I)V

    goto/16 :goto_0

    :cond_6
    move-object v0, v4

    goto :goto_3

    :pswitch_5
    check-cast v1, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v7, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/characters/ZombieCharacter;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHealth(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v4

    :cond_7
    invoke-virtual {v0, v4}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setSpawnID(I)V

    goto/16 :goto_0

    :pswitch_6
    check-cast v1, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v7, v1, v5, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createFarming(Lcom/dchoc/idead/items/FarmingItem;FF)Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/objects/FarmingObject;->setID(I)V

    invoke-static {p0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setTimestamp(J)V

    invoke-static {p0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setDestructTimestamp(J)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setRevived(Z)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setHarvested(Z)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setDestroyed(Z)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setAttacked(Z)V

    goto/16 :goto_0

    :cond_8
    move v0, v5

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_3
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_6
    .end packed-switch
.end method

.method public static loadUncompressed(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v12, -0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v5

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v6

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v7

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v8

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v9

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v10

    invoke-static {v7, v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-eq v10, v12, :cond_2

    invoke-static {v10}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v10

    invoke-virtual {v10}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v10

    if-eqz v10, :cond_0

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v10

    add-int/2addr v10, v1

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v11

    if-ge v10, v11, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v10

    add-int/2addr v1, v10

    :cond_3
    invoke-virtual {v4, v3, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    move v3, v2

    move v2, v1

    :goto_1
    sparse-switch v7, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isHideAtNeighbor()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isZombie()Z

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v4, v1, v3, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/dchoc/idead/characters/ZombieCharacter;->setID(I)V

    if-ltz v9, :cond_5

    invoke-virtual {v1, v9}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHealth(I)V

    :cond_5
    :goto_2
    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getRewardExtraType()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getRewardExtraItems()[[I

    move-result-object v3

    if-eq v2, v12, :cond_0

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getRewardExtraType()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getRewardExtraItems()[[I

    move-result-object v0

    invoke-static {v2, v0}, Lcom/dchoc/idead/items/ItemManager;->calculateItem(I[[I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/isometric/IsometricObject;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_0

    :sswitch_1
    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    const/4 v1, 0x0

    invoke-virtual {v4, v0, v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FFI)Lcom/dchoc/idead/objects/ConstructionObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/ConstructionObject;->setID(I)V

    goto :goto_0

    :sswitch_2
    check-cast v0, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v4, v0, v3, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createFence(Lcom/dchoc/idead/items/FenceItem;FF)Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/FenceObject;->setID(I)V

    if-ltz v9, :cond_0

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/objects/FenceObject;->setHealth(I)V

    goto/16 :goto_0

    :sswitch_3
    check-cast v0, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {v4, v0, v3, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createDecoration(Lcom/dchoc/idead/items/DecorationItem;FF)Lcom/dchoc/idead/objects/DecorationObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/DecorationObject;->setID(I)V

    goto/16 :goto_0

    :sswitch_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v4, v0, v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v4, v0, v3, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/dchoc/idead/objects/LootObject;->setID(I)V

    if-ltz v9, :cond_5

    invoke-virtual {v1, v9}, Lcom/dchoc/idead/objects/LootObject;->setHealth(I)V

    goto :goto_2

    :sswitch_5
    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v4, v0, v3, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createFarming(Lcom/dchoc/idead/items/FarmingItem;FF)Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/FarmingObject;->setID(I)V

    if-ltz v8, :cond_0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    const v3, 0xea60

    mul-int/2addr v3, v8

    int-to-long v3, v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setTimestamp(J)V

    goto/16 :goto_0

    :cond_7
    move v3, v2

    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x32 -> :sswitch_0
        0x93 -> :sswitch_1
        0x195 -> :sswitch_3
        0x345 -> :sswitch_4
        0x450 -> :sswitch_2
        0x62f -> :sswitch_5
    .end sparse-switch
.end method

.method public static save(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/toolkit/DChocByteArray;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->getSize()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v0

    :goto_1
    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :goto_2
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->getSize()I

    move-result v0

    sub-int/2addr v0, v3

    return v0

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getClicks()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    goto :goto_2

    :pswitch_1
    check-cast p0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    goto :goto_2

    :pswitch_2
    check-cast p0, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/DecorationObject;->getRotation()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    goto :goto_2

    :pswitch_3
    check-cast p0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    goto :goto_2

    :pswitch_4
    check-cast p0, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->getHealth()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    invoke-virtual {p1, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootObject;->getSpawnID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    goto :goto_2

    :pswitch_5
    check-cast p0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getHealth()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_5

    :goto_3
    invoke-virtual {p1, v2}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getRewardItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    :cond_4
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getSpawnID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    goto/16 :goto_2

    :cond_5
    move v2, v1

    goto :goto_3

    :pswitch_6
    check-cast p0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->getTimestamp()J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->getDestructTimestamp()J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isRevived()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isHarvested()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isAttacked()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_3
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_6
    .end packed-switch
.end method
