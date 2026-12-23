.class public Lcom/dchoc/idead/FlowProcessor;
.super Ljava/lang/Object;


# static fields
.field private static final DEBUG_FLOW:Z = false

.field private static final INT_ARRAY_SIZE_0:[I

.field public static final NO_LOADING:I = -0x1

.field private static final NO_STATE_CHANGE:I = -0x1

.field private static final TRANSITION_LOADING:I = 0x3

.field private static final TRANSITION_LOADING_IN:I = 0x2

.field private static final TRANSITION_LOADING_OUT:I = 0x4

.field private static final TRANSITION_NONE:I = 0x0

.field private static final TRANSITION_STATE_IN:I = 0x5

.field private static final TRANSITION_STATE_OUT:I = 0x1

.field private static final USE_MENU_ITEM_GRAPHICS:Z = true

.field private static smMenuResourceHashtable:Ljava/util/Hashtable;


# instance fields
.field private mBranchCount:I

.field private mBranchStartIndex:I

.field private mCurrentBranch:[I

.field private mCurrentGameScreen:[I

.field private mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

.field private mCurrentState:I

.field private mCurrentTransition:I

.field private mDavinciLoading:Z

.field private mDavinciLoadingPercentage:I

.field private mEventTargets:[S

.field private mFinalLoadingStepStartTime:J

.field private mFlowBinary:[B

.field private mFlowHandler:Lcom/dchoc/idead/FlowHandler;

.field private mFlowTransitionState:I

.field private mGameScreenCount:I

.field private mGameScreenStartIndex:I

.field private mGoingForward:Z

.field private mInFinalLoadingStep:Z

.field private mLoadedBranches:[[I

.field private mLoadedGameScreens:[[I

.field private mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

.field private mLoadingCounter:I

.field private mMaxLoadingCount:I

.field private mMenuScreenCount:I

.field private mMenuSelectedItems:[B

.field private mMenuSoftkeyEvents:[[S

.field private mMenusToLoad:[S

.field private mNextState:I

.field private mReloadStateGroup:Z

.field private mStateGroupInMemory:[Z

.field private mStateGroupLoadingCount:I

.field private mStateGroups:[B

.field private mStateHistory:[S

.field private mStateHistoryPointer:I

.field private mStateLoadingCount:I

.field private mStateOffsets:[S

.field private mStoreStateToHistory:Z

.field private mTransitionDuration:I

.field private mTransitionStateA:I

.field private mTransitionStateB:I

.field private mTransitionTime:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/idead/FlowProcessor;->INT_ARRAY_SIZE_0:[I

    return-void
.end method

.method public constructor <init>(ILcom/dchoc/idead/FlowHandler;)V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/FlowProcessor;->initializeFlow(ILcom/dchoc/idead/FlowHandler;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private activateBranch(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedBranches:[[I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchStartIndex:I

    sub-int v1, p1, v1

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentBranch:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStoreStateToHistory:Z

    return-void
.end method

.method private activateGameScreen(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedGameScreens:[[I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    sub-int v1, p1, v1

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentGameScreen:[I

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0, p1}, Lcom/dchoc/idead/FlowHandler;->shouldStoreStateToHistory(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStoreStateToHistory:Z

    return-void
.end method

.method private activateMenuScreen(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v0, v0, p1

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGoingForward:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    const/4 v2, 0x2

    invoke-interface {v0, p1, v1, v2}, Lcom/dchoc/idead/FlowHandler;->processMenu(ILcom/dchoc/menuobject/MenuObject;I)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v0}, Lcom/dchoc/menuobject/MenuObject;->setVisible()V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    const/4 v2, 0x3

    invoke-interface {v0, p1, v1, v2}, Lcom/dchoc/idead/FlowHandler;->processMenu(ILcom/dchoc/menuobject/MenuObject;I)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0, p1}, Lcom/dchoc/idead/FlowHandler;->shouldStoreStateToHistory(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStoreStateToHistory:Z

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSelectedItems:[B

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    goto :goto_0
.end method

.method private activateNextState()V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, -0x1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    aget-byte v0, v0, v1

    if-eq v0, v3, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupInMemory:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-interface {v0, v1, v4}, Lcom/dchoc/idead/FlowHandler;->setLoading(IZ)V

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iput v3, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    :cond_1
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistory:[S

    aget-short v2, v2, v0

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    if-ne v2, v3, :cond_1

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->activateState(I)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/idead/FlowHandler;->switchState(IILcom/dchoc/menuobject/MenuObject;)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, v4}, Lcom/dchoc/idead/FlowHandler;->logicUpdate(II)I

    return-void
.end method

.method private activateNextTransitionState()V
    .locals 5

    const/4 v4, 0x0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    :cond_0
    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_0
    :pswitch_0
    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionStateA:I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionStateB:I

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->isTransitionNeeded(III)Z

    move-result v1

    if-eqz v1, :cond_0

    packed-switch v0, :pswitch_data_1

    :goto_1
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->setFlowTransitionState(I)V

    :goto_2
    return-void

    :pswitch_2
    invoke-direct {p0, v4}, Lcom/dchoc/idead/FlowProcessor;->setFlowTransitionState(I)V

    goto :goto_2

    :pswitch_3
    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->releaseCurrentState()V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->activateNextState()V

    goto :goto_0

    :pswitch_5
    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Lcom/dchoc/idead/FlowHandler;->setLoading(IZ)V

    iput v4, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iput-boolean v4, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoading:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->removeAllSoftKeys()V

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_5
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private activateState(I)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/idead/FlowProcessor;->activateMenuScreen(I)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/dchoc/idead/FlowProcessor;->isGameState(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/dchoc/idead/FlowProcessor;->activateGameScreen(I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/idead/FlowProcessor;->activateBranch(I)V

    goto :goto_0
.end method

.method private changeState()V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionStateA:I

    :goto_0
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->isBranchState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->activateBranch(I)V

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processBranch(I)V

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionStateA:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionStateB:I

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->createLoadingLists()V

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->activateNextTransitionState()V

    return-void
.end method

.method private clearCache()V
    .locals 3

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/dchoc/idead/FlowProcessor;->mReloadStateGroup:Z

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    iput v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->changeState()V

    goto :goto_0
.end method

.method private createLoadingLists()V
    .locals 6

    const/4 v2, -0x1

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupLoadingCount:I

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    aget-byte v3, v0, v3

    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mReloadStateGroup:Z

    if-nez v0, :cond_7

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    if-eq v0, v2, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    aget-byte v0, v0, v4

    :goto_0
    if-eq v3, v2, :cond_4

    if-eq v3, v0, :cond_4

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v2, v3, v0}, Lcom/dchoc/idead/FlowHandler;->isChildGroup(II)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0, v3}, Lcom/dchoc/idead/FlowHandler;->getStateGroupLoadingCount(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupLoadingCount:I

    :cond_0
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    move v0, v1

    :goto_1
    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    array-length v4, v4

    if-ge v0, v4, :cond_3

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    aget-byte v4, v4, v0

    if-ne v4, v3, :cond_2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v4, v4, v0

    if-eqz v4, :cond_1

    iget-boolean v4, p0, Lcom/dchoc/idead/FlowProcessor;->mReloadStateGroup:Z

    if-eqz v4, :cond_2

    :cond_1
    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v4, v0}, Lcom/dchoc/idead/FlowHandler;->isMenuNeeded(I)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/Short;

    int-to-short v5, v0

    invoke-direct {v4, v5}, Ljava/lang/Short;-><init>(S)V

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v3

    new-array v0, v3, [S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    :goto_2
    if-ge v1, v3, :cond_5

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Short;

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    aput-short v0, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v2, v2, v0

    if-nez v2, :cond_6

    const/4 v2, 0x1

    new-array v2, v2, [S

    int-to-short v0, v0

    aput-short v0, v2, v1

    iput-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-interface {v0, v1}, Lcom/dchoc/idead/FlowHandler;->getStateLoadingCount(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateLoadingCount:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupLoadingCount:I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateLoadingCount:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    array-length v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-interface {v0, v1}, Lcom/dchoc/idead/FlowHandler;->getDavinciLoadingPercentage(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoadingPercentage:I

    return-void

    :cond_6
    new-array v0, v1, [S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    goto :goto_3

    :cond_7
    move v0, v2

    goto/16 :goto_0
.end method

.method private deactivateState()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentGameScreen:[I

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentBranch:[I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->removeAllSoftKeys()V

    return-void
.end method

.method private ignoreControlEvents()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private initializeFlow(ILcom/dchoc/idead/FlowHandler;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, 0x0

    iput-object p2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceBytes(I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    array-length v2, v2

    invoke-static {v0, v1, v2}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v3

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    new-array v0, v3, [S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mEventTargets:[S

    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_0

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mEventTargets:[S

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v5

    aput-short v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupInMemory:[Z

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchStartIndex:I

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v3

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v0, v4

    add-int v4, v0, v3

    new-array v0, v4, [B

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    move v0, v1

    :goto_1
    if-ge v0, v4, :cond_1

    iget-object v5, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v6

    aput-byte v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    new-array v0, v4, [S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateOffsets:[S

    move v0, v1

    :goto_2
    if-ge v0, v4, :cond_2

    iget-object v5, p0, Lcom/dchoc/idead/FlowProcessor;->mStateOffsets:[S

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v6

    aput-short v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    new-array v0, v0, [Lcom/dchoc/menuobject/MenuObject;

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    new-array v0, v0, [[S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSoftkeyEvents:[[S

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedGameScreens:[[I

    new-array v0, v3, [[I

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedBranches:[[I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSelectedItems:[B

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    move v2, v0

    move v0, v1

    :goto_3
    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    if-ge v0, v4, :cond_3

    invoke-direct {p0, v2}, Lcom/dchoc/idead/FlowProcessor;->loadGameScreen(I)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_4
    if-ge v0, v3, :cond_4

    invoke-direct {p0, v2}, Lcom/dchoc/idead/FlowProcessor;->loadBranch(I)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_4
    iput v3, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchCount:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    add-int/2addr v0, v3

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v0, v2

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistory:[S

    iput v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    iput-boolean v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStoreStateToHistory:Z

    return-void
.end method

.method private isBranchState(I)Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v0, v1

    if-lt p1, v0, :cond_0

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchCount:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isFinalLoadingStepDelayDone()Z
    .locals 6

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/dchoc/idead/FlowProcessor;->mInFinalLoadingStep:Z

    if-nez v4, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/idead/FlowProcessor;->mInFinalLoadingStep:Z

    iput-wide v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFinalLoadingStepStartTime:J

    :cond_0
    iget-wide v4, p0, Lcom/dchoc/idead/FlowProcessor;->mFinalLoadingStepStartTime:J

    sub-long/2addr v2, v4

    long-to-int v2, v2

    const/16 v3, 0x96

    if-ge v2, v3, :cond_1

    :goto_0
    return v0

    :cond_1
    iput-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mInFinalLoadingStep:Z

    move v0, v1

    goto :goto_0
.end method

.method private isGameState(I)Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isLoadingScreen()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isMenuState(I)Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isTransitionNeeded(III)Z
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->loadingScreenNeeded()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private loadBranch(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateOffsets:[S

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenCount:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchStartIndex:I

    sub-int v2, p1, v2

    add-int/2addr v1, v2

    aget-short v0, v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    array-length v2, v2

    sub-int/2addr v2, v0

    invoke-static {v1, v0, v2}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    invoke-static {v0}, Lcom/dchoc/idead/FlowProcessor;->loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    invoke-static {v0}, Lcom/dchoc/idead/FlowProcessor;->loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I

    move-result v0

    aput v0, v1, v2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedBranches:[[I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mBranchStartIndex:I

    sub-int v2, p1, v2

    aput-object v1, v0, v2

    return-void
.end method

.method private static loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0xff

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    :cond_0
    return v0
.end method

.method private loadGameScreen(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    sget-object v0, Lcom/dchoc/idead/FlowProcessor;->INT_ARRAY_SIZE_0:[I

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateOffsets:[S

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    sub-int v3, p1, v3

    add-int/2addr v2, v3

    aget-short v1, v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    array-length v3, v3

    sub-int/2addr v3, v1

    invoke-static {v2, v1, v3}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v3

    if-lez v3, :cond_0

    new-array v0, v3, [I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v3, :cond_0

    invoke-static {v2}, Lcom/dchoc/idead/FlowProcessor;->loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I

    move-result v4

    aput v4, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedGameScreens:[[I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mGameScreenStartIndex:I

    sub-int v2, p1, v2

    aput-object v0, v1, v2

    return-void
.end method

.method private static loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v3, 0x0

    aput-object v0, p2, v3

    aput-object v0, p3, v3

    new-array v5, p1, [I

    new-array v6, p1, [B

    move v4, v3

    move v2, v3

    move v0, v3

    :goto_0
    if-ge v4, p1, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v7

    aput v7, v5, v4

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v7

    aput-byte v7, v6, v4

    aget-byte v7, v6, v4

    const/4 v8, 0x2

    if-eq v7, v8, :cond_0

    aget-byte v7, v6, v4

    const/4 v8, 0x3

    if-ne v7, v8, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    aget v7, v5, v4

    const/4 v8, -0x1

    if-eq v7, v8, :cond_2

    move v2, v1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v2, :cond_5

    :cond_4
    :goto_1
    return-void

    :cond_5
    if-eqz v0, :cond_8

    new-array v2, p1, [Lcom/dchoc/spriteobject/Animation;

    move v1, v3

    :goto_2
    if-ge v1, p1, :cond_7

    aget v4, v5, v1

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v4}, Ljava/lang/Integer;-><init>(I)V

    sget-object v0, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    invoke-virtual {v0, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_6

    invoke-static {v4}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(I)Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    sget-object v4, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    invoke-virtual {v4, v6, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    aput-object v0, v2, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_7
    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;-><init>([Lcom/dchoc/spriteobject/Animation;)V

    aput-object v0, p3, v3

    goto :goto_1

    :cond_8
    new-array v0, p1, [Ljavax/microedition/lcdui/Image;

    aput-object v0, p2, v3

    move v2, v3

    :goto_3
    if-ge v2, p1, :cond_4

    aget v4, v5, v2

    new-instance v7, Ljava/lang/Integer;

    invoke-direct {v7, v4}, Ljava/lang/Integer;-><init>(I)V

    sget-object v0, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    invoke-virtual {v0, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/lcdui/Image;

    if-nez v0, :cond_a

    aget-byte v8, v6, v2

    if-nez v8, :cond_b

    invoke-static {v4}, Lcom/dchoc/toolkit/Toolkit;->getImage(I)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    :cond_9
    :goto_4
    if-eqz v0, :cond_a

    sget-object v4, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    invoke-virtual {v4, v7, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    aget-object v4, p2, v3

    aput-object v0, v4, v2

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_3

    :cond_b
    aget-byte v4, v6, v2

    if-ne v4, v1, :cond_9

    goto :goto_4
.end method

.method private loadMenu(I)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    sget-object v3, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    if-nez v3, :cond_0

    new-instance v3, Ljava/util/Hashtable;

    invoke-direct {v3}, Ljava/util/Hashtable;-><init>()V

    sput-object v3, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    :cond_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mStateOffsets:[S

    aget-short v3, v3, p1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowBinary:[B

    array-length v5, v5

    sub-int/2addr v5, v3

    invoke-static {v4, v3, v5}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v7

    new-instance v20, Ljava/util/Vector;

    invoke-direct/range {v20 .. v20}, Ljava/util/Vector;-><init>()V

    const/4 v3, 0x1

    new-array v0, v3, [[Ljavax/microedition/lcdui/Image;

    move-object/from16 v21, v0

    const/4 v3, 0x1

    new-array v0, v3, [Lcom/dchoc/spriteobject/SpriteObject;

    move-object/from16 v22, v0

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v6

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v8

    new-instance v5, Lcom/dchoc/menuobject/MenuObject;

    invoke-direct {v5}, Lcom/dchoc/menuobject/MenuObject;-><init>()V

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v4, 0x0

    move/from16 v0, p1

    invoke-interface {v3, v0, v5, v4}, Lcom/dchoc/idead/FlowHandler;->processMenu(ILcom/dchoc/menuobject/MenuObject;I)V

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v4, p1

    invoke-interface/range {v3 .. v8}, Lcom/dchoc/idead/FlowHandler;->menuSetScreen(ILcom/dchoc/menuobject/MenuObject;III)V

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v4, v0, v5, v3}, Lcom/dchoc/idead/FlowHandler;->menuSetStyle(ILcom/dchoc/menuobject/MenuObject;I)V

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v6, -0x1

    move/from16 v0, p1

    invoke-interface {v4, v0, v3, v6}, Lcom/dchoc/idead/FlowHandler;->processText(III)Ljava/lang/String;

    move-result-object v11

    const/4 v3, 0x1

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-static {v0, v3, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v3, 0x0

    aget-object v3, v21, v3

    if-nez v3, :cond_3

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    aget-object v12, v22, v4

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v13

    if-nez v11, :cond_4

    if-nez v12, :cond_4

    if-nez v3, :cond_4

    :goto_1
    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v3

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v4

    const/16 v6, 0xff

    if-eq v4, v6, :cond_1

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v3}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v4}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v6, 0x0

    move/from16 v0, p1

    invoke-interface {v4, v0, v5, v3, v6}, Lcom/dchoc/idead/FlowHandler;->menuSetSoftkey(ILcom/dchoc/menuobject/MenuObject;II)V

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v3

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v4

    const/16 v6, 0xff

    if-eq v4, v6, :cond_2

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v3}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v4}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v6, 0x1

    move/from16 v0, p1

    invoke-interface {v4, v0, v5, v3, v6}, Lcom/dchoc/idead/FlowHandler;->menuSetSoftkey(ILcom/dchoc/menuobject/MenuObject;II)V

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v7, :cond_7

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v12

    packed-switch v12, :pswitch_data_0

    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    aget-object v3, v21, v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    goto :goto_0

    :cond_4
    if-eqz v12, :cond_5

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v9, p1

    move-object v10, v5

    invoke-interface/range {v8 .. v13}, Lcom/dchoc/idead/FlowHandler;->menuSetTitleBarDvc(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V

    goto :goto_1

    :cond_5
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v9, p1

    move-object v10, v5

    move-object v12, v3

    invoke-interface/range {v8 .. v13}, Lcom/dchoc/idead/FlowHandler;->menuSetTitleBar(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    goto :goto_1

    :pswitch_0
    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v4, v0, v3, v11}, Lcom/dchoc/idead/FlowHandler;->processText(III)Ljava/lang/String;

    move-result-object v13

    const/4 v3, 0x3

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-static {v0, v3, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v3, 0x0

    aget-object v15, v21, v3

    const/4 v3, 0x0

    aget-object v14, v22, v3

    invoke-static/range {v19 .. v19}, Lcom/dchoc/idead/FlowProcessor;->loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I

    move-result v16

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v9, p1

    move-object v10, v5

    invoke-interface/range {v8 .. v16}, Lcom/dchoc/idead/FlowHandler;->menuSetItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V

    goto :goto_3

    :pswitch_1
    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v4, v0, v3, v11}, Lcom/dchoc/idead/FlowHandler;->processText(III)Ljava/lang/String;

    move-result-object v12

    const/4 v3, 0x4

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-static {v0, v3, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v3, 0x0

    aget-object v14, v21, v3

    const/4 v3, 0x0

    aget-object v13, v22, v3

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v4

    new-array v15, v4, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v4, :cond_6

    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v6

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v8, v0, v6, v11}, Lcom/dchoc/idead/FlowHandler;->processText(III)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v15, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_6
    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-static {v0, v4, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v3, 0x0

    aget-object v17, v21, v3

    const/4 v3, 0x0

    aget-object v16, v22, v3

    invoke-static/range {v19 .. v19}, Lcom/dchoc/idead/FlowProcessor;->loadEvent(Lcom/dchoc/toolkit/DChocByteArray;)I

    move-result v18

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v9, p1

    move-object v10, v5

    invoke-interface/range {v8 .. v18}, Lcom/dchoc/idead/FlowHandler;->menuSetSwitchItem(ILcom/dchoc/menuobject/MenuObject;ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;[Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V

    goto/16 :goto_3

    :pswitch_2
    const/16 v3, 0x1b

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Lcom/dchoc/toolkit/DChocByteArray;->skip(I)V

    goto/16 :goto_3

    :pswitch_3
    const/16 v3, 0x1a

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Lcom/dchoc/toolkit/DChocByteArray;->skip(I)V

    goto/16 :goto_3

    :pswitch_4
    invoke-virtual/range {v19 .. v19}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v4, v0, v3, v11}, Lcom/dchoc/idead/FlowHandler;->processText(III)Ljava/lang/String;

    move-result-object v13

    const/4 v3, 0x1

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-static {v0, v3, v1, v2}, Lcom/dchoc/idead/FlowProcessor;->loadImagesOrAnimations(Lcom/dchoc/toolkit/DChocByteArray;I[[Ljavax/microedition/lcdui/Image;[Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v3, 0x0

    aget-object v15, v21, v3

    const/4 v3, 0x0

    aget-object v14, v22, v3

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v12, 0x1

    const/16 v16, -0x1

    move/from16 v9, p1

    move-object v10, v5

    invoke-interface/range {v8 .. v16}, Lcom/dchoc/idead/FlowHandler;->menuSetItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V

    goto/16 :goto_3

    :cond_7
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    const/4 v4, 0x1

    move/from16 v0, p1

    invoke-interface {v3, v0, v5, v4}, Lcom/dchoc/idead/FlowHandler;->processMenu(ILcom/dchoc/menuobject/MenuObject;I)V

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    move/from16 v0, p1

    invoke-interface {v3, v0, v5}, Lcom/dchoc/idead/FlowHandler;->menuSetSize(ILcom/dchoc/menuobject/MenuObject;)V

    const/4 v3, 0x0

    invoke-virtual {v5, v3}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aput-object v5, v3, p1

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v3

    if-lez v3, :cond_9

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v3

    new-array v5, v3, [S

    const/4 v3, 0x0

    move v4, v3

    :goto_5
    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v4, v3, :cond_8

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v5, v4

    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_5

    :cond_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/idead/FlowProcessor;->mMenuSoftkeyEvents:[[S

    aput-object v5, v3, p1

    :cond_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method private loadingScreenNeeded()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private processBranch(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0, p1}, Lcom/dchoc/idead/FlowHandler;->evaluateBranchCondition(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentBranch:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentBranch:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    goto :goto_0
.end method

.method private processEvent(I)V
    .locals 6

    const/4 v5, 0x0

    const/4 v1, -0x1

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    if-lez v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistory:[S

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    add-int/lit8 v2, v2, -0x1

    aget-short v0, v0, v2

    :goto_0
    if-ne p1, v1, :cond_1

    :cond_0
    :goto_1
    return-void

    :cond_1
    const/4 v2, -0x2

    if-ne p1, v2, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentGameScreen:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentGameScreen:[I

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentGameScreen:[I

    aget v0, v0, v5

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    goto :goto_1

    :cond_2
    const/4 v2, -0x3

    if-ne p1, v2, :cond_3

    iput-boolean v5, p0, Lcom/dchoc/idead/FlowProcessor;->mGoingForward:Z

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    goto :goto_1

    :cond_3
    if-ltz p1, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mEventTargets:[S

    aget-short v2, v2, p1

    if-eq v2, v1, :cond_5

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dchoc/idead/FlowProcessor;->mGoingForward:Z

    iput v2, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-direct {p0, v1}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSelectedItems:[B

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v4}, Lcom/dchoc/menuobject/MenuObject;->getSelectedItem()I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    :cond_4
    if-ne v0, v2, :cond_6

    iput-boolean v5, p0, Lcom/dchoc/idead/FlowProcessor;->mGoingForward:Z

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, p1}, Lcom/dchoc/idead/FlowHandler;->eventOccurred(II)V

    goto :goto_1

    :cond_6
    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStoreStateToHistory:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistory:[S

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/idead/FlowProcessor;->mStateHistoryPointer:I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    int-to-short v2, v2

    aput-short v2, v0, v1

    goto :goto_2

    :cond_7
    move v0, v1

    goto :goto_0
.end method

.method private processSoftkeyEvent(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getSoftKeyType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, -0x3

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    :cond_0
    return-void
.end method

.method private releaseCurrentState()V
    .locals 5

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v1, -0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mReloadStateGroup:Z

    if-eqz v0, :cond_1

    iput-boolean v4, p0, Lcom/dchoc/idead/FlowProcessor;->mReloadStateGroup:Z

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuScreenCount:I

    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->removeFromMenuCache(I)V

    goto :goto_0

    :cond_0
    sput-object v2, Lcom/dchoc/idead/FlowProcessor;->smMenuResourceHashtable:Ljava/util/Hashtable;

    iput-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    aget-byte v2, v0, v2

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    aget-byte v0, v0, v3

    :goto_1
    if-eq v0, v1, :cond_6

    if-eq v0, v2, :cond_8

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v1, v0, v2}, Lcom/dchoc/idead/FlowHandler;->isChildGroup(II)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupInMemory:[Z

    array-length v0, v0

    :goto_2
    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupInMemory:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_9

    if-eq v1, v2, :cond_9

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0, v1, v2}, Lcom/dchoc/idead/FlowHandler;->unloadStateGroup(II)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    array-length v0, v0

    :cond_2
    :goto_3
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_5

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    aget-byte v3, v3, v0

    if-ne v3, v1, :cond_2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v3, v3, v0

    if-eqz v3, :cond_3

    :cond_3
    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->removeFromMenuCache(I)V

    goto :goto_3

    :cond_4
    move v0, v1

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupInMemory:[Z

    aput-boolean v4, v0, v1

    move v0, v1

    goto :goto_2

    :cond_6
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->isMenuState(I)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_7

    :cond_7
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->removeFromMenuCache(I)V

    :cond_8
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-interface {v0, v1, v2}, Lcom/dchoc/idead/FlowHandler;->unloadState(II)V

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->deactivateState()V

    return-void

    :cond_9
    move v0, v1

    goto :goto_2
.end method

.method private removeFromMenuCache(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/dchoc/menuobject/MenuObject;->releaseScreen()V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadedMenus:[Lcom/dchoc/menuobject/MenuObject;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    :cond_0
    return-void
.end method

.method private setFlowTransitionState(I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mTransitionTime:I

    iput p1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    return-void
.end method

.method private updateLoading()V
    .locals 5

    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    if-ge v0, v1, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :cond_0
    iget-boolean v2, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoading:Z

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadNext()V

    :goto_0
    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int v2, v2

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    if-ge v3, v4, :cond_1

    const/16 v3, 0x32

    if-lt v2, v3, :cond_0

    :cond_1
    :goto_1
    return-void

    :cond_2
    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupLoadingCount:I

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroups:[B

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    aget-byte v3, v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v4, v3, v2}, Lcom/dchoc/idead/FlowHandler;->loadStateGroup(II)V

    goto :goto_0

    :cond_3
    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateGroupLoadingCount:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateLoadingCount:I

    if-ge v2, v3, :cond_4

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    invoke-interface {v3, v4, v2}, Lcom/dchoc/idead/FlowHandler;->loadState(II)V

    goto :goto_0

    :cond_4
    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mStateLoadingCount:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/idead/FlowProcessor;->mMenusToLoad:[S

    aget-short v2, v3, v2

    :try_start_0
    invoke-direct {p0, v2}, Lcom/dchoc/idead/FlowProcessor;->loadMenu(I)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    goto :goto_0

    :cond_5
    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoading:Z

    if-nez v0, :cond_6

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->getAdditionalLoadingCount()I

    move-result v0

    if-lez v0, :cond_6

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iput v0, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoading:Z

    goto :goto_1

    :cond_6
    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->isFinalLoadingStepDelayDone()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->activateNextTransitionState()V

    goto :goto_1
.end method


# virtual methods
.method public controllerActivated()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->controllerActivated()V

    return-void
.end method

.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 3

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->isLoadingScreen()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-virtual {p0}, Lcom/dchoc/idead/FlowProcessor;->getLoadingPercentage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/dchoc/idead/FlowHandler;->drawLoadingScreen(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, p1}, Lcom/dchoc/idead/FlowHandler;->doDraw(ILjavax/microedition/lcdui/Graphics;)V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget-object v2, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-interface {v0, v1, p1, v2}, Lcom/dchoc/idead/FlowHandler;->drawMenu(ILjavax/microedition/lcdui/Graphics;Lcom/dchoc/menuobject/MenuObject;)V

    goto :goto_0
.end method

.method public doPostDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method public getLoadingPercentage()I
    .locals 3

    const/4 v0, -0x1

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/FlowProcessor;->mInFinalLoadingStep:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x64

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoadingPercentage:I

    rsub-int/lit8 v0, v0, 0x64

    iget-boolean v1, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoading:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mDavinciLoadingPercentage:I

    mul-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mLoadingCounter:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMaxLoadingCount:I

    div-int/2addr v0, v1

    goto :goto_0
.end method

.method public keyEventOccurred(II)V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->ignoreControlEvents()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/menuobject/MenuObject;->keyEventOccurred(II)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, p1, p2}, Lcom/dchoc/idead/FlowHandler;->keyEventOccurred(III)V

    goto :goto_0
.end method

.method public keyEventOccurred(III[C)V
    .locals 6

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->ignoreControlEvents()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/idead/FlowHandler;->keyEventOccurred(IIII[C)V

    goto :goto_0
.end method

.method public languageChanged()V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->clearCache()V

    return-void
.end method

.method public licenseManagerActivated()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->licenseManagerActivated()V

    return-void
.end method

.method public logicUpdate(I)V
    .locals 8

    const/4 v0, 0x0

    const/4 v2, 0x1

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowTransitionState:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->updateLoading()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mNextState:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->changeState()V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v3, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v1, v3, p1}, Lcom/dchoc/idead/FlowHandler;->logicUpdate(II)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v1, p1}, Lcom/dchoc/menuobject/MenuObject;->logicUpdate(I)[I

    move-result-object v3

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSelectedItems:[B

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    iget-object v5, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v5}, Lcom/dchoc/menuobject/MenuObject;->getSelectedItem()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    if-eqz v3, :cond_0

    aget v1, v3, v0

    if-ne v1, v2, :cond_3

    aget v0, v3, v2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    goto :goto_0

    :cond_3
    aget v1, v3, v0

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/FlowProcessor;->mMenuSoftkeyEvents:[[S

    iget v4, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    aget-object v4, v1, v4

    if-eqz v4, :cond_5

    move v1, v0

    :cond_4
    :goto_1
    array-length v5, v4

    if-ge v0, v5, :cond_6

    add-int/lit8 v5, v0, 0x1

    aget-short v6, v4, v0

    add-int/lit8 v0, v5, 0x1

    aget-short v5, v4, v5

    aget v7, v3, v2

    if-ne v6, v7, :cond_4

    invoke-direct {p0, v5}, Lcom/dchoc/idead/FlowProcessor;->processEvent(I)V

    move v1, v2

    goto :goto_1

    :cond_5
    move v1, v0

    :cond_6
    if-nez v1, :cond_0

    aget v0, v3, v2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/FlowProcessor;->processSoftkeyEvent(I)V

    goto :goto_0
.end method

.method public memoryWarning()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->isLoadingScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->memoryWarning()V

    goto :goto_0
.end method

.method public pause()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->isLoadingScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v0}, Lcom/dchoc/menuobject/MenuObject;->stopScrolling()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->pauseGame()V

    goto :goto_0
.end method

.method public pointerEventOccurred(III)V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->ignoreControlEvents()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/menuobject/MenuObject;->pointerEventOccurred(III)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, p1, p2, p3}, Lcom/dchoc/idead/FlowHandler;->pointerEventOccurred(IIII)V

    goto :goto_0
.end method

.method public resume()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->isLoadingScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentMenu:Lcom/dchoc/menuobject/MenuObject;

    invoke-virtual {v0}, Lcom/dchoc/menuobject/MenuObject;->stopScrolling()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->resumeGame()V

    goto :goto_0
.end method

.method public screenSizeChanged()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->clearCache()V

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    invoke-interface {v0}, Lcom/dchoc/idead/FlowHandler;->screenSizeChanged()V

    return-void
.end method

.method public touchEventOccurred([[I[I)V
    .locals 2

    invoke-direct {p0}, Lcom/dchoc/idead/FlowProcessor;->ignoreControlEvents()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/FlowProcessor;->mFlowHandler:Lcom/dchoc/idead/FlowHandler;

    iget v1, p0, Lcom/dchoc/idead/FlowProcessor;->mCurrentState:I

    invoke-interface {v0, v1, p1, p2}, Lcom/dchoc/idead/FlowHandler;->touchEventOccurred(I[[I[I)V

    goto :goto_0
.end method
