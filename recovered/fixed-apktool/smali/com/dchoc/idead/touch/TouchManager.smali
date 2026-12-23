.class public Lcom/dchoc/idead/touch/TouchManager;
.super Ljava/lang/Object;


# static fields
.field public static final DEFAULT_POOL_SIZE:I = 0x10


# instance fields
.field private mActiveGestureId:I

.field private mActiveTouchId:I

.field private mEvents:Ljava/util/Vector;

.field private mEventsPool:Ljava/util/Vector;

.field private mHoldTime:I

.field private mHoldTimerActivated:Z

.field private mIgnoreTouchEvents:Z

.field private mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

.field private mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v5, -0x1

    const/16 v4, 0x10

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v4}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v4}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    new-instance v3, Lcom/dchoc/idead/touch/TouchEvent;

    invoke-direct {v3}, Lcom/dchoc/idead/touch/TouchEvent;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput v5, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    new-instance v0, Lcom/dchoc/idead/touch/TouchEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/touch/TouchEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    iput v5, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    new-instance v0, Lcom/dchoc/idead/touch/TouchEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/touch/TouchEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    iput v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTime:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mIgnoreTouchEvents:Z

    return-void
.end method

.method private createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;
    .locals 8

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/touch/TouchEvent;

    const/4 v7, 0x0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/touch/TouchEvent;->init(IIIIIIZ)V

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElementAt(I)V

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/dchoc/idead/touch/TouchEvent;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchEvent;-><init>(IIIIII)V

    goto :goto_0
.end method

