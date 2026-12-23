.class public abstract Lcom/dchoc/hud/HUDItem;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field protected mObjects:[Lcom/dchoc/hud/HUDObject;

.field protected mSpaceBetweenItems:I

.field private mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

.field private mTargetPosX:I

.field private mTargetPosY:I

.field protected mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

.field protected mWasTapped:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Lcom/dchoc/hud/HUDSpeedController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDSpeedController;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    new-instance v0, Lcom/dchoc/hud/HUDSpeedController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDSpeedController;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const v0, 0xff00ff

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDItem;->drawDebug(I)V

    return-void
.end method

.method public freeImages()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->freeImages()V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getParameterForSort()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mId:I

    return v0
.end method

.method public getSpace()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mSpaceBetweenItems:I

    return v0
.end method

.method public getStringForSort()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public getX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getContainerX()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    goto :goto_0
.end method

.method public getY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getContainerY()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    goto :goto_0
.end method

.method protected initObjects()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HUDObject;->setParent(Lcom/dchoc/hud/HUDObject;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public isMoving()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isVisible()Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItem;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDTouchArea;->getContainerX()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    add-int/2addr v2, v3

    iget-object v2, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDTouchArea;->getContainerY()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDTouchArea;->getClipAreaY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDTouchArea;->getClipAreaHeight()I

    move-result v4

    add-int/2addr v3, v4

    if-le v2, v3, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    iget v3, p0, Lcom/dchoc/hud/HUDItem;->mHeight:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDTouchArea;->getClipAreaY()I

    move-result v3

    if-ge v2, v3, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    if-lez v0, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    iget v2, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    iput v1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    :cond_0
    if-gez v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    iput v0, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    if-lez v0, :cond_2

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    iget v2, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    if-le v1, v2, :cond_2

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    iput v1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    :cond_2
    if-gez v0, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    if-ge v0, v1, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    iput v0, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_5

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/hud/HUDItem;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->logicUpdate(I)V

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public refresh()V
    .locals 0

    return-void
.end method

.method public setTargetX(I)V
    .locals 3

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    iget v2, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    sub-int/2addr v1, v2

    const/16 v2, 0xc8

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    return-void
.end method

.method public setTargetY(I)V
    .locals 3

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDItem;->mSpeedController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    iget v2, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    sub-int/2addr v1, v2

    const/16 v2, 0xc8

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    return-void
.end method

.method public setTouchAreaParent(Lcom/dchoc/hud/HUDTouchArea;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDItem;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    return-void
.end method

.method public setX(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mPosX:I

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosX:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mPosY:I

    iput p1, p0, Lcom/dchoc/hud/HUDItem;->mTargetPosY:I

    return-void
.end method
