.class public Lcom/dchoc/idead/missions/MissionSetup;
.super Ljava/lang/Object;


# static fields
.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_SPAWN_ITEM:I = 0x984

.field public static final TYPE_SPAWN_ZOMBIE:I = 0x980


# instance fields
.field protected mAmount:I

.field protected mID:I

.field protected mLocationID:I

.field protected mMissionID:I

.field protected mSpawningID:I

.field protected mType:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mAmount:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/missions/MissionSetup;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public execute()Z
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mType:I

    const/16 v1, 0x980

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mType:I

    const/16 v1, 0x984

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mSpawningID:I

    invoke-static {v0}, Lcom/dchoc/idead/spawning/SpawningManager;->getSpawning(I)Lcom/dchoc/idead/spawning/SpawningDefinition;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/dchoc/idead/missions/MissionSetup;->mAmount:I

    iget v2, p0, Lcom/dchoc/idead/missions/MissionSetup;->mLocationID:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/spawning/SpawningDefinition;->execute(II)Z

    move-result v0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mID:I

    return v0
.end method

.method public getMissionID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mMissionID:I

    return v0
.end method

.method public getSpawningID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mSpawningID:I

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mMissionID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mAmount:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mSpawningID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mLocationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    return-void
.end method

.method public reset()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mType:I

    const/16 v1, 0x980

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mType:I

    const/16 v1, 0x984

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/missions/MissionSetup;->mSpawningID:I

    invoke-static {v0}, Lcom/dchoc/idead/spawning/SpawningManager;->getSpawning(I)Lcom/dchoc/idead/spawning/SpawningDefinition;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/spawning/SpawningDefinition;->reset()Z

    :cond_1
    return-void
.end method
