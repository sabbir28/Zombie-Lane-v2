.class public abstract Lcom/dchoc/idead/places/Place;
.super Ljava/lang/Object;


# instance fields
.field private mGamefieldRID:I

.field private mProfile:Lcom/dchoc/idead/player/NeighborProfile;

.field private mRecordStore:Ljava/lang/String;

.field private mVisitTime:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IIILjava/lang/String;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p4, p0, Lcom/dchoc/idead/places/Place;->mGamefieldRID:I

    iput-object p5, p0, Lcom/dchoc/idead/places/Place;->mRecordStore:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v2, "1"

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object v1, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    iput-object v0, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    iget-object v0, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    iget-object v0, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, p3}, Lcom/dchoc/idead/player/NeighborProfile;->setLevel(I)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J

    invoke-virtual {p0}, Lcom/dchoc/idead/places/Place;->loadData()V

    return-void
.end method


# virtual methods
.method public getNeighborProfile()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public loadData()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/places/Place;->mRecordStore:Ljava/lang/String;

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/NeighborProfile;->load(Lcom/dchoc/toolkit/DChocByteArray;)Z

    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-static {v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsTime(J)V

    invoke-static {v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public loadScene()Z
    .locals 11

    const-wide/32 v9, 0x5265c00

    const-wide/16 v5, 0x0

    const/16 v8, 0x7b

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->removeAllObjects()V

    iget v1, p0, Lcom/dchoc/idead/places/Place;->mGamefieldRID:I

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    invoke-static {v1, v0, v2}, Lcom/dchoc/idead/isometric/SceneLoader;->load(Lcom/dchoc/toolkit/DChocByteArray;ZI)Z

    move-result v1

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsTime()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-eqz v1, :cond_1

    invoke-static {v3, v4}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v3

    cmp-long v1, v3, v9

    if-ltz v1, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    :cond_2
    iget-wide v3, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    iget-wide v3, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J

    invoke-static {v3, v4}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v3

    cmp-long v1, v3, v9

    if-ltz v1, :cond_4

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getVisitingRewards()Lcom/dchoc/idead/player/VisitingRewards;

    move-result-object v1

    iget-object v3, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/player/VisitingRewards;->getXpReward()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v5

    invoke-virtual {v1}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v6

    invoke-virtual {v1}, Lcom/dchoc/idead/player/VisitingRewards;->getDuctTapeReward()I

    move-result v7

    invoke-static {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUD;->showVisitNeighbor(Ljava/lang/String;IIII)V

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->addVisitingRewards(Lcom/dchoc/idead/player/VisitingRewards;)V

    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v1

    invoke-static {v8, v1, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v1, 0x50

    invoke-static {v8, v1, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getMissionSetups()Ljava/util/Vector;

    move-result-object v3

    move v1, v0

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getMissionID()I

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getSpawningID()I

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/spawning/SpawningManager;->getSpawning(I)Lcom/dchoc/idead/spawning/SpawningDefinition;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/spawning/SpawningDefinition;->getLocationID()I

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/spawning/SpawningManager;->getLocation(I)Lcom/dchoc/idead/spawning/LocationDefinition;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/spawning/LocationDefinition;->getGamefield()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v5}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v5

    if-ne v4, v5, :cond_5

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->addDelayedMissionSetup(Lcom/dchoc/idead/missions/MissionSetup;)V

    :cond_5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_6
    move v0, v2

    goto/16 :goto_0
.end method

.method public returnHome()V
    .locals 0

    invoke-virtual {p0}, Lcom/dchoc/idead/places/Place;->saveData()V

    return-void
.end method

.method public saveData()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->save()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->save()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "RMS_MISSIONS"

    invoke-static {v2, v1, v3}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_0
    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsTime()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    iget-wide v1, p0, Lcom/dchoc/idead/places/Place;->mVisitTime:J

    invoke-static {v1, v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    iget-object v1, p0, Lcom/dchoc/idead/places/Place;->mRecordStore:Ljava/lang/String;

    invoke-static {v1, v0, v3}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    return-void
.end method
