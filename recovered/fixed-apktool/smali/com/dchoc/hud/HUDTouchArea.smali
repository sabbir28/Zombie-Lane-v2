.class public final Lcom/dchoc/hud/HUDTouchArea;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final MIN_DELTA_FOR_INERTIA:I = 0xf

.field private static final MIN_DELTA_FOR_SWIPE:I = 0xf

.field private static final SCROLLBAR_ALPHA_NORMAL:F = 0.75f

.field private static final SCROLLBAR_DISAPPEARING_TIME:I = 0x3e8

.field private static final SCROLLBAR_STATE_ACTIVE:I = 0x1

.field private static final SCROLLBAR_STATE_DISAPPEARING:I = 0x2

.field private static final SCROLLBAR_STATE_INACTIVE:I = 0x0

.field private static final STATE_ADDING_ELEMENT:I = 0x7

.field private static final STATE_DEFAULT:I = 0x0

.field private static final STATE_DRAGGING:I = 0x2

.field private static final STATE_EMPTY:I = -0x1

.field private static final STATE_GOTO_NEXT_PAGE:I = 0xa

.field private static final STATE_GOTO_PAGE:I = 0xc

.field private static final STATE_GOTO_PREVIOUS_PAGE:I = 0xb

.field private static final STATE_PRESSED:I = 0x1

.field private static final STATE_REMOVING_ELEMENT:I = 0x8

.field private static final STATE_SWIPING_TO_PAGE:I = 0x9

.field private static final STATE_USING_AUTOADJUST_TO_LEFT_BORDER_FROM_LEFT:I = 0xd

.field private static final STATE_USING_AUTOADJUST_TO_LEFT_BORDER_FROM_RIGHT:I = 0x4

.field private static final STATE_USING_AUTOADJUST_TO_PAGE:I = 0x6

.field private static final STATE_USING_AUTOADJUST_TO_RIGHT_BORDER:I = 0x5

.field private static final STATE_USING_INERTIA:I = 0x3


# instance fields
.field private CLIP_SIZE:I

.field private ICON_HEIGHT:I

.field private ICON_SPACE:I

.field private ICON_WIDTH:I

.field private autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

.field private autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

.field private containerDelta:I

.field private containerSize:I

.field private containerTargetDelta:I

.field private currentPage:I

.field private iconsPerPage:I

.field private inertiaController:Lcom/dchoc/hud/HUDSpeedController;

.field private lastDragDistance:I

.field private mBackground:Lcom/dchoc/hud/RoundRectangle;

.field private mCenterItemsVertically:Z

.field private mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

.field private mHasFadingBorder:Z

.field private mHasInertia:Z

.field private mHasScrollbar:Z

.field private mHasSwipingBetweenPages:Z

.field private mHideItems:Z

.field private mIsClippingEnabled:Z

.field private mIsPageAligned:Z

.field private mIsSorted:Z

.field private mIsSortingAnimated:Z

.field private mIsSortingByIntegers:Z

.field private mItems:Ljava/util/Vector;

.field private mMask:Lcom/dchoc/hud/RoundRectangle;

.field private mOverlay:Lcom/dchoc/hud/RoundRectangle;

.field private mScrollbarLastTime:J

.field private mScrollbarState:I

.field private mState:I

.field private numberOfPages:I

.field private pageSize:I

.field private param:I


