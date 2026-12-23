.class public Lcom/dchoc/math/Rect2;
.super Ljava/lang/Object;


# instance fields
.field protected mHeight:F

.field protected mWidth:F

.field protected mX:F

.field protected mY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/dchoc/math/Rect2;->set(FFFF)V

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/math/Rect2;->set(FFFF)V

    return-void
.end method

.method public static isPointInside(FFFFFF)Z
    .locals 1

    cmpg-float v0, p2, p0

    if-gtz v0, :cond_0

    add-float v0, p2, p4

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    cmpg-float v0, p3, p1

    if-gtz v0, :cond_0

    add-float v0, p3, p5

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public getHeight()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    return v0
.end method

.method public getWidth()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    return v0
.end method

.method public getX()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    return v0
.end method

.method public getY()F
    .locals 1

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    return v0
.end method

.method public isInside(FF)Z
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    iget v1, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    add-float/2addr v0, v1

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    iget v1, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    add-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInside(FFFF)Z
    .locals 3

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    add-float v0, p1, p3

    iget v1, p0, Lcom/dchoc/math/Rect2;->mX:F

    iget v2, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    add-float v0, p2, p4

    iget v1, p0, Lcom/dchoc/math/Rect2;->mY:F

    iget v2, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInside(Lcom/dchoc/math/Rect2;)Z
    .locals 4

    iget v0, p1, Lcom/dchoc/math/Rect2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Rect2;->mY:F

    iget v2, p1, Lcom/dchoc/math/Rect2;->mWidth:F

    iget v3, p1, Lcom/dchoc/math/Rect2;->mHeight:F

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v0

    return v0
.end method

.method public isInside(Lcom/dchoc/math/Vec2;)Z
    .locals 2

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/math/Rect2;->isInside(FF)Z

    move-result v0

    return v0
.end method

.method public isInside(Lcom/dchoc/math/Vec2;Lcom/dchoc/math/Vec2;)Z
    .locals 4

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p2, Lcom/dchoc/math/Vec2;->mX:F

    iget v3, p2, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v0

    return v0
.end method

.method public isIntersecting(FFFF)Z
    .locals 2

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    add-float v1, p1, p3

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mX:F

    iget v1, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    add-float/2addr v0, v1

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    add-float v1, p2, p4

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/math/Rect2;->mY:F

    iget v1, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    add-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isIntersecting(Lcom/dchoc/math/Rect2;)Z
    .locals 4

    iget v0, p1, Lcom/dchoc/math/Rect2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Rect2;->mY:F

    iget v2, p1, Lcom/dchoc/math/Rect2;->mWidth:F

    iget v3, p1, Lcom/dchoc/math/Rect2;->mHeight:F

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/math/Rect2;->isIntersecting(FFFF)Z

    move-result v0

    return v0
.end method

.method public isIntersecting(Lcom/dchoc/math/Vec2;Lcom/dchoc/math/Vec2;)Z
    .locals 4

    iget v0, p1, Lcom/dchoc/math/Vec2;->mX:F

    iget v1, p1, Lcom/dchoc/math/Vec2;->mY:F

    iget v2, p2, Lcom/dchoc/math/Vec2;->mX:F

    iget v3, p2, Lcom/dchoc/math/Vec2;->mY:F

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/math/Rect2;->isIntersecting(FFFF)Z

    move-result v0

    return v0
.end method

.method public set(FFFF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/math/Rect2;->mX:F

    iput p2, p0, Lcom/dchoc/math/Rect2;->mY:F

    iput p3, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    iput p4, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "X: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Rect2;->mX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Rect2;->mY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Width: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Rect2;->mWidth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Height: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/math/Rect2;->mHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
