.class public Lcom/dchoc/idead/missions/MissionObjective;
.super Lcom/dchoc/idead/missions/Counter;


# static fields
.field public static final ID_INVALID:I = -0x1

.field public static final INITIAL_EVENTS_CAPACITY:I = 0x2


# instance fields
.field protected mCompleted:Z

.field protected mConsumed:Z

.field protected mDescriptionTextID:I

.field protected mID:I

.field protected mIconAnimationID:I

.field protected mJustCompleted:Z

.field protected mMissionID:I

.field protected mProgressEvents:Ljava/util/Vector;

.field protected mPurchased:Z

.field protected mResetCounter:Z

.field protected mUnlockCurrency:I

.field protected mUnlockPrice:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/dchoc/idead/missions/Counter;-><init>()V

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCompleted:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mJustCompleted:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mConsumed:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mIconAnimationID:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/missions/MissionObjective;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method private updateProgress(I)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    if-eqz v0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/ObjectiveEvent;

    iget v2, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCounter:I

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/ObjectiveEvent;->getTarget()I

    move-result v3

    if-lt v2, v3, :cond_2

    iget v2, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCounter:I

    sub-int/2addr v2, p1

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/ObjectiveEvent;->getTarget()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/ObjectiveEvent;->execute()V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method


# virtual methods
.method public addProgressEvent(Lcom/dchoc/idead/missions/ObjectiveEvent;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mProgressEvents:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public getDescriptionTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mDescriptionTextID:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mID:I

    return v0
.end method

.method public getIconID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mIconAnimationID:I

    return v0
.end method

.method public getMissionID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mMissionID:I

    return v0
.end method

.method public getUnlockCurrency()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockCurrency:I

    return v0
.end method

.method public getUnlockPrice()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockPrice:I

    return v0
.end method

.method public isCompleted()Z
    .locals 3

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/MissionObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCompleted:Z

    if-nez v2, :cond_1

    iput-boolean v1, p0, Lcom/dchoc/idead/missions/MissionObjective;->mJustCompleted:Z

    :cond_1
    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCompleted:Z

    return v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isConsumed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mConsumed:Z

    return v0
.end method

.method public isJustCompleted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mJustCompleted:Z

    return v0
.end method

.method public isPurchased()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    return v0
.end method

.method public isResetCounter()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mResetCounter:Z

    return v0
.end method

.method public load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/dchoc/idead/missions/Counter;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockPrice:I

    if-lez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    :cond_0
    return-void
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

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mMissionID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mDescriptionTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mValue:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mGoal:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mResetCounter:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mConsumed:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mIconAnimationID:I

    return-void
.end method

.method public resetJustComplted()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mJustCompleted:Z

    return-void
.end method

.method public save(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/missions/Counter;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mUnlockPrice:I

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    :cond_0
    return-void
.end method

.method public setPurchased(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mPurchased:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/MissionObjective;->mGoal:I

    iget v1, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCounter:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/missions/MissionObjective;->mGoal:I

    iput v1, p0, Lcom/dchoc/idead/missions/MissionObjective;->mCounter:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/missions/MissionObjective;->updateProgress(I)V

    :cond_0
    return-void
.end method

.method public updateCounter(IIII)Z
    .locals 2

    invoke-super {p0, p1, p2, p3, p4}, Lcom/dchoc/idead/missions/Counter;->updateCounter(IIII)Z

    move-result v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/missions/MissionObjective;->isValidUpdate(III)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p4}, Lcom/dchoc/idead/missions/MissionObjective;->updateProgress(I)V

    :cond_0
    return v0
.end method
