.class public Lcom/dchoc/idead/actions/MoveAction;
.super Lcom/dchoc/idead/actions/Action;


# instance fields
.field private mTargetX:F

.field private mTargetY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/dchoc/idead/actions/Action;-><init>(I)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/actions/MoveAction;->closeTooltip()V

    iget-boolean v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->stop()V

    :cond_0
    return-void
.end method

.method public getTargetX()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetX:F

    return v0
.end method

.method public getTargetY()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetY:F

    return v0
.end method

.method public isCancelable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isCompleted()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setTarget(FF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetX:F

    iput p2, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetY:F

    return-void
.end method

.method public start()V
    .locals 3

    invoke-super {p0}, Lcom/dchoc/idead/actions/Action;->start()V

    iget-object v0, p0, Lcom/dchoc/idead/actions/MoveAction;->mActor:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget v1, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetX:F

    iget v2, p0, Lcom/dchoc/idead/actions/MoveAction;->mTargetY:F

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->moveTo(FF)Z

    return-void
.end method
