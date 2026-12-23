.class public Lcom/dchoc/idead/spawning/SpawningDefinition;
.super Ljava/lang/Object;


# static fields
.field public static final ID_INVALID:I = -0x1

.field public static final LOCATION_NONE:I = 0x98f

.field public static final SUBTYPE_BUSH:I = 0x7c7

.field public static final SUBTYPE_GRASS:I = 0x7c4

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_NPC:I = 0x7c6

.field public static final SUBTYPE_PAPER:I = 0x7c9

.field public static final SUBTYPE_RUBBLE:I = 0x7c5

.field public static final SUBTYPE_SEGWAY:I = 0x7cb

.field public static final SUBTYPE_TRASH:I = 0x71

.field public static final SUBTYPE_ZOMBIE:I = 0xad8


# instance fields
.field private mHealth:I

.field private mID:I

.field private mLocationID:I

.field private mManualExecution:Z

.field private mMaxAmount:S

.field private mMaxLevel:S

.field private mMaxPercentage:I

.field private mMinAmount:S

.field private mMinLevel:S

.field private mRequiredActiveMissionID:I

.field private mRequiredMissionID:I

.field private mRewardItems:[[I

.field private mRewardItemsType:I

.field private mSpawnID:I

.field private mSpawnInterval:I

.field private mSubType:I

.field private mTimestamp:J


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mHealth:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/spawning/SpawningDefinition;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method private calculateCurrentAmount()I
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects()[Ljava/util/Vector;

    move-result-object v3

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    sparse-switch v1, :sswitch_data_0

    move v2, v0

    :cond_0
    return v2

    :sswitch_0
    move v1, v0

    move v2, v0

    :goto_0
    aget-object v0, v3, v5

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    aget-object v0, v3, v5

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getSpawnID()I

    move-result v0

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    if-ne v0, v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :sswitch_1
    move v1, v0

    move v2, v0

    :goto_1
    aget-object v0, v3, v6

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    aget-object v0, v3, v6

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootObject;->getSpawnID()I

    move-result v0

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    if-ne v0, v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_1
        0x7c4 -> :sswitch_1
        0x7c5 -> :sswitch_1
        0x7c7 -> :sswitch_1
        0x7c9 -> :sswitch_1
        0xad8 -> :sswitch_0
    .end sparse-switch
.end method

.method private getMaxAmount()I
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->getLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    sparse-switch v1, :sswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :sswitch_0
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxGrass()I

    move-result v0

    goto :goto_0

    :sswitch_1
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxBrokenBush()I

    move-result v0

    goto :goto_0

    :sswitch_2
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxTrash()I

    move-result v0

    goto :goto_0

    :sswitch_3
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxZombie()I

    move-result v0

    goto :goto_0

    :sswitch_4
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxRubble()I

    move-result v0

    goto :goto_0

    :sswitch_5
    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxPaper()I

    move-result v0

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_2
        0x7c4 -> :sswitch_0
        0x7c5 -> :sswitch_4
        0x7c7 -> :sswitch_1
        0x7c9 -> :sswitch_5
        0xad8 -> :sswitch_3
    .end sparse-switch
.end method

.method private spawnObjects(ILcom/dchoc/idead/spawning/LocationDefinition;)V
    .locals 6

    const/4 v0, 0x0

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-gtz p1, :cond_2

    iget-short v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMinAmount:S

    iget-short v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxAmount:S

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result p1

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxPercentage:I

    if-lez v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->calculateCurrentAmount()I

    move-result v1

    invoke-direct {p0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->getMaxAmount()I

    move-result v2

    iget v3, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxPercentage:I

    mul-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x64

    add-int v3, v1, p1

    if-lt v3, v2, :cond_2

    sub-int p1, v2, v1

    :cond_2
    if-eqz p1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    iget v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getDestructible(I)Lcom/dchoc/idead/items/DestructibleItem;

    move-result-object v2

    :goto_1
    if-ge v0, p1, :cond_0

    invoke-virtual {p2, v2}, Lcom/dchoc/idead/spawning/LocationDefinition;->calculateTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v4, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItemsType:I

    iget-object v5, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItems:[[I

    invoke-static {v4, v5}, Lcom/dchoc/idead/items/ItemManager;->calculateItem(I[[I)Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/objects/LootObject;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mHealth:I

    if-eqz v4, :cond_3

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mHealth:I

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/objects/LootObject;->setHealth(I)V

    :cond_3
    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/objects/LootObject;->setSpawnID(I)V

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :sswitch_1
    iget v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getZombie(I)Lcom/dchoc/idead/items/ZombieItem;

    move-result-object v2

    :goto_2
    if-ge v0, p1, :cond_0

    invoke-virtual {p2, v2}, Lcom/dchoc/idead/spawning/LocationDefinition;->calculateTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v4, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItemsType:I

    iget-object v5, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItems:[[I

    invoke-static {v4, v5}, Lcom/dchoc/idead/items/ItemManager;->calculateItem(I[[I)Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/characters/ZombieCharacter;->setSpawnID(I)V

    invoke-virtual {v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    nop

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_0
        0x7c4 -> :sswitch_0
        0x7c5 -> :sswitch_0
        0x7c6 -> :sswitch_0
        0x7c7 -> :sswitch_0
        0x7c9 -> :sswitch_0
        0x7cb -> :sswitch_0
        0xad8 -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method public execute()Z
    .locals 3

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mLocationID:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/spawning/SpawningDefinition;->execute(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    :cond_0
    return v0
.end method

.method public execute(II)Z
    .locals 9

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mLocationID:I

    if-eq p2, v0, :cond_0

    const/16 v0, 0x98f

    if-ne p2, v0, :cond_0

    iget p2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mLocationID:I

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v3

    invoke-static {p2}, Lcom/dchoc/idead/spawning/SpawningManager;->getLocation(I)Lcom/dchoc/idead/spawning/LocationDefinition;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/spawning/LocationDefinition;->getGamefield()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-eq v0, v5, :cond_4

    :cond_1
    move v1, v2

    :cond_2
    :goto_0
    return v1

    :cond_3
    const/4 v0, -0x1

    if-eq v5, v0, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    const/16 v5, 0xad8

    if-ne v0, v5, :cond_5

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricScene;->updateAccessibleTiles()V

    :cond_5
    iget-wide v5, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_6

    iget-wide v5, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    invoke-static {v5, v6}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    long-to-int v0, v5

    iget v3, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnInterval:I

    div-int/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v3, 0x2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_1
    if-ge v2, v0, :cond_2

    invoke-direct {p0, p1, v4}, Lcom/dchoc/idead/spawning/SpawningDefinition;->spawnObjects(ILcom/dchoc/idead/spawning/LocationDefinition;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    move v0, v1

    goto :goto_1
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mID:I

    return v0
.end method

.method public getLocationID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mLocationID:I

    return v0
.end method

.method public getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    return-wide v0
.end method

.method public isActive()Z
    .locals 3

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mManualExecution:Z

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRequiredActiveMissionID:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRequiredActiveMissionID:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v1

    iget-short v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMinLevel:S

    if-ltz v2, :cond_3

    iget-short v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMinLevel:S

    if-gt v2, v1, :cond_0

    :cond_3
    iget-short v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxLevel:S

    if-ltz v2, :cond_4

    iget-short v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxLevel:S

    if-lt v2, v1, :cond_0

    :cond_4
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnInterval:I

    iget v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnInterval:I

    const v1, 0xea60

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnInterval:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMinAmount:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxAmount:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxPercentage:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mLocationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItemsType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRewardItems:[[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMinLevel:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mMaxLevel:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRequiredMissionID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mRequiredActiveMissionID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mManualExecution:Z

    return-void
.end method

.method public logicUpdate(I)I
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    :cond_0
    iget-wide v0, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v0

    iget v2, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnInterval:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    const/4 v0, 0x2

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public reset()Z
    .locals 6

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSubType:I

    sparse-switch v1, :sswitch_data_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :sswitch_0
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getSpawnID()I

    move-result v5

    if-ne v4, v5, :cond_1

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setHealth(I)V

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :sswitch_1
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    iget v4, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mSpawnID:I

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootObject;->getSpawnID()I

    move-result v5

    if-ne v4, v5, :cond_2

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/objects/LootObject;->setHealth(I)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_1
        0x7c4 -> :sswitch_1
        0x7c5 -> :sswitch_1
        0x7c6 -> :sswitch_1
        0x7c7 -> :sswitch_1
        0x7c9 -> :sswitch_1
        0xad8 -> :sswitch_0
    .end sparse-switch
.end method

.method public setTimestamp(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/spawning/SpawningDefinition;->mTimestamp:J

    return-void
.end method
