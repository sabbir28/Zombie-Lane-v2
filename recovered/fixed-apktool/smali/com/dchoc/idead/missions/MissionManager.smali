.class public Lcom/dchoc/idead/missions/MissionManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_ACHIEVEMENTS_CAPACITY:I = 0x10

.field public static final INITIAL_ACTIVE_MISSIONS_CAPACITY:I = 0x10

.field public static final INITIAL_DELAYED_MISSION_SETUPS_CAPACITY:I = 0x8

.field public static final INITIAL_MISSIONS_CAPACITY:I = 0x80

.field public static final INITIAL_MISSION_EVENTS_CAPACITY:I = 0x20

.field public static final INITIAL_MISSION_SETUPS_CAPACITY:I = 0x60

.field public static final INITIAL_NO_RESET_OBJECTIVES:I = 0x20

.field public static final INITIAL_OBJECTIVES_CAPACITY:I = 0x100

.field public static final INITIAL_SURVIVAL_TIPS_CAPACITY:I = 0x20

.field public static final LEADERBOARD_KILLED_ZOMBIES:Ljava/lang/String; = "zombieskilled"

.field public static final RMS_MISSIONS:Ljava/lang/String; = "RMS_MISSIONS"

.field public static final RMS_MISSIONS_BACKUP_V1:Ljava/lang/String; = "RMS_MISSION_BACKUP_V1"

.field public static final RMS_MISSIONS_BACKUP_V2:Ljava/lang/String; = "RMS_MISSION_BACKUP_V2"

.field public static final RMS_MISSIONS_BACKUP_V3:Ljava/lang/String; = "RMS_MISSION_BACKUP_V3"

.field public static final RMS_MISSIONS_DBG_BACKUP:Ljava/lang/String; = "RMS_MISSIONS_DBG_BACKUP"

.field private static smAchievements:Ljava/util/Vector;

.field private static smActiveMissions:Ljava/util/Vector;

.field private static smDelayedMissionSetups:Ljava/util/Vector;

.field public static smKilledZombies:I

.field private static smMissionEvents:Ljava/util/Vector;

.field private static smMissionSetups:Ljava/util/Vector;

.field private static smMissions:Ljava/util/Vector;

.field private static smNoResetObjectives:Ljava/util/Vector;

.field private static smObjectives:Ljava/util/Vector;

.field private static smSurvivalTips:Ljava/util/Vector;

.field public static smUpdateNewMissions:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addActiveMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 2

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x8f0

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->tutorialMissionActivated(Lcom/dchoc/idead/missions/Mission;)V

    goto :goto_0
.end method

.method public static addDelayedMissionSetup(Lcom/dchoc/idead/missions/MissionSetup;)V
    .locals 3

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/MissionSetup;->getID()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getID()I

    move-result v0

    if-eq v2, v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static getAchievement(I)Lcom/dchoc/idead/missions/Achievement;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getID()I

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

.method public static getAchivements()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    return-object v0
.end method

.method public static getActiveMissions()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    return-object v0
.end method

.method public static getMission(I)Lcom/dchoc/idead/missions/Mission;
    .locals 4

    const/4 v2, 0x0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v3

    if-eq v3, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public static getMissionEvents()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionEvents:Ljava/util/Vector;

    return-object v0
.end method

.method public static getMissionSetup(I)Lcom/dchoc/idead/missions/MissionSetup;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getID()I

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

.method public static getMissionSetups()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionSetups:Ljava/util/Vector;

    return-object v0
.end method

.method public static getMissions()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    return-object v0
.end method

.method public static getObjective(I)Lcom/dchoc/idead/missions/MissionObjective;
    .locals 4

    const/4 v2, 0x0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v3

    if-eq v3, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public static getObjectives()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smObjectives:Ljava/util/Vector;

    return-object v0
.end method

.method public static getSurvivalTips()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smSurvivalTips:Ljava/util/Vector;

    return-object v0
.end method

.method public static init()V
    .locals 4

    const/16 v3, 0x10

    const/16 v2, 0x20

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x60

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionSetups:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smObjectives:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smSurvivalTips:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissionEvents:Ljava/util/Vector;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/missions/MissionManager;->smUpdateNewMissions:Z

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->loadData()V

    return-void
.end method

