.class public Lcom/dchoc/opengl/OGLParameters;
.super Ljava/lang/Object;


# instance fields
.field private mAngle:F

.field private mColorModification:I

.field private mPivotX:F

.field private mPivotY:F

.field private mScaleX:F

.field private mScaleY:F


# direct methods
.method public constructor <init>()V
    .locals 3

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, -0x7f7f80

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mColorModification:I

    iput v1, p0, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    iput v2, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleX:F

    iput v2, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleY:F

    iput v1, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotX:F

    iput v1, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotY:F

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/opengl/OGLParameters;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/dchoc/opengl/OGLParameters;->set(Lcom/dchoc/opengl/OGLParameters;)V

    return-void
.end method


# virtual methods
.method public getAngle()F
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    return v0
.end method

.method public getColorModification()I
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mColorModification:I

    return v0
.end method

.method public getPivotX()F
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotX:F

    return v0
.end method

.method public getPivotY()F
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotY:F

    return v0
.end method

.method public getScaleX()F
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleX:F

    return v0
.end method

.method public getScaleY()F
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleY:F

    return v0
.end method

.method public set(Lcom/dchoc/opengl/OGLParameters;)V
    .locals 1

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mColorModification:I

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mColorModification:I

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mScaleX:F

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleX:F

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mScaleY:F

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleY:F

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mPivotX:F

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotX:F

    iget v0, p1, Lcom/dchoc/opengl/OGLParameters;->mPivotY:F

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotY:F

    return-void
.end method

.method public setAlpha(F)V
    .locals 2

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p1

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x18

    const v1, 0x808080

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/opengl/OGLParameters;->setColorModification(I)V

    return-void
.end method

.method public setAngle(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    return-void
.end method

.method public setAngleInt(I)V
    .locals 2

    int-to-float v0, p1

    const/high16 v1, 0x3bb40000

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/opengl/OGLParameters;->mAngle:F

    return-void
.end method

.method public setColorModification(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/opengl/OGLParameters;->mColorModification:I

    return-void
.end method

.method public setPivot(FF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotX:F

    iput p2, p0, Lcom/dchoc/opengl/OGLParameters;->mPivotY:F

    return-void
.end method

.method public setScale(FF)V
    .locals 0

    iput p1, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleX:F

    iput p2, p0, Lcom/dchoc/opengl/OGLParameters;->mScaleY:F

    return-void
.end method

.method public setScaleInt(II)V
    .locals 3

    const/high16 v2, 0x3a800000    # 9.765625E-4f

    int-to-float v0, p1

    mul-float/2addr v0, v2

    int-to-float v1, p2

    mul-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/opengl/OGLParameters;->setScale(FF)V

    return-void
.end method
