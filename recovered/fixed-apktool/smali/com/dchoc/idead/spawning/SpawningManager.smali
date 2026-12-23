.class public Lcom/dchoc/idead/spawning/SpawningManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_ACTIVE_SPAWNINGS_CAPACITY:I = 0x8

.field public static final INITIAL_LOCATIONS_CAPACITY:I = 0x20

.field public static final INITIAL_SPAWNINGS_CAPACITY:I = 0x40

.field private static smActiveSpawnings:Ljava/util/Vector;

.field private static smLocations:Lcom/dchoc/collection/HashTable;

.field private static smSpawnings:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getActiveSpawnings()Ljava/util/Vector;
    .locals 3

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smActiveSpawnings:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/spawning/SpawningDefinition;

    invoke-virtual {v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->isActive()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/idead/spawning/SpawningManager;->smActiveSpawnings:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smActiveSpawnings:Ljava/util/Vector;

    return-object v0
.end method

.method public static getLocation(I)Lcom/dchoc/idead/spawning/LocationDefinition;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smLocations:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/HashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/spawning/LocationDefinition;

    return-object v0
.end method

.method public static getSpawning(I)Lcom/dchoc/idead/spawning/SpawningDefinition;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/spawning/SpawningDefinition;

    invoke-virtual {v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->getID()I

    move-result v2

    if-ne v2, p0, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static getSpawnings()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    return-object v0
.end method

.method public static init()V
    .locals 4

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smActiveSpawnings:Ljava/util/Vector;

    new-instance v0, Lcom/dchoc/collection/HashTable;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lcom/dchoc/collection/HashTable;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smLocations:Lcom/dchoc/collection/HashTable;

    const v0, 0x1494b

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_0
    :try_start_0
    new-instance v1, Lcom/dchoc/idead/spawning/SpawningDefinition;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const v0, 0x1494c

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_1
    :try_start_1
    new-instance v1, Lcom/dchoc/idead/spawning/LocationDefinition;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/spawning/LocationDefinition;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/spawning/SpawningManager;->smLocations:Lcom/dchoc/collection/HashTable;

    invoke-virtual {v1}, Lcom/dchoc/idead/spawning/LocationDefinition;->getID()I

    move-result v3

    invoke-virtual {v2, v3, v1}, Lcom/dchoc/collection/HashTable;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    return-void
.end method

.method public static logicUpdate(I)I
    .locals 7

    const/4 v3, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v4}, Lcom/dchoc/idead/GameEngine;->isLoadingHome()Z

    move-result v0

    if-nez v0, :cond_6

    const/4 v1, 0x0

    move v2, v3

    :goto_0
    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_5

    sget-object v0, Lcom/dchoc/idead/spawning/SpawningManager;->smSpawnings:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/spawning/SpawningDefinition;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->logicUpdate(I)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_7

    invoke-virtual {v4}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    sget v5, Lcom/dchoc/DCiDead;->spawnCounter:I

    add-int/lit8 v5, v5, 0x1

    sput v5, Lcom/dchoc/DCiDead;->spawnCounter:I

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->spawnBossWeakZombie()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->resetSpawnCounter()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createBossWeakZombie()V

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->spawnPages()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Lcom/dchoc/DCiDead;->resetSpawnCounter()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createPages()V

    :cond_1
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->spawnBossVendorZombie()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {}, Lcom/dchoc/DCiDead;->resetSpawnCounter()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createBossVendorZombie()V

    :cond_2
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->spawnHillBillyZombie()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-static {}, Lcom/dchoc/DCiDead;->resetSpawnCounter()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createHillBillyZombie()V

    :cond_3
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->spawnMilitaryZombie()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static {}, Lcom/dchoc/DCiDead;->resetSpawnCounter()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createMilitaryZombie()V

    :cond_4
    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/dchoc/idead/spawning/SpawningDefinition;->execute()Z

    :cond_6
    return v3

    :cond_7
    move-object v0, v1

    goto :goto_1
.end method