.method private processGestureEvent([[I)V
    .locals 14

    const/4 v0, 0x1

    const/4 v8, 0x0

    const/4 v6, -0x1

    iget v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-eq v1, v6, :cond_1

    move v7, v0

    :goto_0
    move v5, v8

    move v4, v6

    move v3, v6

    move v2, v6

    move v1, v6

    :goto_1
    array-length v9, p1

    if-ge v5, v9, :cond_5

    aget-object v9, p1, v5

    aget-object v10, p1, v5

    aget v10, v10, v8

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aput v10, v9, v8

    aget-object v9, p1, v5

    aget-object v10, p1, v5

    aget v10, v10, v0

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aput v10, v9, v0

    aget-object v9, p1, v5

    aget v10, v9, v8

    aget-object v9, p1, v5

    aget v9, v9, v0

    aget-object v11, p1, v5

    const/4 v12, 0x2

    aget v11, v11, v12

    aget-object v12, p1, v5

    const/4 v13, 0x3

    aget v12, v12, v13

    packed-switch v11, :pswitch_data_0

    :cond_0
    :goto_2
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-ne v12, v11, :cond_4

    move v4, v9

    move v3, v10

    move v9, v1

    :goto_3
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    move v1, v9

    goto :goto_1

    :cond_1
    move v7, v8

    goto :goto_0

    :pswitch_0
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-eq v12, v11, :cond_2

    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-ne v11, v6, :cond_2

    aget-object v11, p1, v5

    invoke-direct {p0, v11, v0}, Lcom/dchoc/idead/touch/TouchManager;->processTouchEvent([IZ)V

    goto :goto_2

    :cond_2
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-ne v11, v6, :cond_0

    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-eq v12, v11, :cond_0

    iput v12, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    goto :goto_2

    :pswitch_1
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-eq v11, v6, :cond_0

    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-ne v12, v11, :cond_0

    iget-object v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v11, v10, v9}, Lcom/dchoc/idead/touch/TouchEvent;->setPosition(II)V

    goto :goto_2

    :pswitch_2
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-eq v11, v6, :cond_3

    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-ne v12, v11, :cond_3

    aget-object v11, p1, v5

    invoke-direct {p0, v11, v0}, Lcom/dchoc/idead/touch/TouchManager;->processTouchEvent([IZ)V

    goto :goto_2

    :cond_3
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-eq v11, v6, :cond_0

    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-ne v12, v11, :cond_0

    iput v6, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    goto :goto_2

    :cond_4
    iget v11, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    if-ne v12, v11, :cond_9

    move v2, v9

    move v9, v10

    goto :goto_3

    :cond_5
    if-eq v1, v6, :cond_6

    if-eq v2, v6, :cond_6

    if-eq v3, v6, :cond_6

    if-ne v4, v6, :cond_7

    :cond_6
    :goto_4
    return-void

    :cond_7
    const/4 v5, 0x4

    iget v6, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    if-eqz v7, :cond_8

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v4}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v4}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v5}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    sub-int/2addr v1, v3

    sub-int/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setDelta(II)V

    :goto_5
    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastGestureEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/touch/TouchEvent;->assign(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_4

    :cond_8
    invoke-virtual {v0, v8, v8}, Lcom/dchoc/idead/touch/TouchEvent;->setDelta(II)V

    goto :goto_5

    :cond_9
    move v9, v1

    goto/16 :goto_3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private processTouchEvent([IZ)V
    .locals 9

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveGestureId:I

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v0, 0x1

    aget v2, p1, v0

    const/4 v0, 0x2

    aget v8, p1, v0

    const/4 v0, 0x3

    aget v6, p1, v0

    iget v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    iget v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    if-ne v0, v6, :cond_2

    :cond_0
    const/4 v0, 0x0

    packed-switch v8, :pswitch_data_0

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/touch/TouchEvent;->assign(Lcom/dchoc/idead/touch/TouchEvent;)V

    const/4 v0, 0x1

    if-ne v8, v0, :cond_a

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    :cond_2
    :goto_1
    return-void

    :pswitch_0
    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v3

    if-ne v3, v1, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v3

    if-eq v3, v2, :cond_1

    :cond_3
    const/4 v5, 0x0

    move-object v0, p0

    move v3, v1

    move v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTime:I

    goto :goto_0

    :pswitch_1
    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_4

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v3

    sub-int v3, v1, v3

    iget-object v4, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v4}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v4

    sub-int v4, v2, v4

    mul-int/2addr v3, v3

    mul-int/2addr v4, v4

    add-int/2addr v3, v4

    sget v4, Lcom/dchoc/idead/tuner/Tuner;->TOUCH_DRAG_THRESHOLD:I

    if-ge v3, v4, :cond_4

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3, v1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setPosition(II)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_7

    :cond_5
    const/4 v0, 0x1

    :goto_2
    if-nez v0, :cond_6

    const/4 v5, 0x0

    move-object v0, p0

    move v3, v1

    move v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/touch/TouchEvent;->assign(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_6
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v3

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v4

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v2}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->calculateDelta(II)V

    goto/16 :goto_0

    :cond_7
    const/4 v0, 0x0

    goto :goto_2

    :pswitch_2
    iget-object v3, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v3}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_9

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v3

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v4

    const/4 v5, 0x2

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v7

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_8

    iget-boolean v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    if-eqz v0, :cond_8

    if-nez p2, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v3

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v4

    const/4 v5, 0x3

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_8
    move-object v0, v7

    :cond_9
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    goto/16 :goto_0

    :cond_a
    iput v6, p0, Lcom/dchoc/idead/touch/TouchManager;->mActiveTouchId:I

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public hasEvents()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 8

    const/4 v7, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTime:I

    iget v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTime:I

    const/16 v1, 0x1f4

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v1

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mLastTouchEvent:Lcom/dchoc/idead/touch/TouchEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->getId()I

    move-result v6

    :goto_2
    const/4 v5, 0x5

    move-object v0, p0

    move v3, v1

    move v4, v2

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/touch/TouchManager;->createEvent(IIIIII)Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iput-boolean v7, p0, Lcom/dchoc/idead/touch/TouchManager;->mHoldTimerActivated:Z

    :cond_0
    return v7

    :cond_1
    move v1, v7

    goto :goto_0

    :cond_2
    move v2, v7

    goto :goto_1

    :cond_3
    const/4 v6, -0x1

    goto :goto_2
.end method

.method public popEvent()Lcom/dchoc/idead/touch/TouchEvent;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/touch/TouchManager;->hasEvents()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/touch/TouchEvent;

    iget-object v1, p0, Lcom/dchoc/idead/touch/TouchManager;->mEvents:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElementAt(I)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pushEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mEventsPool:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public setIgnoreTouchEvents(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/touch/TouchManager;->mIgnoreTouchEvents:Z

    return-void
.end method

.method public touchEventOccurred([[I[I)V
    .locals 3

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/touch/TouchManager;->mIgnoreTouchEvents:Z

    if-nez v0, :cond_0

    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    aget-object v0, p1, v2

    invoke-direct {p0, v0, v2}, Lcom/dchoc/idead/touch/TouchManager;->processTouchEvent([IZ)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/idead/touch/TouchManager;->processGestureEvent([[I)V

    goto :goto_0
.end method
