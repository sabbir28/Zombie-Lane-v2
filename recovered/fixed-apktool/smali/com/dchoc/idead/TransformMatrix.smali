.class public Lcom/dchoc/idead/TransformMatrix;
.super Ljava/lang/Object;


# instance fields
.field private mA:F

.field private mB:F

.field private mC:F

.field private mD:F

.field private mTX:F

.field private mTY:F


# direct methods
.method public constructor <init>(FFFFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iput p2, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iput p3, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iput p4, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iput p5, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iput p6, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method


# virtual methods
.method public clone()Lcom/dchoc/idead/TransformMatrix;
    .locals 7

    new-instance v0, Lcom/dchoc/idead/TransformMatrix;

    iget v1, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iget v2, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iget v4, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iget v5, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iget v6, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/TransformMatrix;-><init>(FFFFFF)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/idead/TransformMatrix;->clone()Lcom/dchoc/idead/TransformMatrix;

    move-result-object v0

    return-object v0
.end method

.method public identity()V
    .locals 2

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    iput v1, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iput v1, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method

.method public invert()V
    .locals 8

    iget v0, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iget v1, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iget v2, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iget v4, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iget v5, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    mul-float v6, v0, v3

    mul-float v7, v1, v2

    sub-float/2addr v6, v7

    div-float v7, v3, v6

    iput v7, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    neg-float v7, v1

    div-float/2addr v7, v6

    iput v7, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    neg-float v7, v2

    div-float/2addr v7, v6

    iput v7, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    div-float v7, v0, v6

    iput v7, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    mul-float/2addr v2, v5

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    div-float/2addr v2, v6

    iput v2, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    mul-float/2addr v0, v5

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    neg-float v0, v0

    div-float/2addr v0, v6

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method

.method public rotate(F)V
    .locals 10

    iget v0, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iget v1, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iget v2, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iget v4, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iget v5, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    float-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    float-to-double v7, p1

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v8, v0, v7

    mul-float v9, v1, v6

    sub-float/2addr v8, v9

    iput v8, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    mul-float/2addr v0, v6

    mul-float/2addr v1, v7

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    mul-float v0, v2, v7

    mul-float v1, v3, v6

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    mul-float v0, v2, v6

    mul-float v1, v3, v7

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    mul-float v0, v4, v7

    mul-float v1, v5, v6

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    mul-float v0, v4, v6

    mul-float v1, v5, v7

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method

.method public scale(FF)V
    .locals 6

    iget v0, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    iget v1, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    iget v2, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    iget v4, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iget v5, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    mul-float v0, v1, p2

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    mul-float v0, v2, p1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    mul-float v0, v3, p2

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    mul-float v0, v4, p1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    mul-float v0, v5, p2

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method

.method public transform(Lcom/dchoc/math/Vec2;)V
    .locals 4

    invoke-virtual {p1}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/TransformMatrix;->mA:F

    mul-float/2addr v2, v0

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mB:F

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mC:F

    mul-float/2addr v0, v3

    iget v3, p0, Lcom/dchoc/idead/TransformMatrix;->mD:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Lcom/dchoc/math/Vec2;->set(FF)V

    return-void
.end method

.method public translate(FF)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTX:F

    iget v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/dchoc/idead/TransformMatrix;->mTY:F

    return-void
.end method