# direct methods
.method public constructor <init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsClippingEnabled:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingAnimated:Z

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    iput-object p4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    iput-boolean p6, p0, Lcom/dchoc/hud/HUDTouchArea;->mCenterItemsVertically:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSorted:Z

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsPageAligned:Z

    iput-boolean p2, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasInertia:Z

    iput-boolean p3, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasSwipingBetweenPages:Z

    new-instance v0, Lcom/dchoc/hud/HUDSpeedController;

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDSpeedController;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->inertiaController:Lcom/dchoc/hud/HUDSpeedController;

    new-instance v0, Lcom/dchoc/hud/HUDSpeedController;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDSpeedController;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    new-instance v0, Lcom/dchoc/hud/HUDSpeedController;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDSpeedController;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iput-object p5, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {p4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    invoke-virtual {p4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->calculateContainer()V

    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconPosition(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    invoke-virtual {p4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    return-void
.end method

.method private calculateContainer()V
    .locals 8

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_WIDTH:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    iput v5, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsPageAligned:Z

    if-eqz v0, :cond_4

    iput v5, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    iput v5, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :goto_1
    if-lez v0, :cond_3

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/dchoc/hud/HUDItem;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mCenterItemsVertically:Z

    if-eqz v1, :cond_1

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getWidth()I

    move-result v3

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getHeight()I

    move-result v4

    new-instance v0, Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    iget-object v7, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v7

    sub-int/2addr v7, v4

    shr-int/lit8 v7, v7, 0x1

    add-int/2addr v2, v7

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/spriteobject/CollisionBox;-><init>(IIIII)V

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    if-ltz v1, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    :goto_2
    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_WIDTH:I

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDItem;->getSpace()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    goto/16 :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_2

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    :cond_4
    return-void
.end method

.method private calculateIconPosition(I)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDItem;->setTouchAreaParent(Lcom/dchoc/hud/HUDTouchArea;)V

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v1, p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDItem;->setY(I)V

    :cond_0
    return-void
.end method

.method private calculateIconTargetPosition(I)V
    .locals 4

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDItem;->setTouchAreaParent(Lcom/dchoc/hud/HUDTouchArea;)V

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v1, p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDItem;->setTargetY(I)V

    :cond_0
    return-void
.end method

.method private drawScrollbar()V
    .locals 9

    const/4 v4, 0x0

    const/high16 v3, 0x3f400000    # 0.75f

    const/high16 v1, 0x40a00000    # 5.0f

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasScrollbar:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-static {v4, v4, v0, v2}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    int-to-float v0, v4

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    int-to-float v2, v4

    mul-float/2addr v0, v2

    int-to-float v2, v4

    cmpl-float v2, v0, v2

    if-lez v2, :cond_0

    int-to-float v0, v4

    :cond_0
    cmpg-float v2, v0, v1

    if-gez v2, :cond_1

    move v0, v1

    :cond_1
    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    int-to-float v2, v2

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    int-to-float v5, v5

    div-float/2addr v2, v5

    neg-float v2, v2

    int-to-float v5, v4

    mul-float/2addr v2, v5

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-lez v5, :cond_7

    const/4 v2, 0x0

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    int-to-float v5, v5

    sub-float/2addr v0, v5

    move v8, v2

    move v2, v0

    move v0, v8

    :goto_0
    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v6, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    if-ge v5, v6, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v6, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v5, v6

    sub-int/2addr v0, v5

    int-to-float v0, v0

    sub-float v0, v2, v0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_2

    move v0, v1

    :cond_2
    int-to-float v2, v4

    sub-float/2addr v2, v0

    :goto_1
    cmpg-float v4, v0, v1

    if-gez v4, :cond_5

    :goto_2
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarLastTime:J

    sub-long/2addr v4, v6

    long-to-float v0, v4

    mul-float/2addr v0, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v0, v4

    sub-float v0, v3, v0

    :goto_3
    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    const v0, 0x808080

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit8 v0, v0, -0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    add-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, 0x4

    float-to-int v1, v1

    invoke-static {v0, v2, v3, v1}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_3
    return-void

    :cond_4
    move v0, v3

    goto :goto_3

    :cond_5
    move v1, v0

    goto :goto_2

    :cond_6
    move v8, v0

    move v0, v2

    move v2, v8

    goto :goto_1

    :cond_7
    move v8, v2

    move v2, v0

    move v0, v8

    goto :goto_0
.end method

.method private isInsideTouchArea(II)Z
    .locals 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_0
    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    if-nez v3, :cond_1

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    add-int v4, v2, v3

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    add-int v3, v0, v2

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_WIDTH:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    :goto_1
    if-gt v4, p1, :cond_0

    add-int/2addr v2, v4

    if-gt p1, v2, :cond_0

    if-gt v3, p2, :cond_0

    add-int/2addr v0, v3

    if-gt p2, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int v4, v2, v3

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int v3, v0, v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v1

    move v2, v1

    goto :goto_0
.end method

.method private setState(I)V
    .locals 7

    const/16 v3, 0x64

    const/16 v4, 0xc8

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    :cond_1
    iput p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    return-void

    :pswitch_1
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->getCurrentPage()I

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarLastTime:J

    goto :goto_0

    :pswitch_2
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->param:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->param:I

    neg-int v1, v1

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    mul-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    mul-int/lit16 v0, v0, 0xc8

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto :goto_0

    :pswitch_3
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto :goto_0

    :pswitch_4
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    add-int/lit8 v0, v0, -0x1

    neg-int v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto :goto_0

    :pswitch_5
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    if-gez v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    :goto_1
    neg-int v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto/16 :goto_0

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :pswitch_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->inertiaController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto/16 :goto_0

    :pswitch_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    neg-int v1, v1

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto/16 :goto_0

    :pswitch_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    neg-int v1, v1

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto/16 :goto_0

    :pswitch_9
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v2, v3

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    goto/16 :goto_0

    :pswitch_a
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_4

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    :cond_3
    :goto_2
    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    goto/16 :goto_0

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    goto :goto_2

    :pswitch_b
    const v0, 0x7fffffff

    move v2, v1

    move v3, v0

    move v0, v1

    :goto_3
    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    if-ge v0, v4, :cond_6

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v4, v0

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v5, v0

    iget v6, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v5, v6

    add-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v5, v6, :cond_5

    move v2, v0

    move v3, v4

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v0, v2

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v0, v3

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v2, v3

    add-int/2addr v0, v2

    neg-int v0, v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0xfa

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDSpeedController;->setParameters(II)V

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-ne v0, v2, :cond_0

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_a
        :pswitch_6
        :pswitch_8
        :pswitch_9
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_7
    .end packed-switch
.end method


# virtual methods
.method public addItem(Lcom/dchoc/hud/HUDItem;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v2, 0x0

    iput v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    add-int v3, v1, v6

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v3, v4

    add-int v4, v1, v6

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v4, v5

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDItem;->setTargetY(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v6}, Lcom/dchoc/hud/HUDItem;->setY(I)V

    invoke-virtual {p1, p0}, Lcom/dchoc/hud/HUDItem;->setTouchAreaParent(Lcom/dchoc/hud/HUDTouchArea;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, p1, v2}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSorted:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->sortItems()V

    :goto_1
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->calculateContainer()V

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconPosition(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_1
.end method

.method public addItems(Ljava/util/Vector;)V
    .locals 2

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_0
    if-ltz v1, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 8

    const/4 v7, 0x4

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasFadingBorder:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->drawScrollbar()V

    :cond_3
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    if-nez v0, :cond_6

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-boolean v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsClippingEnabled:Z

    if-eqz v3, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->setTouchAreaClip()V

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->draw()V

    :cond_5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_6
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasFadingBorder:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mOverlay:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mOverlay:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    :cond_7
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasFadingBorder:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mMask:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mMask:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    :cond_8
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-static {v2, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v3, :cond_9

    const/16 v3, 0xff

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v4, v0

    iget-object v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    invoke-static {v3, v4, v5, v6}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_9
    const v3, 0xff00

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    :goto_2
    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    if-ge v2, v3, :cond_0

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v3, v2

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->iconsPerPage:I

    mul-int/2addr v4, v2

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v4, v5

    add-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    add-int/2addr v4, v1

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    add-int/2addr v5, v0

    iget v6, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v5, v6

    add-int/2addr v3, v5

    invoke-static {v4, v3, v7, v7}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_a
    move v0, v2

    move v1, v2

    goto :goto_1
.end method

.method public getClipAreaHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getClipAreaWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    return v0
.end method

.method public getClipAreaX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getClipAreaY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getContainerX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosX:I

    goto :goto_0
.end method

.method public getContainerY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mPosY:I

    goto :goto_0
.end method

.method public getCurrentPage()I
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsPageAligned:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    neg-int v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getItems()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    return-object v0
.end method

.method public getNumberOfPages()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    return v0
.end method

.method public gotoNextPage()V
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->getNumberOfPages()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_0
    return-void
.end method

.method public gotoPage(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/dchoc/hud/HUDTouchArea;->param:I

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_0
    return-void
.end method

.method public gotoPreviousPage()V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->getCurrentPage()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_0
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isHideItems()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    return v0
.end method

.method public isSorted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSorted:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 7

    const/4 v6, 0x5

    const/4 v5, 0x4

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItem;->logicUpdate(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    packed-switch v0, :pswitch_data_0

    :cond_3
    :goto_2
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    packed-switch v0, :pswitch_data_1

    :pswitch_1
    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->inertiaController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->inertiaController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-nez v0, :cond_9

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-lez v0, :cond_7

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_0

    :pswitch_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarLastTime:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x3e8

    cmp-long v0, v0, v3

    if-ltz v0, :cond_3

    iput v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mScrollbarState:I

    goto :goto_2

    :pswitch_4
    const/4 v0, 0x1

    move v1, v2

    move v3, v0

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->isMoving()Z

    move-result v0

    if-eqz v0, :cond_4

    move v3, v2

    :cond_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_5
    if-eqz v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_6

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_0

    :cond_6
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_0

    :cond_7
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-ge v0, v1, :cond_8

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :cond_8
    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :cond_9
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    div-int/lit8 v1, v1, 0x4

    if-le v0, v1, :cond_a

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :cond_a
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    div-int/lit8 v2, v2, 0x4

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_0

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-lez v0, :cond_0

    iput v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :pswitch_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-gez v0, :cond_0

    iput v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :pswitch_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToBorderController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    :pswitch_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDSpeedController;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->autoadjustToPageController:Lcom/dchoc/hud/HUDSpeedController;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSpeedController;->getCurrentSpeed()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    if-ge v1, v3, :cond_b

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    if-lt v1, v3, :cond_b

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iput v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_b
    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v3, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    if-le v1, v3, :cond_c

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    sub-int v0, v1, v0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    if-gt v0, v1, :cond_c

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_c
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    if-ne v0, v1, :cond_0

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_4
        :pswitch_4
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 7

    const/4 v6, 0x5

    const/4 v5, 0x4

    const/4 v2, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->isInsideTouchArea(II)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->isInsideTouchArea(II)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItem;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mState:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->isInsideTouchArea(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-ne v0, v3, :cond_4

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-ne v0, v4, :cond_0

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getDeltaY()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v1

    if-ne v1, v3, :cond_8

    if-eqz v0, :cond_5

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    :cond_5
    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-gez v1, :cond_6

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-gt v1, v2, :cond_7

    :cond_6
    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    :goto_2
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :cond_7
    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    goto :goto_2

    :cond_8
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-ne v0, v4, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasInertia:Z

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0xf

    if-lt v0, v1, :cond_b

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-lez v0, :cond_9

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    if-lez v0, :cond_9

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :goto_3
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :cond_9
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-ge v0, v1, :cond_a

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    if-gez v0, :cond_a

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_a
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_b
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsPageAligned:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasSwipingBetweenPages:Z

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0xf

    if-lt v0, v1, :cond_e

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    if-lez v0, :cond_c

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    if-gtz v0, :cond_d

    :cond_c
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->numberOfPages:I

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_e

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->lastDragDistance:I

    if-gez v0, :cond_e

    :cond_d
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_e
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsPageAligned:Z

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-gez v0, :cond_f

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-le v0, v1, :cond_f

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_f
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    if-lez v0, :cond_10

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_10
    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-ge v0, v1, :cond_12

    iget v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerSize:I

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->CLIP_SIZE:I

    if-ge v0, v1, :cond_11

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_11
    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :cond_12
    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    goto :goto_3

    :pswitch_4
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->isInsideTouchArea(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :pswitch_5
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->isInsideTouchArea(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method public refresh()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->refresh()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeItem(Lcom/dchoc/hud/HUDItem;)V
    .locals 6

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_HEIGHT:I

    mul-int/2addr v3, v4

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, p0, Lcom/dchoc/hud/HUDTouchArea;->ICON_SPACE:I

    mul-int/2addr v4, v5

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDItem;->setTargetY(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->calculateContainer()V

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_1
    return-void

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public removeItems()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->calculateContainer()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    :cond_0
    return-void
.end method

.method public resetPosition()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerTargetDelta:I

    return-void
.end method

.method public setAnimatedSorting(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingAnimated:Z

    return-void
.end method

.method public setClipping(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsClippingEnabled:Z

    return-void
.end method

.method public setFadingBorder(Z)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasFadingBorder:Z

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mBackground:Lcom/dchoc/hud/RoundRectangle;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mOverlay:Lcom/dchoc/hud/RoundRectangle;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mMask:Lcom/dchoc/hud/RoundRectangle;

    :cond_0
    return-void
.end method

.method public setHideItems(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mHideItems:Z

    return-void
.end method

.method public setPage(I)V
    .locals 2

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTouchArea;->getNumberOfPages()I

    move-result v0

    if-ge p1, v0, :cond_0

    neg-int v0, p1

    iget v1, p0, Lcom/dchoc/hud/HUDTouchArea;->pageSize:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDTouchArea;->containerDelta:I

    iput p1, p0, Lcom/dchoc/hud/HUDTouchArea;->currentPage:I

    :cond_0
    return-void
.end method

.method public setParent(Lcom/dchoc/hud/HUDObject;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    return-void
.end method

.method public setScrollbar(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mHasScrollbar:Z

    return-void
.end method

.method public setSortByStrings()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    return-void
.end method

.method public setSorted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSorted:Z

    return-void
.end method

.method public setTouchAreaClip()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDTouchArea;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTouchArea;->mClipArea:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_0
    return-void
.end method

.method public sortItems()V
    .locals 11

    const/4 v2, 0x0

    const/4 v0, 0x0

    iget-object v8, p0, Lcom/dchoc/hud/HUDTouchArea;->mItems:Ljava/util/Vector;

    move v7, v0

    move-object v3, v2

    move v4, v0

    move v1, v0

    :goto_0
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v7, v0, :cond_7

    invoke-virtual {v8, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-boolean v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    if-eqz v5, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getParameterForSort()I

    move-result v5

    :goto_1
    add-int/lit8 v1, v7, 0x1

    move v6, v1

    move-object v1, v2

    move v2, v4

    move v4, v5

    move-object v5, v0

    :goto_2
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v6, v0, :cond_6

    invoke-virtual {v8, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-boolean v9, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    if-eqz v9, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getParameterForSort()I

    move-result v2

    :goto_3
    iget-boolean v9, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    if-eqz v9, :cond_0

    if-lt v2, v4, :cond_1

    :cond_0
    iget-boolean v9, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    if-nez v9, :cond_8

    invoke-virtual {v3, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_8

    :cond_1
    invoke-virtual {v8, v0, v7}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-virtual {v8, v5, v6}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingAnimated:Z

    if-eqz v0, :cond_4

    invoke-direct {p0, v7}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconTargetPosition(I)V

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconTargetPosition(I)V

    :goto_4
    invoke-virtual {v8, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-boolean v5, p0, Lcom/dchoc/hud/HUDTouchArea;->mIsSortingByIntegers:Z

    if-eqz v5, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getParameterForSort()I

    move-result v4

    move-object v10, v3

    move v3, v4

    move-object v4, v0

    move-object v0, v10

    :goto_5
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    move-object v5, v4

    move v4, v3

    move-object v3, v0

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getStringForSort()Ljava/lang/String;

    move-result-object v3

    move v5, v1

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getStringForSort()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_4
    invoke-direct {p0, v7}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconPosition(I)V

    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDTouchArea;->calculateIconPosition(I)V

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getStringForSort()Ljava/lang/String;

    move-result-object v3

    move-object v10, v3

    move v3, v4

    move-object v4, v0

    move-object v0, v10

    goto :goto_5

    :cond_6
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    move-object v10, v1

    move v1, v4

    move v4, v2

    move-object v2, v10

    goto/16 :goto_0

    :cond_7
    invoke-direct {p0}, Lcom/dchoc/hud/HUDTouchArea;->calculateContainer()V

    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    return-void

    :cond_8
    move-object v0, v3

    move v3, v4

    move-object v4, v5

    goto :goto_5
.end method

.method public unpress()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTouchArea;->setState(I)V

    return-void
.end method
