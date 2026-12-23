.class public Lcom/dchoc/controls/GestureBlackBox;
.super Ljava/lang/Object;


# static fields
.field private static final DEBUG_POINTERS:Z = false

.field public static final DEBUG_TOUCH_EVENTS:Z = false

.field private static final EVENT_INTERVAL:I = 0x96

.field private static final STATE_DRAGGING:I = 0x3

.field private static final STATE_DRAGGING_PRE:I = 0x2

.field private static final STATE_KILLED:I = -0x1

.field private static final STATE_NOT_PRESSING:I = 0x0

.field private static final STATE_NO_EVENT:I = -0x2

.field private static final STATE_PRESSING:I = 0x1

.field private static mDebugDragged:Z

.field private static mDebugPressed:Z

.field private static mDebugReleased:Z

.field private static mInitialPointOneX:I

.field private static mInitialPointOneY:I

.field private static smSingleton:Lcom/dchoc/controls/GestureBlackBox;


# instance fields
.field private mCurrentState:I

.field private mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

.field private mDraggingPointOne:Z

.field mDraggingTimer:I

.field private mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

.field private mLastGestureBlackBoxEventRecieved:Lcom/dchoc/controls/GestureBlackBoxEvent;

.field private mNextState:I

.field private mStoredEvents:Ljava/util/Vector;

.field private mTimeSinceLastListenerCall:I

.field private mTouchScreenListeners:Ljava/util/Vector;

.field private mTriggerTouchEvent:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/controls/GestureBlackBox;->mDebugDragged:Z

    sput-boolean v0, Lcom/dchoc/controls/GestureBlackBox;->mDebugPressed:Z

    sput-boolean v0, Lcom/dchoc/controls/GestureBlackBox;->mDebugReleased:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    const/16 v2, -0x3e7

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mTriggerTouchEvent:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    new-instance v0, Lcom/dchoc/controls/GestureEvent;

    invoke-direct {v0}, Lcom/dchoc/controls/GestureEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    new-instance v0, Lcom/dchoc/controls/GestureEvent;

    invoke-direct {v0}, Lcom/dchoc/controls/GestureEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    sput v2, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneX:I

    sput v2, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneY:I

    return-void
.end method

.method private addEvent(Lcom/dchoc/controls/GestureBlackBoxEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method private changeState()V
    .locals 6

    const/16 v4, 0x4b0

    const/4 v3, -0x1

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    packed-switch v2, :pswitch_data_0

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    iput v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->resetElapsedTime()V

    :cond_0
    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->generateListenerEvent()V

    :cond_1
    return-void

    :pswitch_0
    iget v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    packed-switch v1, :pswitch_data_1

    :goto_1
    move v1, v0

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    const/16 v2, 0x44d

    invoke-virtual {v1, v2}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    goto :goto_1

    :pswitch_2
    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    const/16 v2, 0x4b2

    invoke-virtual {v1, v2}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    goto :goto_1

    :pswitch_3
    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v1, v3}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    goto :goto_1

    :pswitch_4
    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-ne v2, v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    move v1, v0

    goto :goto_0

    :pswitch_5
    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2, v4}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    move v5, v1

    move v1, v0

    move v0, v5

    goto :goto_0

    :pswitch_6
    iget v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-ne v1, v0, :cond_3

    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v1, v4}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    const/4 v1, 0x2

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    move v1, v0

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    const/16 v2, 0x4b1

    invoke-virtual {v1, v2}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    move v1, v0

    goto :goto_0

    :pswitch_7
    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2, v3}, Lcom/dchoc/controls/GestureEvent;->setType(I)V

    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2, v1}, Lcom/dchoc/controls/GestureEvent;->setKilled(Z)V

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_7
        :pswitch_0
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x2
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_1
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private generateListenerEvent()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->getType()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTriggerTouchEvent:Z

    goto :goto_0
.end method

