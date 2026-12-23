.class public Lcom/dchoc/idead/isometric/Camera;
.super Lcom/dchoc/math/Rect2;


# instance fields
.field private mBoundsHeight:F

.field private mBoundsWidth:F

.field private mBoundsX:F

.field private mBoundsY:F

.field private mDeltaTime:I

.field private mDeltaX:F

.field private mDeltaY:F

.field private mFlyDeltaX:F

.field private mFlyDeltaY:F

.field private mFlyTimeMax:I

.field private mFlyTimer:I

.field private mFlyTo:Z

.field private mFreeScroll:Z

.field private mOldX:F

.field private mOldY:F


# direct methods
.method public constructor <init>(FFFF)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/dchoc/math/Rect2;-><init>(FFFF)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaTime:I

    iput v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    iput v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    invoke-virtual {p0, v1, v1, v1, v1}, Lcom/dchoc/idead/isometric/Camera;->setBounds(FFFF)V

    return-void
.end method

.method private updateFlyPosition(I)V
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimeMax:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimeMax:I

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mOldX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimeMax:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mOldY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimeMax:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    return-void
.end method


# virtual methods
.method public flyTo(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 4

    const/high16 v3, 0x40000000    # 2.0f

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mOldX:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mOldY:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimer:I

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsWidth()F

    move-result v1

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsHeight()F

    move-result v2

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/Camera;->getWidth()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/Camera;->getHeight()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    sub-float v0, v2, v0

    neg-float v0, v0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaX:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    sub-float/2addr v0, v1

    neg-float v0, v0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaY:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaX:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaY:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaX:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    :goto_1
    const/high16 v2, 0x43fa0000    # 500.0f

    mul-float/2addr v0, v2

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTimeMax:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyDeltaY:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    goto :goto_1
.end method

.method public getWorldX1()F
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    return v0
.end method

.method public getWorldX2()F
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    return v0
.end method

.method public getWorldY1()F
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    return v0
.end method

.method public getWorldY2()F
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    return v0
.end method

.method public isFreeScroll()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFreeScroll:Z

    return v0
.end method

.method public logicUpdate(I)I
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/idead/isometric/Camera;->updateFlyPosition(I)V

    :goto_0
    return v5

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaTime:I

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFreeScroll:Z

    if-eqz v0, :cond_4

    const v0, 0x3e99999a    # 0.3f

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaTime:I

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_5

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    :cond_1
    :goto_1
    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_6

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    :cond_2
    :goto_2
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    iput v4, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    iput v4, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iput v4, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    iput v4, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    goto :goto_0

    :cond_5
    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v3, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    add-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v3, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v2, v3

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    goto :goto_1

    :cond_6
    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v3, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    add-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v3, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v2, v3

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    goto :goto_2
.end method

.method public move(FF)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaX:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    return-void
.end method

.method public moveTo(FF)V
    .locals 1

    iput p1, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iput p2, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    return-void
.end method

.method public moveToWithBounds(FF)V
    .locals 3

    iput p1, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iput p2, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    :cond_0
    :goto_0
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    :cond_1
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/Camera;->mFlyTo:Z

    return-void

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mWidth:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mX:F

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/isometric/Camera;->mHeight:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mY:F

    goto :goto_1
.end method

.method public setBounds(FFFF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsX:F

    iput p2, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsY:F

    iput p3, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsWidth:F

    iput p4, p0, Lcom/dchoc/idead/isometric/Camera;->mBoundsHeight:F

    return-void
.end method

.method public setFreeScroll(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/idead/isometric/Camera;->mFreeScroll:Z

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/isometric/Camera;->mDeltaTime:I

    :cond_0
    return-void
.end method