.method public static isActive(I)Z
    .locals 3

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    if-ne v0, p0, :cond_1

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static load()V
    .locals 8

    const/4 v7, 0x2

    const/4 v0, 0x0

    const-string v1, "RMS_MISSIONS"

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v3

    move v1, v0

    :goto_1
    if-ge v1, v3, :cond_5

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/dchoc/idead/missions/Mission;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v4}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v5

    if-ne v5, v7, :cond_2

    sget-object v5, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v5, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {v4}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_3

    invoke-virtual {v4}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v5

    if-ne v5, v7, :cond_4

    invoke-virtual {v4}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v5

    const/16 v6, 0x8f4

    if-eq v5, v6, :cond_3

    invoke-virtual {v4}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v5

    const/16 v6, 0xbc0

    if-ne v5, v6, :cond_4

    :cond_3
    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/dchoc/hud/HUDMissions;->addMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v3

    move v1, v0

    :goto_2
    if-ge v1, v3, :cond_6

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/missions/MissionManager;->getAchievement(I)Lcom/dchoc/idead/missions/Achievement;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/dchoc/idead/missions/Achievement;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/missions/MissionManager;->smKilledZombies:I

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v3

    move v1, v0

    :goto_3
    if-ge v1, v3, :cond_7

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/missions/MissionManager;->getMissionSetup(I)Lcom/dchoc/idead/missions/MissionSetup;

    move-result-object v4

    sget-object v5, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v5, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_7
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v3

    move v1, v0

    :goto_4
    if-ge v1, v3, :cond_8

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v4

    invoke-static {v4}, Lcom/dchoc/idead/spawning/SpawningManager;->getSpawning(I)Lcom/dchoc/idead/spawning/SpawningDefinition;

    move-result-object v4

    invoke-static {v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/idead/spawning/SpawningDefinition;->setTimestamp(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    :goto_5
    if-ge v0, v1, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v3

    invoke-static {v3}, Lcom/dchoc/idead/missions/MissionManager;->getObjective(I)Lcom/dchoc/idead/missions/MissionObjective;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/dchoc/idead/missions/MissionObjective;->load(Lcom/dchoc/toolkit/DChocByteArray;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :catch_0
    move-exception v0

    goto/16 :goto_0
.end method

.method public static loadData()V
    .locals 5

    const v0, 0x14938

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :cond_0
    :goto_0
    :try_start_0
    new-instance v1, Lcom/dchoc/idead/missions/Mission;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/Mission;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v2

    const/16 v3, 0x95f

    if-ne v2, v3, :cond_0

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smSurvivalTips:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_1
    const v0, 0x1493e

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_2
    :try_start_1
    new-instance v1, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/MissionObjective;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/MissionObjective;->isResetCounter()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smObjectives:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/MissionObjective;->getMissionID()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/dchoc/idead/missions/Mission;->addObjective(Lcom/dchoc/idead/missions/MissionObjective;)V
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_9

    goto :goto_2

    :catch_1
    move-exception v0

    :goto_3
    const v0, 0x1493a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_4
    :try_start_2
    new-instance v1, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/MissionSetup;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smMissionSetups:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_a

    goto :goto_4

    :catch_2
    move-exception v0

    :goto_5
    const v0, 0x1493c

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_6
    :try_start_3
    new-instance v1, Lcom/dchoc/idead/missions/MissionEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/dchoc/idead/missions/MissionEvent;-><init>(Lcom/dchoc/toolkit/DChocByteArray;Z)V

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smMissionEvents:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_b

    goto :goto_6

    :catch_3
    move-exception v0

    :goto_7
    const v0, 0x1493d

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_8
    :try_start_4
    new-instance v1, Lcom/dchoc/idead/missions/MissionEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/dchoc/idead/missions/MissionEvent;-><init>(Lcom/dchoc/toolkit/DChocByteArray;Z)V

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smMissionEvents:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_c

    goto :goto_8

    :catch_4
    move-exception v0

    :goto_9
    const v0, 0x1493f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_a
    :try_start_5
    new-instance v1, Lcom/dchoc/idead/missions/ObjectiveEvent;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/ObjectiveEvent;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/ObjectiveEvent;->getMissionID()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/ObjectiveEvent;->getType()I

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/ObjectiveEvent;->getValue()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/idead/missions/Mission;->getObjectiveByType(II)Lcom/dchoc/idead/missions/MissionObjective;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/dchoc/idead/missions/MissionObjective;->addProgressEvent(Lcom/dchoc/idead/missions/ObjectiveEvent;)V
    :try_end_5
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_d

    goto :goto_a

    :catch_5
    move-exception v0

    :goto_b
    const v0, 0x14919

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_c
    :try_start_6
    new-instance v1, Lcom/dchoc/idead/missions/Achievement;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/Achievement;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v2, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_e

    goto :goto_c

    :catch_6
    move-exception v0

    :goto_d
    const v0, 0x1491a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_e
    :try_start_7
    new-instance v1, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/missions/AchievementObjective;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/AchievementObjective;->getAchievementID()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getAchievement(I)Lcom/dchoc/idead/missions/Achievement;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/dchoc/idead/missions/Achievement;->addObjective(Lcom/dchoc/idead/missions/AchievementObjective;)V
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_f

    goto :goto_e

    :catch_7
    move-exception v0

    :goto_f
    return-void

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_3

    :catch_a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_5

    :catch_b
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_7

    :catch_c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9

    :catch_d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_b

    :catch_e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_d

    :catch_f
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_f
.end method

.method public static logicUpdate(I)I
    .locals 5

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_8

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/missions/Mission;->logicUpdate(I)I

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getTimeLeft()I

    move-result v4

    if-gez v4, :cond_3

    :cond_0
    :goto_1
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getTimeLeft()I

    move-result v1

    if-gez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->executeExpirationEvent()V

    :goto_2
    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v1

    const/16 v3, 0x95f

    if-ne v1, v3, :cond_5

    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDMissions;->addMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_1
    :goto_3
    move v1, v2

    :goto_4
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->execute()Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-static {v1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :cond_2
    return v2

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->collectRewards()V

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->executeOutroEvents()V

    goto :goto_2

    :cond_5
    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDMissions;->removeMission(Lcom/dchoc/idead/missions/Mission;)V

    goto :goto_3

    :cond_6
    sget-boolean v0, Lcom/dchoc/idead/missions/MissionManager;->smUpdateNewMissions:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->updateNewMissions()V

    sput-boolean v2, Lcom/dchoc/idead/missions/MissionManager;->smUpdateNewMissions:Z

    goto :goto_3

    :cond_7
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4

    :cond_8
    move-object v0, v3

    goto :goto_1
.end method

.method public static removeActiveMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 2

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x8f0

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->tutorialMissionCompleted(Lcom/dchoc/idead/missions/Mission;)V

    goto :goto_0
.end method

.method private static reportLeaderboardProgress(I)V
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;

    move-result-object v0

    const-string/jumbo v1, "zombieskilled"

    invoke-virtual {v0, v1, p0}, Lcom/dchoc/idead/social/SocialGameCenter;->reportScore(Ljava/lang/String;I)V

    return-void
.end method

.method public static save()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 7

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/missions/Mission;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    move v1, v2

    :goto_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getID()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/missions/Achievement;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    sget v0, Lcom/dchoc/idead/missions/MissionManager;->smKilledZombies:I

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    move v1, v2

    :goto_2
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smDelayedMissionSetups:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getID()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/spawning/SpawningManager;->getActiveSpawnings()Ljava/util/Vector;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    move v1, v2

    :goto_3
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/spawning/SpawningDefinition;

    invoke-virtual {v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->getID()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->getTimestamp()J

    move-result-wide v5

    invoke-static {v5, v6, v3}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_3
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    :goto_4
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v1

    invoke-virtual {v3, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/missions/MissionObjective;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4
    return-object v3
.end method

.method public static setUpdateNewMissions()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/missions/MissionManager;->smUpdateNewMissions:Z

    return-void
.end method

.method public static updateCounter(III)V
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0, p1, p2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(IIII)V

    return-void
.end method

.method public static updateCounter(IIII)V
    .locals 3

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v1, v2

    :goto_1
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smNoResetObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/dchoc/idead/missions/MissionObjective;->updateCounter(IIII)Z

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_2
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smActiveMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/dchoc/idead/missions/Mission;->updateCounters(IIII)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_3
    :goto_3
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smAchievements:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/dchoc/idead/missions/Achievement;->updateCounters(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/16 v0, 0x50

    if-ne p2, v0, :cond_0

    sget v0, Lcom/dchoc/idead/missions/MissionManager;->smKilledZombies:I

    add-int/2addr v0, p3

    sput v0, Lcom/dchoc/idead/missions/MissionManager;->smKilledZombies:I

    sget v0, Lcom/dchoc/idead/missions/MissionManager;->smKilledZombies:I

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->reportLeaderboardProgress(I)V

    goto :goto_0
.end method

.method private static updateNewMissions()V
    .locals 9

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    sget-object v0, Lcom/dchoc/idead/missions/MissionManager;->smMissions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getRequiredLevel()I

    move-result v3

    if-le v3, v4, :cond_1

    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getRequiredMissions()[I

    move-result-object v5

    if-eqz v5, :cond_7

    move v3, v2

    :goto_2
    array-length v6, v5

    if-ge v3, v6, :cond_7

    aget v6, v5, v3

    invoke-static {v6}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v7

    const/4 v8, 0x3

    if-eq v7, v8, :cond_5

    :cond_2
    if-nez v6, :cond_3

    const-string v6, "MissionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid required mission "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v3, v5, v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/dchoc/idead/Logger;->message(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 v3, 0x1

    :goto_3
    if-nez v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->activate()V

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v3

    const/16 v5, 0x8f4

    if-eq v3, v5, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v3

    const/16 v5, 0xbc0

    if-ne v3, v5, :cond_0

    :cond_4
    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDMissions;->addMission(Lcom/dchoc/idead/missions/Mission;)V

    goto :goto_1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    return-void

    :cond_7
    move v3, v2

    goto :goto_3
.end method
