.class public Lcom/dchoc/controls/GestureEvent;
.super Ljava/lang/Object;


# static fields
.field public static final DRAGGING:I = 0x4b1

.field public static final DRAG_ENDED:I = 0x4b2

.field public static final DRAG_PRE:I = 0x4b0

.field public static final DRAG_SWIPE:I = 0x4b3

.field public static final HOLDING:I = 0x515

.field public static final HOLD_ENDED:I = 0x516

.field public static final HOLD_STARTED:I = 0x514

.field public static final INITIAL_PRESS:I = 0x3e8

.field public static final NONE_CONSUMED_KILLED:I = -0x1

.field public static final TAPPED:I = 0x44d


# instance fields
.field private mConsumed:Z

.field private mElapsedTime:I

.field private mKilled:Z

.field private mPoints:Ljava/util/Vector;

.field private mTouchScreeEventOne:Lcom/dchoc/controls/GestureEvent;

.field private mTouchScreeEventTwo:Lcom/dchoc/controls/GestureEvent;

.field private mType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/dchoc/controls/GestureEvent;->init()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/controls/GestureEvent;->mType:I

    return-void
.end method

.method private getValidPointIndexByType()I
    .locals 2

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/controls/GestureEvent;->mType:I

    sparse-switch v1, :sswitch_data_0

    :goto_0
    :sswitch_0
    return v0

    :sswitch_1
    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x3e8 -> :sswitch_0
        0x44d -> :sswitch_0
        0x4b0 -> :sswitch_1
        0x4b1 -> :sswitch_1
        0x4b2 -> :sswitch_1
        0x4b3 -> :sswitch_0
        0x514 -> :sswitch_0
        0x515 -> :sswitch_0
        0x516 -> :sswitch_1
    .end sparse-switch
.end method

.method private init()V
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    iput-boolean v1, p0, Lcom/dchoc/controls/GestureEvent;->mConsumed:Z

    iput-boolean v1, p0, Lcom/dchoc/controls/GestureEvent;->mKilled:Z

    return-void
.end method


# virtual methods
.method public addPoint(II)V
    .locals 2

    invoke-static {}, Lcom/dchoc/controls/Duple;->New()Lcom/dchoc/controls/Duple;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/controls/Duple;->set(II)V

    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public consume()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mConsumed:Z

    return-void
.end method

.method public getElapsedTime()I
    .locals 1

    iget v0, p0, Lcom/dchoc/controls/GestureEvent;->mElapsedTime:I

    return v0
.end method

.method public getPinchValue()I
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/controls/GestureEvent;->getPointCount()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/controls/GestureEvent;->getX()I

    move-result v0

    goto :goto_0
.end method

.method public getPoint()Lcom/dchoc/controls/Duple;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/controls/GestureEvent;->getValidPointIndexByType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    return-object v0
.end method

.method public getPointAt(I)Lcom/dchoc/controls/Duple;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    return-object v0
.end method

.method public getPointCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getSwipeX()I
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/controls/GestureEvent;->getType()I

    move-result v1

    const/16 v2, 0x4b3

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lcom/dchoc/controls/GestureEvent;->getPointAt(I)Lcom/dchoc/controls/Duple;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v1

    invoke-virtual {p0, v0}, Lcom/dchoc/controls/GestureEvent;->getPointAt(I)Lcom/dchoc/controls/Duple;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v0

    sub-int v0, v1, v0

    :cond_0
    return v0
.end method

.method public getSwipeY()I
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/controls/GestureEvent;->getType()I

    move-result v1

    const/16 v2, 0x4b3

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lcom/dchoc/controls/GestureEvent;->getPointAt(I)Lcom/dchoc/controls/Duple;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v1

    invoke-virtual {p0, v0}, Lcom/dchoc/controls/GestureEvent;->getPointAt(I)Lcom/dchoc/controls/Duple;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v0

    sub-int v0, v1, v0

    :cond_0
    return v0
.end method

.method public getTouchScreenEventOne()Lcom/dchoc/controls/GestureEvent;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mTouchScreeEventOne:Lcom/dchoc/controls/GestureEvent;

    return-object v0
.end method

.method public getTouchScreenEventTwo()Lcom/dchoc/controls/GestureEvent;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mTouchScreeEventTwo:Lcom/dchoc/controls/GestureEvent;

    return-object v0
.end method

.method public getType()I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mConsumed:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/controls/GestureEvent;->mType:I

    goto :goto_0
.end method

.method public getX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/controls/GestureEvent;->getValidPointIndexByType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v0

    return v0
.end method

.method public getXAt(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v0

    return v0
.end method

.method public getXFirst()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v0

    return v0
.end method

.method public getXLast()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get0()I

    move-result v0

    return v0
.end method

.method public getY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/controls/GestureEvent;->getValidPointIndexByType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v0

    return v0
.end method

.method public getYAt(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v0

    return v0
.end method

.method public getYFirst()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v0

    return v0
.end method

.method public getYLast()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-virtual {v0}, Lcom/dchoc/controls/Duple;->get1()I

    move-result v0

    return v0
.end method

.method public hasPoints()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isConsumed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mConsumed:Z

    return v0
.end method

.method public isKilled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mKilled:Z

    return v0
.end method

.method public kill()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/controls/GestureEvent;->consume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mKilled:Z

    return-void
.end method

.method public lastPoint()Lcom/dchoc/controls/Duple;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/controls/GestureEvent;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/controls/GestureEvent;->mElapsedTime:I

    return-void
.end method

.method public printDebug()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeAllPoints()V
    .locals 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v3

    move v1, v2

    :goto_0
    if-ge v1, v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/Duple;

    invoke-static {v0}, Lcom/dchoc/controls/Duple;->Recycle(Lcom/dchoc/controls/Duple;)V

    iget-object v0, p0, Lcom/dchoc/controls/GestureEvent;->mPoints:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->removeElementAt(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public resetElapsedTime()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/controls/GestureEvent;->mElapsedTime:I

    return-void
.end method

.method public setKilled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/controls/GestureEvent;->mKilled:Z

    return-void
.end method

.method public setTouchScreenEventOne(Lcom/dchoc/controls/GestureEvent;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/controls/GestureEvent;->mTouchScreeEventOne:Lcom/dchoc/controls/GestureEvent;

    return-void
.end method

.method public setTouchScreenEventTwo(Lcom/dchoc/controls/GestureEvent;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/controls/GestureEvent;->mTouchScreeEventTwo:Lcom/dchoc/controls/GestureEvent;

    return-void
.end method

.method public setType(I)V
    .locals 1

    iput p1, p0, Lcom/dchoc/controls/GestureEvent;->mType:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/controls/GestureEvent;->mConsumed:Z

    return-void
.end method
