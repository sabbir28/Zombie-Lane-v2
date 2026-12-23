.class public Lcom/dchoc/idead/isometric/Floater;
.super Ljava/lang/Object;


# static fields
.field public static final FLOATING_SPEED:F = 35.0f

.field public static final FLOATING_TIME:I = 0xbb8


# instance fields
.field private mElapsedTime:I

.field private mFont:Lcom/dchoc/imagefont/ImageFont;

.field private mPosition:Lcom/dchoc/math/Vec2;

.field private mText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/Floater;->mPosition:Lcom/dchoc/math/Vec2;

    return-void
.end method


# virtual methods
.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 6

    const/16 v5, 0x5dc

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/Floater;->isActive()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/Floater;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/isometric/Floater;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x420c0000    # 35.0f

    iget v3, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    int-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    if-le v2, v5, :cond_2

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    add-int/lit16 v3, v3, -0x5dc

    int-to-float v3, v3

    const v4, 0x44bb8000    # 1500.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_2
    iget-object v2, p0, Lcom/dchoc/idead/isometric/Floater;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v3, p0, Lcom/dchoc/idead/isometric/Floater;->mText:Ljava/lang/String;

    float-to-int v0, v0

    float-to-int v1, v1

    const/16 v4, 0x11

    invoke-virtual {v2, v3, v0, v1, v4}, Lcom/dchoc/imagefont/ImageFont;->drawMultiline(Ljava/lang/String;III)V

    iget v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    if-le v0, v5, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto :goto_0
.end method

.method public getElapsedTime()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    return v0
.end method

.method public init(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;FF)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/idead/isometric/Floater;->mText:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/idead/isometric/Floater;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v0, p0, Lcom/dchoc/idead/isometric/Floater;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p3, p4}, Lcom/dchoc/math/Vec2;->set(FF)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    return-void
.end method

.method public isActive()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    const/16 v1, 0xbb8

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/Floater;->mElapsedTime:I

    const/4 v0, 0x0

    return v0
.end method