.method private getEvent()Lcom/dchoc/controls/GestureBlackBoxEvent;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/GestureBlackBoxEvent;

    invoke-static {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->Recycle(Lcom/dchoc/controls/GestureBlackBoxEvent;)V

    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElementAt(I)V

    goto :goto_0
.end method

.method public static getInitialPointOneX()I
    .locals 1

    sget v0, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneX:I

    return v0
.end method

.method public static getInitialPointOneY()I
    .locals 1

    sget v0, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneY:I

    return v0
.end method

.method public static getInstance()Lcom/dchoc/controls/GestureBlackBox;
    .locals 1

    sget-object v0, Lcom/dchoc/controls/GestureBlackBox;->smSingleton:Lcom/dchoc/controls/GestureBlackBox;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/controls/GestureBlackBox;

    invoke-direct {v0}, Lcom/dchoc/controls/GestureBlackBox;-><init>()V

    sput-object v0, Lcom/dchoc/controls/GestureBlackBox;->smSingleton:Lcom/dchoc/controls/GestureBlackBox;

    :cond_0
    sget-object v0, Lcom/dchoc/controls/GestureBlackBox;->smSingleton:Lcom/dchoc/controls/GestureBlackBox;

    return-object v0
.end method

.method private processTouchEventInternal()V
    .locals 8

    const/4 v7, 0x1

    const/4 v6, 0x2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->getEvent()Lcom/dchoc/controls/GestureBlackBoxEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureBlackBoxEvent;->getEvents()[[I

    move-result-object v2

    aget-object v0, v2, v1

    aget v0, v0, v6

    aget-object v3, v2, v1

    aget v3, v3, v1

    aget-object v2, v2, v1

    aget v2, v2, v7

    if-ne v0, v6, :cond_4

    iget v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-nez v4, :cond_4

    move v0, v1

    :cond_0
    iget-object v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v4}, Lcom/dchoc/controls/GestureEvent;->hasPoints()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v4}, Lcom/dchoc/controls/GestureEvent;->getX()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v5}, Lcom/dchoc/controls/GestureEvent;->getY()I

    move-result v5

    if-ne v4, v3, :cond_1

    if-eq v5, v2, :cond_2

    :cond_1
    iget-object v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v4, v3, v2}, Lcom/dchoc/controls/GestureEvent;->addPoint(II)V

    :cond_2
    :goto_0
    if-ne v0, v7, :cond_6

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->changeState()V

    :goto_2
    return-void

    :cond_4
    if-eqz v0, :cond_0

    iget v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-nez v4, :cond_0

    goto :goto_2

    :cond_5
    iget-object v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v4, v3, v2}, Lcom/dchoc/controls/GestureEvent;->addPoint(II)V

    goto :goto_0

    :cond_6
    if-eqz v0, :cond_7

    iget v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-nez v1, :cond_8

    if-ne v0, v6, :cond_8

    :cond_7
    iput v7, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    goto :goto_1

    :cond_8
    iget v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-ne v1, v7, :cond_3

    if-ne v0, v6, :cond_3

    iput v6, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    goto :goto_1
.end method


# virtual methods
.method public addTouchScreenListener(Lcom/dchoc/controls/GestureBlackBoxListener;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public draw()V
    .locals 0

    return-void
.end method

.method public logicUpdate(I)V
    .locals 5

    const/4 v0, 0x1

    const/4 v4, -0x1

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-ne v2, v0, :cond_0

    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingTimer:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingTimer:I

    :cond_0
    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mTimeSinceLastListenerCall:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mTimeSinceLastListenerCall:I

    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2, p1}, Lcom/dchoc/controls/GestureEvent;->logicUpdate(I)V

    iget v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_c

    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2}, Lcom/dchoc/controls/GestureEvent;->getElapsedTime()I

    move-result v2

    const/16 v3, 0x96

    if-le v2, v3, :cond_c

    const/4 v2, 0x3

    iput v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->changeState()V

    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz v0, :cond_9

    :cond_2
    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mStoredEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->processTouchEventInternal()V

    :cond_3
    iget-boolean v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTriggerTouchEvent:Z

    if-eqz v0, :cond_b

    iput v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mTimeSinceLastListenerCall:I

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->getPointCount()I

    move-result v0

    if-lez v0, :cond_4

    move v2, v1

    :goto_2
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/controls/GestureBlackBoxListener;

    iget-object v3, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-interface {v0, v3}, Lcom/dchoc/controls/GestureBlackBoxListener;->gestureOccurred(Lcom/dchoc/controls/GestureEvent;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->getType()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v2}, Lcom/dchoc/controls/GestureEvent;->isKilled()Z

    move-result v2

    if-nez v2, :cond_5

    const/16 v2, 0x44d

    if-eq v0, v2, :cond_5

    const/16 v2, 0x4b2

    if-eq v0, v2, :cond_5

    const/16 v2, 0x516

    if-eq v0, v2, :cond_5

    const/16 v2, 0x4b3

    if-eq v0, v2, :cond_5

    if-ne v0, v4, :cond_a

    :cond_5
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->consume()V

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    iget-object v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    if-ne v0, v2, :cond_7

    iget v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    const/4 v2, -0x2

    if-eq v0, v2, :cond_6

    iget v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentState:I

    if-ne v0, v4, :cond_7

    :cond_6
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->removeAllPoints()V

    :cond_7
    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->isKilled()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mCurrentTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    if-ne v0, v1, :cond_8

    iput v4, p0, Lcom/dchoc/controls/GestureBlackBox;->mNextState:I

    :cond_8
    invoke-direct {p0}, Lcom/dchoc/controls/GestureBlackBox;->changeState()V

    :cond_9
    return-void

    :cond_a
    iput-boolean v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mTriggerTouchEvent:Z

    :cond_b
    move v0, v1

    goto/16 :goto_1

    :cond_c
    move v0, v1

    goto/16 :goto_0
