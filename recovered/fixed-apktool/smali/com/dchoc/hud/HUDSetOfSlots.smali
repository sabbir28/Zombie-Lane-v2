.class public final Lcom/dchoc/hud/HUDSetOfSlots;
.super Lcom/dchoc/hud/HUDItem;


# instance fields
.field private mMaxNumOfSlots:I

.field private mSlots:Ljava/util/Vector;


# direct methods
.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItem;-><init>()V

    iput p1, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mWidth:I

    iput p2, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    new-instance v0, Ljava/util/Vector;

    iget v1, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    iget v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mObjects:[Lcom/dchoc/hud/HUDObject;

    return-void
.end method

.method public static addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V
    .locals 2

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDSetOfSlots;

    invoke-direct {v0, p2, p3}, Lcom/dchoc/hud/HUDSetOfSlots;-><init>(II)V

    invoke-virtual {p0, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDSetOfSlots;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSetOfSlots;->isFull()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/dchoc/hud/HUDSetOfSlots;

    invoke-direct {v0, p2, p3}, Lcom/dchoc/hud/HUDSetOfSlots;-><init>(II)V

    invoke-virtual {p0, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlot(Ljava/lang/Object;)V

    return-void
.end method

.method private updatePositions()V
    .locals 7

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDSetOfSlots;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getWidth()I

    move-result v3

    iget v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mWidth:I

    int-to-float v0, v0

    int-to-float v1, v3

    mul-float/2addr v1, v5

    iget v4, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    int-to-float v4, v4

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    int-to-float v1, v1

    mul-float/2addr v1, v5

    add-float/2addr v1, v5

    div-float v4, v0, v1

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float/2addr v5, v4

    mul-int v6, v3, v1

    int-to-float v6, v6

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v0, v5, v2}, Lcom/dchoc/hud/HUDObject;->setPosition(II)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v3, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mObjects:[Lcom/dchoc/hud/HUDObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    aput-object v0, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mHeight:I

    :cond_2
    return-void
.end method


# virtual methods
.method public addSlot(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    new-instance v1, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v1, p1, p0}, Lcom/dchoc/hud/HUDSlot;-><init>(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSetOfSlots;->updatePositions()V

    return-void
.end method

.method public draw()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/hud/HUDItem;->draw()V

    const/high16 v0, 0xff0000

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDSetOfSlots;->drawDebug(I)V

    return-void
.end method

.method public getItems()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    return-object v0
.end method

.method public getParentTouchArea()Lcom/dchoc/hud/HUDTouchArea;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mTouchAreaParent:Lcom/dchoc/hud/HUDTouchArea;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFull()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mMaxNumOfSlots:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSlot;->refresh()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeSlot(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSetOfSlots;->mSlots:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElementAt(I)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSetOfSlots;->updatePositions()V

    return-void
.end method
