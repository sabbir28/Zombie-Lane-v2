.class public Lcom/dchoc/math/Vec2;
.super Ljava/lang/Object;


# instance fields
.field public mX:F

.field public mY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/math/Vec2;->mX:F

    iput p2, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/math/Vec2;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p1, Lcom/dchoc/math/Vec2;->mY:F

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method


# virtual methods
.method public add(FF)V
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public add(Lcom/dchoc/math/Vec2;)V
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mX:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public distance(FF)F
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    sub-float v1, p2, v1

    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public distance(Lcom/dchoc/math/Vec2;)F
    .locals 2

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/math/Vec2;->distance(FF)F

    move-result v0

    return v0
.end method

.method public div(F)V
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    div-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    div-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public dot(Lcom/dchoc/math/Vec2;)F
    .locals 3

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p1, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public getX()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    return v0
.end method

.method public getY()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return v0
.end method

.method public length()F
    .locals 3

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public lerp(Lcom/dchoc/math/Vec2;F)V
    .locals 3

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v2, p0, Lcom/dchoc/math/Vec2;->mX:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p0, Lcom/dchoc/math/Vec2;->mY:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public mul(F)V
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public normalize()Z
    .locals 5

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const v1, 0x3727c5ac    # 1.0E-5f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    div-double v0, v1, v3

    double-to-float v0, v0

    iget v1, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public rotate(F)V
    .locals 4

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    iget v2, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v2, v1

    iget v3, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/dchoc/math/Vec2;->mX:F

    mul-float/2addr v0, v3

    iget v3, p0, Lcom/dchoc/math/Vec2;->mY:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v2, p0, Lcom/dchoc/math/Vec2;->mX:F

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public set(FF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/math/Vec2;->mX:F

    iput p2, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public set(Lcom/dchoc/math/Vec2;)V
    .locals 2

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/math/Vec2;->set(FF)V

    return-void
.end method

.method public sub(FF)V
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    sub-float/2addr v0, p2

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public sub(II)V
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    int-to-float v1, p1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    int-to-float v1, p2

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public sub(Lcom/dchoc/math/Vec2;)V
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mX:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public sub(Lcom/dchoc/math/Vec2;Lcom/dchoc/math/Vec2;)V
    .locals 2

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p2, Lcom/dchoc/math/Vec2;->mX:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mX:F

    iget v0, p1, Lcom/dchoc/math/Vec2;->mY:F

    iget v1, p2, Lcom/dchoc/math/Vec2;->mY:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/math/Vec2;->mY:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "X: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Vec2;->mX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