.end method

.method public removeAllTouchScreenListeners()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->removeAllPoints()V

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->trimToSize()V

    return-void
.end method

.method public removeTouchScreenListener(Lcom/dchoc/controls/GestureBlackBoxListener;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mGatheredTouchScreenEvent:Lcom/dchoc/controls/GestureEvent;

    invoke-virtual {v0}, Lcom/dchoc/controls/GestureEvent;->removeAllPoints()V

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mTouchScreenListeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->trimToSize()V

    return-void
.end method

.method public touchEventOccurred([[I[I)V
    .locals 4

    const/4 v1, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    aget-object v0, p1, v2

    aget v0, v0, v1

    if-nez v0, :cond_2

    iput-boolean v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingPointOne:Z

    aget-object v0, p1, v2

    aget v0, v0, v2

    sput v0, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneX:I

    aget-object v0, p1, v2

    aget v0, v0, v3

    sput v0, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneY:I

    iput v2, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingTimer:I

    :cond_0
    :goto_0
    invoke-static {p1}, Lcom/dchoc/controls/GestureBlackBoxEvent;->New([[I)Lcom/dchoc/controls/GestureBlackBoxEvent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/controls/GestureBlackBox;->addEvent(Lcom/dchoc/controls/GestureBlackBoxEvent;)V

    invoke-static {p1}, Lcom/dchoc/controls/GestureBlackBoxEvent;->New([[I)Lcom/dchoc/controls/GestureBlackBoxEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/controls/GestureBlackBox;->mLastGestureBlackBoxEventRecieved:Lcom/dchoc/controls/GestureBlackBoxEvent;

    invoke-static {v1}, Lcom/dchoc/controls/GestureBlackBoxEvent;->Recycle(Lcom/dchoc/controls/GestureBlackBoxEvent;)V

    iput-object v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mLastGestureBlackBoxEventRecieved:Lcom/dchoc/controls/GestureBlackBoxEvent;

    :cond_1
    return-void

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingPointOne:Z

    if-nez v0, :cond_0

    aget-object v0, p1, v2

    aget v0, v0, v1

    if-ne v0, v1, :cond_0

    sget v0, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneX:I

    aget-object v1, p1, v2

    aget v1, v1, v2

    sub-int/2addr v0, v1

    sget v1, Lcom/dchoc/controls/GestureBlackBox;->mInitialPointOneY:I

    aget-object v2, p1, v2

    aget v2, v2, v3

    sub-int/2addr v1, v2

    mul-int/2addr v0, v0

    mul-int/2addr v1, v1

    add-int/2addr v0, v1

    const/16 v1, 0x10

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingTimer:I

    const/16 v1, 0x96

    if-le v0, v1, :cond_0

    iput-boolean v3, p0, Lcom/dchoc/controls/GestureBlackBox;->mDraggingPointOne:Z

    goto :goto_0
.end method
