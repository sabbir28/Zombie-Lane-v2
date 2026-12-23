.class public Lcom/dchoc/idead/missions/ObjectiveEvent;
.super Ljava/lang/Object;


# instance fields
.field private mDelay:I

.field private mEventParamters:[I

.field private mEventType:I

.field private mMissionID:I

.field private mTarget:I

.field private mType:I

.field private mValue:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mMissionID:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/missions/ObjectiveEvent;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 5

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    iget v1, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mDelay:I

    iget v2, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mEventType:I

    iget-object v3, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mEventParamters:[I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    return-void
.end method

.method public getMissionID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mMissionID:I

    return v0
.end method

.method public getTarget()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mTarget:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mType:I

    return v0
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mValue:I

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

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mMissionID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mValue:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mTarget:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mEventType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mEventParamters:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/ObjectiveEvent;->mDelay:I

    return-void
.end method
