.class public Lcom/dchoc/opengl/OGL;
.super Ljava/lang/Object;


# static fields
.field public static final BOTTOM:I = 0x20

.field public static final HCENTER:I = 0x1

.field public static final LEFT:I = 0x4

.field public static final MAX_PARAMETERS:I = 0x40

.field public static final NEUTRAL_COLOR:I = -0x7f7f80

.field public static final RIGHT:I = 0x8

.field public static final SCALE_ACCURACY:I = 0xa

.field public static final TOP:I = 0x10

.field public static final TRANS_MIRROR_HORIZONTAL:I = 0x1

.field public static final TRANS_MIRROR_VERTICAL:I = 0x2

.field public static final TRANS_NONE:I = 0x0

.field public static final TRANS_ROTATE_180:I = 0x8

.field public static final TRANS_ROTATE_270:I = 0x10

.field public static final TRANS_ROTATE_90:I = 0x4

.field public static final VCENTER:I = 0x2

.field private static smClipHeight:I

.field private static smClipWidth:I

.field private static smClipX:I

.field private static smClipY:I

.field private static smColor:I

.field private static smColor2:I

.field private static smColorBuffer:[F

.field private static smGradientBuffer:[F

.field private static smParameters:[Lcom/dchoc/opengl/OGLParameters;

.field private static smParametersIndex:I

.field private static smScreenScaleX:F

.field private static smScreenScaleY:F

.field private static smTextureBuffer:[F

.field private static smVertexBuffer:[F


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyDefaults()V
    .locals 3

    const/4 v2, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xb90

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v1, 0xb71

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v1, 0xbc0

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v1, 0xb20

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v1, 0xb50

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v1, 0xb60

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_0
.end method

.method public static clipRect(IIII)V
    .locals 6

    sget v0, Lcom/dchoc/opengl/OGL;->smClipX:I

    sget v1, Lcom/dchoc/opengl/OGL;->smClipY:I

    sget v2, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    sget v2, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    sget v2, Lcom/dchoc/opengl/OGL;->smClipX:I

    if-le p0, v2, :cond_0

    move v0, p0

    :cond_0
    sget v2, Lcom/dchoc/opengl/OGL;->smClipY:I

    if-le p1, v2, :cond_1

    move v1, p1

    :cond_1
    add-int v2, p0, p2

    sget v3, Lcom/dchoc/opengl/OGL;->smClipX:I

    sget v4, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    add-int/2addr v3, v4

    if-ge v2, v3, :cond_2

    add-int v2, p0, p2

    sub-int/2addr v2, v0

    :goto_0
    add-int v3, p1, p3

    sget v4, Lcom/dchoc/opengl/OGL;->smClipY:I

    sget v5, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_3

    add-int v3, p1, p3

    sub-int/2addr v3, v1

    :goto_1
    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    return-void

    :cond_2
    sget v2, Lcom/dchoc/opengl/OGL;->smClipX:I

    sget v3, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v0

    goto :goto_0

    :cond_3
    sget v3, Lcom/dchoc/opengl/OGL;->smClipY:I

    sget v4, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    add-int/2addr v3, v4

    sub-int/2addr v3, v1

    goto :goto_1
.end method

.method public static debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static drawLine(IIII)V
    .locals 10

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v5

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v6

    int-to-float v1, p0

    sget v2, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v1, v2

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v3, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    mul-float v4, v1, v2

    int-to-float v1, p2

    sget v2, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v1, v2

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v3, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    mul-float v3, v1, v2

    int-to-float v1, p1

    sget v2, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v1, v2

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v7, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v7

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v2

    mul-float/2addr v2, v1

    int-to-float v1, p3

    sget v7, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v1, v7

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v7

    mul-float/2addr v1, v7

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v8, v7, v8

    if-eqz v8, :cond_2

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v5, v8

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v6, v8

    const/4 v8, 0x0

    invoke-static {v0, v5, v6, v8}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    const/high16 v5, 0x3bb40000

    mul-float/2addr v5, v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v0, v5, v6, v8, v9}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :goto_1
    sget-object v5, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v6, 0x0

    aput v4, v5, v6

    sget-object v4, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v5, 0x1

    aput v2, v4, v5

    sget-object v2, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x2

    aput v3, v2, v4

    sget-object v2, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v3, 0x3

    aput v1, v2, v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGLHelpers;->drawLines(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    const/4 v1, 0x0

    cmpl-float v1, v7, v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    goto/16 :goto_0

    :cond_2
    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v8, v5

    add-float/2addr v4, v8

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v5, v8

    add-float/2addr v3, v5

    sget v5, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    sget v5, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v5, v6

    add-float/2addr v1, v5

    goto :goto_1
.end method

.method public static drawRect(IIII)V
    .locals 10

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v4

    int-to-float v1, p0

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v2, v1

    int-to-float v1, p2

    sget-object v5, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v6, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v5

    mul-float/2addr v5, v1

    int-to-float v1, p1

    sget-object v6, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v7, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v6, v6, v7

    invoke-virtual {v6}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v6

    mul-float/2addr v1, v6

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v1, v6

    int-to-float v6, p3

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v7

    mul-float/2addr v6, v7

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v8, v7, v8

    if-eqz v8, :cond_3

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v4, v8

    const/4 v8, 0x0

    invoke-static {v0, v3, v4, v8}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    const/high16 v3, 0x3bb40000

    mul-float/2addr v3, v7

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v0, v3, v4, v8, v9}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :cond_2
    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x0

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x1

    aput v1, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x2

    add-float v8, v2, v5

    aput v8, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x3

    aput v1, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x4

    add-float/2addr v5, v2

    aput v5, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x5

    add-float v5, v1, v6

    aput v5, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x6

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x7

    add-float v5, v1, v6

    aput v5, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v4, 0x8

    aput v2, v3, v4

    sget-object v2, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v3, 0x9

    aput v1, v2, v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGLHelpers;->drawLines(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    const/4 v1, 0x0

    cmpl-float v1, v7, v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    goto/16 :goto_0

    :cond_3
    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    sget v3, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v2, v1, v5, v6}, Lcom/dchoc/opengl/OGL;->isVisible(FFFF)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_0
.end method

.method public static drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V
    .locals 6

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFIII)V

    return-void
.end method

.method public static drawTexture(Lcom/dchoc/opengl/OGLRegion;FFIII)V
    .locals 23

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v3

    invoke-interface {v3}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v3

    check-cast v3, Ljavax/microedition/khronos/opengles/GL11;

    if-eqz p0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getTexture()Lcom/dchoc/opengl/OGLTexture;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getTexture()Lcom/dchoc/opengl/OGLTexture;

    move-result-object v17

    sget-object v4, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v18

    sget-object v4, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v19

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getRegionX()I

    move-result v4

    int-to-float v11, v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getRegionY()I

    move-result v4

    int-to-float v5, v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getRegionWidth()I

    move-result v4

    int-to-float v12, v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/opengl/OGLRegion;->getRegionHeight()I

    move-result v4

    int-to-float v13, v4

    add-float v7, v11, v12

    add-float v10, v5, v13

    sget-object v4, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v6, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v4, v4, v6

    invoke-virtual {v4}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v16

    sget-object v4, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v6, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v4, v4, v6

    invoke-virtual {v4}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v15

    move v4, v10

    move v8, v7

    move v6, v5

    move v9, v11

    :goto_1
    if-eqz p3, :cond_6

    and-int/lit8 v14, p3, 0x4

    if-eqz v14, :cond_2

    and-int/lit8 v14, p3, -0x5

    move/from16 v21, v7

    move v7, v12

    move v12, v13

    move v13, v11

    move v11, v10

    move v10, v6

    move v6, v5

    move/from16 v5, v21

    :goto_2
    move/from16 p3, v14

    move/from16 v21, v5

    move v5, v10

    move v10, v4

    move v4, v6

    move v6, v11

    move/from16 v11, v21

    move/from16 v22, v7

    move v7, v8

    move v8, v9

    move v9, v13

    move/from16 v13, v22

    goto :goto_1

    :cond_2
    and-int/lit8 v14, p3, 0x8

    if-eqz v14, :cond_3

    and-int/lit8 v14, p3, -0x9

    move/from16 v21, v5

    move v5, v8

    move v8, v9

    move v9, v11

    move v11, v4

    move/from16 v4, v21

    move/from16 v22, v13

    move v13, v7

    move/from16 v7, v22

    goto :goto_2

    :cond_3
    and-int/lit8 v14, p3, 0x10

    if-eqz v14, :cond_4

    and-int/lit8 v14, p3, -0x11

    move/from16 v21, v6

    move v6, v10

    move v10, v4

    move/from16 v4, v21

    move/from16 v22, v11

    move v11, v5

    move v5, v9

    move v9, v7

    move v7, v12

    move v12, v13

    move v13, v8

    move/from16 v8, v22

    goto :goto_2

    :cond_4
    and-int/lit8 v14, p3, 0x1

    if-eqz v14, :cond_5

    and-int/lit8 v14, p3, -0x2

    move/from16 v21, v7

    move v7, v13

    move v13, v8

    move v8, v11

    move v11, v5

    move/from16 v5, v21

    move/from16 v22, v6

    move v6, v10

    move/from16 v10, v22

    goto :goto_2

    :cond_5
    const/4 v14, 0x0

    move/from16 v21, v6

    move v6, v5

    move v5, v9

    move v9, v7

    move v7, v13

    move v13, v11

    move v11, v10

    move v10, v4

    move/from16 v4, v21

    goto :goto_2

    :cond_6
    and-int/lit8 v14, p4, 0x1

    if-eqz v14, :cond_7

    const/high16 v14, -0x40800000    # -1.0f

    mul-float v14, v14, v16

    move/from16 v16, v14

    :cond_7
    and-int/lit8 v14, p4, 0x2

    if-eqz v14, :cond_e

    const/high16 v14, -0x40800000    # -1.0f

    mul-float/2addr v14, v15

    :goto_3
    sget v15, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float v15, v15, p1

    mul-float v15, v15, v16

    sget v20, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float v12, v12, v20

    mul-float v16, v16, v12

    sget v12, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float v12, v12, p2

    mul-float/2addr v12, v14

    sget v20, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float v13, v13, v20

    mul-float/2addr v14, v13

    and-int/lit8 v13, p5, 0x1

    if-eqz v13, :cond_a

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float v13, v13, v16

    sub-float v13, v15, v13

    :goto_4
    and-int/lit8 v15, p5, 0x2

    if-eqz v15, :cond_b

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v15, v14

    sub-float/2addr v12, v15

    :cond_8
    :goto_5
    sget-object v15, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v20, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v15, v15, v20

    invoke-virtual {v15}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v15

    const/16 v20, 0x0

    cmpl-float v20, v15, v20

    if-eqz v20, :cond_c

    invoke-static {v3}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v20, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float v18, v18, v20

    sget v20, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float v19, v19, v20

    const/16 v20, 0x0

    move/from16 v0, v18

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-static {v3, v0, v1, v2}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    move/from16 v0, v18

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-static {v3, v15, v0, v1, v2}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :cond_9
    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x0

    aput v13, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x1

    aput v12, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x2

    aput v13, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x3

    add-float v20, v12, v14

    aput v20, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x4

    add-float v20, v13, v16

    aput v20, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x5

    aput v12, v18, v19

    sget-object v18, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v19, 0x6

    add-float v13, v13, v16

    aput v13, v18, v19

    sget-object v13, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/16 v16, 0x7

    add-float/2addr v12, v14

    aput v12, v13, v16

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual/range {v17 .. v17}, Lcom/dchoc/opengl/OGLTexture;->getWidth()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual/range {v17 .. v17}, Lcom/dchoc/opengl/OGLTexture;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    sget-object v14, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/16 v16, 0x0

    mul-float/2addr v9, v12

    aput v9, v14, v16

    sget-object v9, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v14, 0x1

    mul-float/2addr v6, v13

    aput v6, v9, v14

    sget-object v6, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v9, 0x2

    mul-float/2addr v11, v12

    aput v11, v6, v9

    sget-object v6, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v9, 0x3

    mul-float/2addr v10, v13

    aput v10, v6, v9

    sget-object v6, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v9, 0x4

    mul-float/2addr v8, v12

    aput v8, v6, v9

    sget-object v6, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v8, 0x5

    mul-float/2addr v5, v13

    aput v5, v6, v8

    sget-object v5, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v6, 0x6

    mul-float/2addr v7, v12

    aput v7, v5, v6

    sget-object v5, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v6, 0x7

    mul-float/2addr v4, v13

    aput v4, v5, v6

    sget-object v4, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    invoke-static {v3, v4}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    sget-object v4, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    invoke-static {v3, v4}, Lcom/dchoc/opengl/OGLHelpers;->setTextureBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    invoke-static/range {v17 .. v17}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Lcom/dchoc/opengl/OGLHelpers;->drawTriangles(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    invoke-static/range {v17 .. v17}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v3}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    const/4 v4, 0x0

    cmpl-float v4, v15, v4

    if-eqz v4, :cond_0

    invoke-static {v3}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    goto/16 :goto_0

    :cond_a
    and-int/lit8 v13, p5, 0x8

    if-eqz v13, :cond_d

    sub-float v13, v15, v16

    goto/16 :goto_4

    :cond_b
    and-int/lit8 v15, p5, 0x20

    if-eqz v15, :cond_8

    sub-float/2addr v12, v14

    goto/16 :goto_5

    :cond_c
    sget v20, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float v18, v18, v20

    add-float v13, v13, v18

    sget v18, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float v18, v18, v19

    add-float v12, v12, v18

    move/from16 v0, v16

    invoke-static {v13, v12, v0, v14}, Lcom/dchoc/opengl/OGL;->isVisible(FFFF)Z

    move-result v18

    if-nez v18, :cond_9

    goto/16 :goto_0

    :cond_d
    move v13, v15

    goto/16 :goto_4

    :cond_e
    move v14, v15

    goto/16 :goto_3
.end method

.method public static fillBezier(I[FI)V
    .locals 11

    const/4 v10, 0x0

    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v7, -0x40800000    # -1.0f

    const/4 v6, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    if-eqz p1, :cond_0

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v4

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v5

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v1

    and-int/lit8 v5, p2, 0x1

    if-eqz v5, :cond_2

    mul-float/2addr v2, v7

    :cond_2
    and-int/lit8 v5, p2, 0x2

    if-eqz v5, :cond_3

    mul-float/2addr v1, v7

    :cond_3
    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v5, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v5

    sget v5, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v4, v5

    invoke-static {v0, v3, v4, v6}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    sget v3, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v2, v3

    sget v3, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v1, v3

    invoke-static {v0, v2, v1, v8}, Lcom/dchoc/opengl/OGLHelpers;->scale(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v1

    cmpl-float v2, v1, v6

    if-eqz v2, :cond_4

    invoke-static {v0, v1, v6, v6, v8}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :cond_4
    invoke-static {v0, p1}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    array-length v1, p1

    div-int/lit8 v1, v1, 0x2

    invoke-static {v0, v9, v1, v9}, Lcom/dchoc/opengl/OGLHelpers;->drawTriangles(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    goto :goto_0
.end method

.method public static fillEllipse(IIII)V
    .locals 0

    return-void
.end method

.method public static fillPolygon(I[FI)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/dchoc/opengl/OGL;->fillBezier(I[FI)V

    return-void
.end method

.method public static fillRect(IIII)V
    .locals 10

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v4

    int-to-float v1, p0

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    mul-float/2addr v2, v1

    int-to-float v1, p2

    sget-object v5, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v6, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v5

    mul-float/2addr v5, v1

    int-to-float v1, p1

    sget-object v6, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v7, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v6, v6, v7

    invoke-virtual {v6}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v6

    mul-float/2addr v1, v6

    int-to-float v6, p3

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v7

    mul-float/2addr v6, v7

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v8, v7, v8

    if-eqz v8, :cond_3

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v4, v8

    const/4 v8, 0x0

    invoke-static {v0, v3, v4, v8}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    const/high16 v3, 0x3bb40000

    mul-float/2addr v3, v7

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v0, v3, v4, v8, v9}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :cond_2
    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x0

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x1

    aput v1, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x2

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x3

    add-float/2addr v6, v1

    aput v6, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x4

    add-float/2addr v2, v5

    aput v2, v3, v4

    sget-object v2, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v3, 0x5

    aput v1, v2, v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v2, 0x6

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v2, 0x7

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGLHelpers;->drawTriangles(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    const/4 v1, 0x0

    cmpl-float v1, v7, v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    goto/16 :goto_0

    :cond_3
    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    sget v3, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v2, v1, v5, v6}, Lcom/dchoc/opengl/OGL;->isVisible(FFFF)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_0
.end method

.method public static fillRectGradient(IIIIZ)V
    .locals 10

    const/4 v9, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v4

    int-to-float v1, p0

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v5, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v2

    mul-float/2addr v2, v1

    int-to-float v1, p2

    sget-object v5, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v6, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v5

    mul-float/2addr v5, v1

    int-to-float v1, p1

    sget-object v6, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v7, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v6, v6, v7

    invoke-virtual {v6}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v6

    mul-float/2addr v1, v6

    int-to-float v6, p3

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v7

    mul-float/2addr v6, v7

    sget-object v7, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v8, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/dchoc/opengl/OGLParameters;->getAngle()F

    move-result v7

    cmpl-float v8, v7, v9

    if-eqz v8, :cond_3

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v4, v8

    const/4 v8, 0x0

    invoke-static {v0, v3, v4, v8}, Lcom/dchoc/opengl/OGLHelpers;->translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v0, v7, v3, v4, v8}, Lcom/dchoc/opengl/OGLHelpers;->rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    :cond_2
    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x0

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x1

    aput v1, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x2

    aput v2, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x3

    add-float/2addr v6, v1

    aput v6, v3, v4

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x4

    add-float/2addr v2, v5

    aput v2, v3, v4

    sget-object v2, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v3, 0x5

    aput v1, v2, v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v2, 0x6

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v2, 0x7

    sget-object v3, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v2, 0x0

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->getRed(I)F

    move-result v3

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v2, 0x1

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->getGreen(I)F

    move-result v3

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v2, 0x2

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->getBlue(I)F

    move-result v3

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v2, 0x3

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->getAlpha(I)F

    move-result v3

    aput v3, v1, v2

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v3, 0x4

    if-eqz p4, :cond_4

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x0

    aget v1, v1, v4

    :goto_1
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v3, 0x5

    if-eqz p4, :cond_5

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    :goto_2
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v3, 0x6

    if-eqz p4, :cond_6

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x2

    aget v1, v1, v4

    :goto_3
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v3, 0x7

    if-eqz p4, :cond_7

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x3

    aget v1, v1, v4

    :goto_4
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0x8

    if-eqz p4, :cond_8

    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getRed(I)F

    move-result v1

    :goto_5
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0x9

    if-eqz p4, :cond_9

    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getGreen(I)F

    move-result v1

    :goto_6
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xa

    if-eqz p4, :cond_a

    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getBlue(I)F

    move-result v1

    :goto_7
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xb

    if-eqz p4, :cond_b

    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getAlpha(I)F

    move-result v1

    :goto_8
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xc

    if-eqz p4, :cond_c

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v4, 0x8

    aget v1, v1, v4

    :goto_9
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xd

    if-eqz p4, :cond_d

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v4, 0x9

    aget v1, v1, v4

    :goto_a
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xe

    if-eqz p4, :cond_e

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v4, 0xa

    aget v1, v1, v4

    :goto_b
    aput v1, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v3, 0xf

    if-eqz p4, :cond_f

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/16 v4, 0xb

    aget v1, v1, v4

    :goto_c
    aput v1, v2, v3

    sget-object v1, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setGradientBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setBlending(Lcom/dchoc/opengl/OGLTexture;)V

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGLHelpers;->drawTriangles(Ljavax/microedition/khronos/opengles/GL11;IIZ)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->resetBlending(Lcom/dchoc/opengl/OGLTexture;)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V

    cmpl-float v1, v7, v9

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/opengl/OGLHelpers;->popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    const-string v0, "AJ"

    const-string v1, "ERROR ::: OGL$fillGradientRect EXCEPTION"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_3
    :try_start_1
    sget v8, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    sget v3, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v2, v1, v5, v6}, Lcom/dchoc/opengl/OGL;->isVisible(FFFF)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_0

    :cond_4
    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getRed(I)F

    move-result v1

    goto/16 :goto_1

    :cond_5
    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getGreen(I)F

    move-result v1

    goto/16 :goto_2

    :cond_6
    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getBlue(I)F

    move-result v1

    goto/16 :goto_3

    :cond_7
    sget v1, Lcom/dchoc/opengl/OGL;->smColor2:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getAlpha(I)F

    move-result v1

    goto/16 :goto_4

    :cond_8
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x0

    aget v1, v1, v4

    goto/16 :goto_5

    :cond_9
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    goto/16 :goto_6

    :cond_a
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x2

    aget v1, v1, v4

    goto/16 :goto_7

    :cond_b
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x3

    aget v1, v1, v4

    goto/16 :goto_8

    :cond_c
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x4

    aget v1, v1, v4

    goto/16 :goto_9

    :cond_d
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x5

    aget v1, v1, v4

    goto/16 :goto_a

    :cond_e
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x6

    aget v1, v1, v4

    goto/16 :goto_b

    :cond_f
    sget-object v1, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    const/4 v4, 0x7

    aget v1, v1, v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_c
.end method

.method public static get2Color()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smColor2:I

    return v0
.end method

.method public static getAlpha(I)F
    .locals 2

    shr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const v1, 0x3b808081

    mul-float/2addr v0, v1

    return v0
.end method

.method public static getBlue(I)F
    .locals 2

    and-int/lit16 v0, p0, 0xff

    int-to-float v0, v0

    const v1, 0x3b808081

    mul-float/2addr v0, v1

    return v0
.end method

.method public static getClipHeight()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    return v0
.end method

.method public static getClipWidth()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    return v0
.end method

.method public static getClipX()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smClipX:I

    return v0
.end method

.method public static getClipY()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smClipY:I

    return v0
.end method

.method public static getColor()I
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smColor:I

    return v0
.end method

.method public static getGreen(I)F
    .locals 2

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const v1, 0x3b808081

    mul-float/2addr v0, v1

    return v0
.end method

.method public static getParameters()Lcom/dchoc/opengl/OGLParameters;
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static getPivotX()F
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLParameters;->getPivotX()F

    move-result v0

    return v0
.end method

.method public static getPivotY()F
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLParameters;->getPivotY()F

    move-result v0

    return v0
.end method

.method public static getRed(I)F
    .locals 2

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const v1, 0x3b808081

    mul-float/2addr v0, v1

    return v0
.end method

.method public static getScaleX()F
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLParameters;->getScaleX()F

    move-result v0

    return v0
.end method

.method public static getScaleY()F
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLParameters;->getScaleY()F

    move-result v0

    return v0
.end method

.method public static getScreenScaleX()F
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    return v0
.end method

.method public static getScreenScaleY()F
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    return v0
.end method

.method public static init()V
    .locals 6

    const/16 v5, 0xa

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/16 v0, 0x40

    new-array v0, v0, [Lcom/dchoc/opengl/OGLParameters;

    sput-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sput v3, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    new-instance v2, Lcom/dchoc/opengl/OGLParameters;

    invoke-direct {v2}, Lcom/dchoc/opengl/OGLParameters;-><init>()V

    aput-object v2, v0, v1

    new-array v0, v5, [F

    sput-object v0, Lcom/dchoc/opengl/OGL;->smVertexBuffer:[F

    new-array v0, v5, [F

    sput-object v0, Lcom/dchoc/opengl/OGL;->smTextureBuffer:[F

    const/4 v0, 0x4

    new-array v0, v0, [F

    sput-object v0, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lcom/dchoc/opengl/OGL;->smGradientBuffer:[F

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v3, v3, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sput v4, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    sput v4, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    return-void
.end method

.method private static isVisible(FFFF)Z
    .locals 2

    const/4 v1, 0x0

    cmpg-float v0, p2, v1

    if-gez v0, :cond_0

    add-float/2addr p0, p2

    :cond_0
    cmpg-float v0, p3, v1

    if-gez v0, :cond_1

    add-float/2addr p1, p3

    :cond_1
    sget v0, Lcom/dchoc/opengl/OGL;->smClipX:I

    int-to-float v0, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v1, p0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    sget v0, Lcom/dchoc/opengl/OGL;->smClipX:I

    sget v1, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_2

    sget v0, Lcom/dchoc/opengl/OGL;->smClipY:I

    int-to-float v0, v0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v1, p1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    sget v0, Lcom/dchoc/opengl/OGL;->smClipY:I

    sget v1, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static popParameters()V
    .locals 1

    sget v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    if-lez v0, :cond_0

    sget v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    :cond_0
    return-void
.end method

.method public static pushParameters()Lcom/dchoc/opengl/OGLParameters;
    .locals 5

    sget v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x40

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    sget-object v1, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v2, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/opengl/OGLParameters;->set(Lcom/dchoc/opengl/OGLParameters;)V

    :goto_0
    sget v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    :cond_0
    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    return-object v0

    :cond_1
    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Lcom/dchoc/opengl/OGLParameters;

    sget-object v3, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v4, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v3, v3, v4

    invoke-direct {v2, v3}, Lcom/dchoc/opengl/OGLParameters;-><init>(Lcom/dchoc/opengl/OGLParameters;)V

    aput-object v2, v0, v1

    goto :goto_0
.end method

.method private static resetBlending(Lcom/dchoc/opengl/OGLTexture;)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLParameters;->getColorModification()I

    move-result v0

    const v1, -0x7f7f80

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    :cond_0
    return-void
.end method

.method public static setAlpha(F)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/opengl/OGLParameters;->setAlpha(F)V

    return-void
.end method

.method public static setAngle(F)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/opengl/OGLParameters;->setAngle(F)V

    return-void
.end method

.method public static setAngleInt(I)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/opengl/OGLParameters;->setAngleInt(I)V

    return-void
.end method

.method private static setBlending(Lcom/dchoc/opengl/OGLTexture;)V
    .locals 10

    const/4 v9, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v2, 0xff

    const/4 v3, 0x1

    const/4 v1, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    invoke-static {v0, p0}, Lcom/dchoc/opengl/OGLHelpers;->bindTexture(Ljavax/microedition/khronos/opengles/GL11;Lcom/dchoc/opengl/OGLTexture;)V

    if-eqz p0, :cond_c

    sget-object v2, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v4, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v2, v2, v4

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLParameters;->getColorModification()I

    move-result v2

    const v4, -0x7f7f80

    if-eq v2, v4, :cond_9

    const/4 v4, 0x1

    invoke-static {v0, v4}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    shr-int/lit8 v4, v2, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const v5, 0x3b808081

    mul-float v6, v4, v5

    const v4, 0xffffff

    and-int/2addr v4, v2

    const v5, 0x808080

    if-ne v4, v5, :cond_1

    invoke-static {v0, v6}, Lcom/dchoc/opengl/OGLHelpers;->setAlphaBlending(Ljavax/microedition/khronos/opengles/GL11;F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "AJ"

    const-string v2, "OGL$setBlending EXCEPTION"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_1
    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v4, -0x80

    shr-int/lit8 v4, v2, 0x8

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v4, v4, -0x80

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    const/16 v7, 0x7f

    if-ne v5, v7, :cond_2

    const/16 v5, 0x80

    :cond_2
    const/16 v7, 0x7f

    if-ne v4, v7, :cond_3

    const/16 v4, 0x80

    :cond_3
    const/16 v7, 0x7f

    if-ne v2, v7, :cond_4

    const/16 v2, 0x80

    :cond_4
    int-to-float v5, v5

    const/high16 v7, 0x3c000000    # 0.0078125f

    mul-float/2addr v5, v7

    int-to-float v4, v4

    const/high16 v7, 0x3c000000    # 0.0078125f

    mul-float/2addr v7, v4

    int-to-float v2, v2

    const/high16 v4, 0x3c000000    # 0.0078125f

    mul-float v8, v2, v4

    cmpl-float v2, v5, v9

    if-gtz v2, :cond_5

    cmpl-float v2, v7, v9

    if-gtz v2, :cond_5

    cmpl-float v2, v8, v9

    if-lez v2, :cond_19

    :cond_5
    move v4, v3

    :goto_1
    cmpg-float v2, v5, v9

    if-ltz v2, :cond_6

    cmpg-float v2, v7, v9

    if-ltz v2, :cond_6

    cmpg-float v2, v8, v9

    if-gez v2, :cond_18

    :cond_6
    move v2, v3

    :goto_2
    if-eqz v4, :cond_7

    if-eqz v2, :cond_7

    :try_start_1
    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x1

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v3, v7

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v3, v8

    aput v3, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    const/4 v1, 0x2

    :goto_3
    sget-object v2, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    invoke-static {v0, v2, v1}, Lcom/dchoc/opengl/OGLHelpers;->setColorBuffer(Ljavax/microedition/khronos/opengles/GL11;[FI)V

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3, v6}, Lcom/dchoc/opengl/OGLHelpers;->color(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    goto/16 :goto_0

    :cond_7
    if-eqz v2, :cond_8

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x0

    neg-float v4, v5

    aput v4, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x1

    neg-float v4, v7

    aput v4, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x2

    neg-float v4, v8

    aput v4, v1, v2

    sget-object v1, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v2, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v1, v2

    move v1, v3

    goto :goto_3

    :cond_8
    sget-object v2, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v3, 0x0

    aput v5, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v3, 0x1

    aput v7, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v3, 0x2

    aput v8, v2, v3

    sget-object v2, Lcom/dchoc/opengl/OGL;->smColorBuffer:[F

    const/4 v3, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    goto :goto_3

    :cond_9
    invoke-virtual {p0}, Lcom/dchoc/opengl/OGLTexture;->getColorDepth()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_a

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    goto/16 :goto_0

    :cond_a
    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    if-ne v1, v3, :cond_b

    const/4 v1, 0x1

    const/16 v2, 0x303

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    goto/16 :goto_0

    :cond_b
    const/16 v1, 0x302

    const/16 v2, 0x303

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    goto/16 :goto_0

    :cond_c
    sget-object v3, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v4, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/dchoc/opengl/OGLParameters;->getColorModification()I

    move-result v6

    const v3, -0x7f7f80

    if-eq v6, v3, :cond_15

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    shr-int/lit8 v3, v3, 0x18

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v4, v6, 0x18

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v3, v4

    add-int/lit16 v5, v3, -0xff

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v4, v6, 0x10

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v3, v4

    add-int/lit8 v4, v3, -0x80

    sget v3, Lcom/dchoc/opengl/OGL;->smColor:I

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v7, v6, 0x8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x80

    sget v7, Lcom/dchoc/opengl/OGL;->smColor:I

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x80

    if-gez v5, :cond_d

    move v5, v1

    :cond_d
    if-gez v4, :cond_e

    move v4, v1

    :cond_e
    if-gez v3, :cond_f

    move v3, v1

    :cond_f
    if-gez v6, :cond_17

    :goto_4
    if-le v5, v2, :cond_10

    move v5, v2

    :cond_10
    if-le v4, v2, :cond_11

    move v4, v2

    :cond_11
    if-le v3, v2, :cond_12

    move v3, v2

    :cond_12
    if-le v1, v2, :cond_13

    move v1, v2

    :cond_13
    if-eq v5, v2, :cond_14

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    const/16 v2, 0x302

    const/16 v6, 0x303

    invoke-interface {v0, v2, v6}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    :goto_5
    int-to-float v2, v4

    const v4, 0x3b808081

    mul-float/2addr v2, v4

    int-to-float v3, v3

    const v4, 0x3b808081

    mul-float/2addr v3, v4

    int-to-float v1, v1

    const v4, 0x3b808081

    mul-float/2addr v1, v4

    int-to-float v4, v5

    const v5, 0x3b808081

    mul-float/2addr v4, v5

    invoke-static {v0, v2, v3, v1, v4}, Lcom/dchoc/opengl/OGLHelpers;->color(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    goto/16 :goto_0

    :cond_14
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    goto :goto_5

    :cond_15
    sget v1, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->getAlpha(I)F

    move-result v1

    cmpg-float v1, v1, v5

    if-gez v1, :cond_16

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V

    const/16 v1, 0x302

    const/16 v2, 0x303

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    goto/16 :goto_0

    :cond_16
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLHelpers;->setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :cond_17
    move v1, v6

    goto :goto_4

    :cond_18
    move v2, v1

    goto/16 :goto_2

    :cond_19
    move v4, v1

    goto/16 :goto_1
.end method

.method public static setClip(IIII)V
    .locals 2

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    sput p0, Lcom/dchoc/opengl/OGL;->smClipX:I

    sput p1, Lcom/dchoc/opengl/OGL;->smClipY:I

    sput p2, Lcom/dchoc/opengl/OGL;->smClipWidth:I

    sput p3, Lcom/dchoc/opengl/OGL;->smClipHeight:I

    sub-int/2addr v1, p1

    sub-int/2addr v1, p3

    invoke-interface {v0, p0, v1, p2, p3}, Ljavax/microedition/khronos/opengles/GL11;->glScissor(IIII)V

    const/16 v1, 0xc11

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    goto :goto_0
.end method

.method public static setColor2ARGB(I)V
    .locals 0

    sput p0, Lcom/dchoc/opengl/OGL;->smColor2:I

    return-void
.end method

.method public static setColor2RGB(I)V
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr v0, p0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    return-void
.end method

.method public static setColorARGB(I)V
    .locals 5

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    sput p0, Lcom/dchoc/opengl/OGL;->smColor:I

    invoke-static {p0}, Lcom/dchoc/opengl/OGL;->getRed(I)F

    move-result v1

    invoke-static {p0}, Lcom/dchoc/opengl/OGL;->getGreen(I)F

    move-result v2

    invoke-static {p0}, Lcom/dchoc/opengl/OGL;->getBlue(I)F

    move-result v3

    invoke-static {p0}, Lcom/dchoc/opengl/OGL;->getAlpha(I)F

    move-result v4

    invoke-static {v0, v1, v2, v3, v4}, Lcom/dchoc/opengl/OGLHelpers;->color(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    goto :goto_0
.end method

.method public static setColorModification(I)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/opengl/OGLParameters;->setColorModification(I)V

    return-void
.end method

.method public static setColorRGB(I)V
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr v0, p0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    return-void
.end method

.method public static setPivot(FF)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/opengl/OGLParameters;->setPivot(FF)V

    return-void
.end method

.method public static setScale(FF)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/opengl/OGLParameters;->setScale(FF)V

    return-void
.end method

.method public static setScaleInt(II)V
    .locals 2

    sget-object v0, Lcom/dchoc/opengl/OGL;->smParameters:[Lcom/dchoc/opengl/OGLParameters;

    sget v1, Lcom/dchoc/opengl/OGL;->smParametersIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/opengl/OGLParameters;->setScaleInt(II)V

    return-void
.end method

.method public static setScreenScale(FF)V
    .locals 0

    sput p0, Lcom/dchoc/opengl/OGL;->smScreenScaleX:F

    sput p1, Lcom/dchoc/opengl/OGL;->smScreenScaleY:F

    return-void
.end method
