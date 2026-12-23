.class public Lcom/dchoc/idead/missions/MissionEvent;
.super Ljava/lang/Object;


# instance fields
.field private mDelay:I

.field private mEventParamters:[I

.field private mEventType:I

.field private mMissionID:I

.field private mMissionType:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionID:I

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionType:I

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/idead/missions/MissionEvent;->loadData(Lcom/dchoc/toolkit/DChocByteArray;Z)V

    return-void
.end method


# virtual methods
.method public execute(Lcom/dchoc/idead/missions/Mission;)V
    .locals 4

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    iget v1, p0, Lcom/dchoc/idead/missions/MissionEvent;->mDelay:I

    iget v2, p0, Lcom/dchoc/idead/missions/MissionEvent;->mEventType:I

    iget-object v3, p0, Lcom/dchoc/idead/missions/MissionEvent;->mEventParamters:[I

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    return-void
.end method

.method public getMissionID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionID:I

    return v0
.end method

.method public getMissionType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionType:I

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionType:I

    :goto_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mEventType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mEventParamters:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mDelay:I

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionEvent;->mMissionID:I

    goto :goto_0
.end method
