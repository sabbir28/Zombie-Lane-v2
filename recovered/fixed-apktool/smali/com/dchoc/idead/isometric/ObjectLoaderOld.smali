.class public Lcom/dchoc/idead/isometric/ObjectLoaderOld;
.super Ljava/lang/Object;


# static fields
.field public static final VERSION_NUMBER:I = 0x64


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v7

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v5

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v6

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v8

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v4

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v9

    invoke-static {v8, v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Old object loader doesn\'t support new items"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-virtual {v7, v4, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v9

    if-eqz v9, :cond_b

    invoke-virtual {v9}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v4

    invoke-virtual {v9}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v2

    :goto_0
    sparse-switch v8, :sswitch_data_0

    :cond_1
    :goto_1
    return-void

    :sswitch_0
    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v7, v0, v4, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FFI)Lcom/dchoc/idead/objects/ConstructionObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/ConstructionObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/ConstructionObject;->setClicks(I)V

    goto :goto_1

    :sswitch_1
    check-cast v0, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v7, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createFence(Lcom/dchoc/idead/items/FenceItem;FF)Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/FenceObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FenceObject;->setHealth(I)V

    goto :goto_1

    :sswitch_2
    check-cast v0, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {v7, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createDecoration(Lcom/dchoc/idead/items/DecorationItem;FF)Lcom/dchoc/idead/objects/DecorationObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/DecorationObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/DecorationObject;->setRotation(I)V

    goto :goto_1

    :sswitch_3
    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0x345

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v7, v0, v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v5, :cond_4

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v7, v1, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {v7, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    const/4 v1, 0x2

    const/16 v2, 0x32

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

    goto/16 :goto_1

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-ne v0, v1, :cond_5

    :goto_2
    invoke-virtual {v7, v0, v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    goto/16 :goto_1

    :cond_5
    const/4 v3, 0x0

    goto :goto_2

    :sswitch_4
    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    if-eqz v5, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isHideAtNeighbor()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    :cond_6
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    goto/16 :goto_1

    :cond_7
    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isZombie()Z

    move-result v3

    if-eqz v3, :cond_9

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v7, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;

    move-result-object v2

    invoke-virtual {v2, v6}, Lcom/dchoc/idead/characters/ZombieCharacter;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v0

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHealth(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    :goto_3
    invoke-virtual {v2, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->setSpawnID(I)V

    goto/16 :goto_1

    :cond_8
    move-object v0, v1

    goto :goto_3

    :cond_9
    invoke-virtual {v7, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/LootObject;->setID(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/objects/LootObject;->setHealth(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    :cond_a
    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/LootObject;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/LootObject;->setSpawnID(I)V

    goto/16 :goto_1

    :sswitch_5
    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v7, v0, v4, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createFarming(Lcom/dchoc/idead/items/FarmingItem;FF)Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/objects/FarmingObject;->setID(I)V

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

    goto/16 :goto_1

    :cond_b
    move v4, v2

    goto/16 :goto_0

    :sswitch_data_0
    .sparse-switch
        0x32 -> :sswitch_4
        0x93 -> :sswitch_0
        0x195 -> :sswitch_2
        0x345 -> :sswitch_3
        0x450 -> :sswitch_1
        0x62f -> :sswitch_5
    .end sparse-switch
.end method

.method public static readCrash(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    return-void
.end method

.method public static writeCrash(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    return-void
.end method
