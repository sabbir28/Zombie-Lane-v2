.class public Lcom/dchoc/idead/objects/DynamicObject;
.super Lcom/dchoc/idead/objects/InteractiveObject;


# static fields
.field public static final DIRECTION_DOWN:I = 0x0

.field public static final DIRECTION_LEFT:I = 0x3

.field public static final DIRECTION_RIGHT:I = 0x2

.field public static final DIRECTION_UP:I = 0x1


# instance fields
.field protected mDirection:I

.field protected mInitialSpeed:F

.field protected mSpeed:Lcom/dchoc/math/Vec2;

.field protected mTargetPosition:Lcom/dchoc/math/Vec2;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/objects/InteractiveObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    return-void
.end method


# virtual methods
.method protected calculateSpeed(FFF)V
    .locals 8

    const/4 v7, 0x0

    float-to-double v0, p2

    float-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/math/Trigonometry;->atan2(DD)D

    move-result-wide v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    float-to-double v5, p3

    mul-double/2addr v3, v5

    double-to-float v3, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    float-to-double v4, p3

    mul-double/2addr v0, v4

    double-to-float v0, v0

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/math/Vec2;->set(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    cmpl-float v0, v0, v7

    if-ltz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x3

    iput v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    cmpl-float v0, v0, v7

    if-ltz v0, :cond_2

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    goto :goto_0
.end method

.method public getDirection()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    return v0
.end method

.method public getInitialSpeed()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mInitialSpeed:F

    return v0
.end method

.method public getTargetX()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public getTargetY()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method

.method public init(FFLcom/dchoc/idead/items/Item;F)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/InteractiveObject;->init(FFLcom/dchoc/idead/items/Item;)V

    iput p4, p0, Lcom/dchoc/idead/objects/DynamicObject;->mInitialSpeed:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    return-void
.end method

.method public logicUpdate(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/objects/DynamicObject;->updatePosition(I)V

    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/InteractiveObject;->logicUpdate(I)I

    move-result v0

    return v0
.end method

.method public moveTo(FF)Z
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    sub-float v1, p2, v1

    iget v2, p0, Lcom/dchoc/idead/objects/DynamicObject;->mInitialSpeed:F

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/idead/objects/DynamicObject;->calculateSpeed(FFF)V

    const/4 v0, 0x1

    return v0
.end method

.method public resetSpeed()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/math/Vec2;->set(FF)V

    return-void
.end method

.method public setDirection(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mDirection:I

    return-void
.end method

.method public setInitialSpeed(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mInitialSpeed:F

    return-void
.end method

.method public updatePosition(I)V
    .locals 7

    const/high16 v3, 0x447a0000    # 1000.0f

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    cmpl-float v0, v0, v6

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    cmpl-float v0, v0, v6

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    int-to-float v1, p1

    div-float/2addr v1, v3

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    int-to-float v2, p1

    div-float/2addr v2, v3

    mul-float/2addr v1, v2

    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v3}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v5}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/DynamicObject;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/objects/DynamicObject;->setPosition(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/objects/DynamicObject;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v6, v6}, Lcom/dchoc/math/Vec2;->set(FF)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/idead/objects/DynamicObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/objects/DynamicObject;->setPosition(FF)V

    goto :goto_0
.end method
