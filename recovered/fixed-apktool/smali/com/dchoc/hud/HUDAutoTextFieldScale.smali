.class public Lcom/dchoc/hud/HUDAutoTextFieldScale;
.super Lcom/dchoc/hud/HUDAutoTextField;


# static fields
.field public static final INITIAL_SCALE:F = 1.0f


# instance fields
.field private mCenterScale:Z

.field private mScaleFactor:F


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 10

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-nez v0, :cond_2

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    iget v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_3
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mSemiTransparent:Z

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    invoke-virtual {v0, v1}, Lcom/dchoc/opengl/OGLParameters;->setAlpha(F)V

    :cond_4
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getX()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mOffsetX:I

    add-int v9, v0, v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getY()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mOffsetY:I

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    iget-boolean v2, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    if-eqz v2, :cond_b

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getHeight()I

    move-result v2

    int-to-float v3, v2

    iget v4, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    mul-float/2addr v3, v4

    div-float/2addr v3, v5

    float-to-int v3, v3

    shr-int/lit8 v2, v2, 0x1

    shr-int/lit8 v3, v3, 0x1

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    mul-float/2addr v0, v2

    div-float/2addr v0, v5

    float-to-int v0, v0

    move v6, v0

    move v7, v1

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mText:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    move v8, v0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mSplittedText:[Ljava/lang/String;

    array-length v0, v0

    if-ge v8, v0, :cond_7

    mul-int v0, v8, v6

    add-int v3, v7, v0

    const/16 v4, 0x14

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterHorizontally:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mWidth:I

    shr-int/lit8 v0, v0, 0x1

    add-int v2, v9, v0

    const/16 v4, 0x11

    :goto_3
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterVertically:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mHeight:I

    iget-short v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mTextHeight:S

    sub-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v3, v0

    :cond_5
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mSplittedText:[Ljava/lang/String;

    aget-object v1, v1, v8

    iget v5, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIF)V

    :goto_4
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mSplittedText:[Ljava/lang/String;

    aget-object v1, v1, v8

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto :goto_4

    :cond_7
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mSemiTransparent:Z

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_8
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_9
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_1

    const/16 v0, 0xff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mWidth:I

    iget v1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mHeight:I

    invoke-static {v9, v7, v0, v1}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto/16 :goto_0

    :cond_a
    move v2, v9

    goto :goto_3

    :cond_b
    move v6, v0

    move v7, v1

    goto :goto_1
.end method

.method public enableCenterScale(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mCenterScale:Z

    return-void
.end method

.method public setScaleFactor(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDAutoTextFieldScale;->mScaleFactor:F

    return-void
.end method
