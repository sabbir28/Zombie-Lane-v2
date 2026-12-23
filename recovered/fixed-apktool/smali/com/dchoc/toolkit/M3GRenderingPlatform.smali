.class public Lcom/dchoc/toolkit/M3GRenderingPlatform;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IRenderingPlatform;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/toolkit/M3GRenderingPlatform$State;
    }
.end annotation


# static fields
.field public static final M3G_MAX_SHORT:I = 0x8000

.field private static final STACK_SIZE:I = 0x20

.field public static final TEXTURE_DOWNSCALE:F = 2.4414062E-4f

.field public static final TEXTURE_MAX_SIZE:F = 8.0f

.field public static final TEXTURE_UPSCALE:F = 4096.0f

.field private static sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;


# instance fields
.field private appearance:Ljavax/microedition/m3g/Appearance;

.field private camera:Ljavax/microedition/m3g/Camera;

.field private clipHeight:I

.field private clipWidth:I

.field private clipX:I

.field private clipY:I

.field private compositingmode:Ljavax/microedition/m3g/CompositingMode;

.field private currentContext:Ljavax/microedition/lcdui/Graphics;

.field private defaultContext:Ljavax/microedition/lcdui/Graphics;

.field private drawingBlurredImage:Z

.field private graphics3d:Ljavax/microedition/m3g/Graphics3D;

.field private imageTransform:Ljavax/microedition/m3g/Transform;

.field private polygonmode:Ljavax/microedition/m3g/PolygonMode;

.field private quadIndexArray:Ljavax/microedition/m3g/IndexBuffer;

.field private quadMesh:[S

.field private quadTexArray:Ljavax/microedition/m3g/VertexArray;

.field private quadTexCoordinates:[S

.field private quadVertexArray:Ljavax/microedition/m3g/VertexArray;

.field private rectIndexArray:Ljavax/microedition/m3g/IndexBuffer;

.field private rectVertexArray:Ljavax/microedition/m3g/VertexArray;

.field private stack:[Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

.field private stack_index:I

.field private state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

.field private triangleIndexArray:Ljavax/microedition/m3g/IndexBuffer;

.field private triangleMesh:[S

.field private triangleVertexArray:Ljavax/microedition/m3g/VertexArray;

.field private vertexBuffer:Ljavax/microedition/m3g/VertexBuffer;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    const/16 v0, 0x9

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->triangleMesh:[S

    const/16 v0, 0xc

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->quadMesh:[S

    const/16 v0, 0x8

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->quadTexCoordinates:[S

    iput-boolean v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->drawingBlurredImage:Z

    return-void
.end method

.method private applyClipping(Ljavax/microedition/m3g/Graphics3D;Ljavax/microedition/m3g/Transform;)V
    .locals 4

    const/4 v1, 0x1

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipX:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipY:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipWidth:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipHeight:I

    if-ge v0, v1, :cond_1

    :cond_0
    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->unapplyClipping(Ljavax/microedition/m3g/Graphics3D;)V

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipWidth:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    iget v2, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipHeight:I

    div-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0, v1, v2}, Ljavax/microedition/m3g/Transform;->postScale(FFF)V

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipX:I

    neg-int v0, v0

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipY:I

    neg-int v1, v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, v2}, Ljavax/microedition/m3g/Transform;->postTranslate(FFF)V

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipX:I

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipY:I

    iget v2, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipWidth:I

    iget v3, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipHeight:I

    invoke-virtual {p1, v0, v1, v2, v3}, Ljavax/microedition/m3g/Graphics3D;->setViewport(IIII)V

    goto :goto_0
.end method

.method private bindContext(Ljavax/microedition/lcdui/Graphics;)V
    .locals 2

    const/16 v1, 0x40

    invoke-direct {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->isContextBound()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->unboundContext()V

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    if-lez v0, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    if-lez v0, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setCameraProjection(II)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->graphics3d:Ljavax/microedition/m3g/Graphics3D;

    invoke-virtual {v0, p1}, Ljavax/microedition/m3g/Graphics3D;->bindTarget(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->currentContext:Ljavax/microedition/lcdui/Graphics;

    goto :goto_0

    :cond_2
    invoke-direct {p0, v1, v1}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setCameraProjection(II)V

    goto :goto_1
.end method

.method private bindDefaultContext()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->defaultContext:Ljavax/microedition/lcdui/Graphics;

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->bindContext(Ljavax/microedition/lcdui/Graphics;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->resetToDefaultContext()V

    return-void
.end method

.method private disableModifiedColor()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->vertexBuffer:Ljavax/microedition/m3g/VertexBuffer;

    iget-object v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, v1, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    invoke-virtual {v0, v1}, Ljavax/microedition/m3g/VertexBuffer;->setDefaultColor(I)V

    return-void
.end method

.method public static getRenderingPlatform()Lcom/dchoc/toolkit/IRenderingPlatform;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private isContextBound()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->currentContext:Ljavax/microedition/lcdui/Graphics;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private orientMatrix(Ljavax/microedition/m3g/Transform;)V
    .locals 3

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {p1, v1, v0, v1}, Ljavax/microedition/m3g/Transform;->postScale(FFF)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    neg-int v0, v0

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    neg-int v1, v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Ljavax/microedition/m3g/Transform;->postTranslate(FFF)V

    return-void
.end method

.method private setCameraProjection(II)V
    .locals 5

    const/4 v4, 0x0

    if-lez p2, :cond_0

    if-gtz p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    int-to-float v0, p1

    int-to-float v1, p2

    div-float/2addr v0, v1

    cmpg-float v1, v0, v4

    if-gez v1, :cond_2

    neg-float v0, v0

    :cond_2
    iget-object v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->camera:Ljavax/microedition/m3g/Camera;

    int-to-float v2, p2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v1, v2, v0, v4, v3}, Ljavax/microedition/m3g/Camera;->setParallel(FFFF)V

    goto :goto_0
.end method

.method private setModifiedColor()V
    .locals 12

    const/16 v3, 0xff

    const v2, 0xff00

    const/4 v1, 0x0

    const/high16 v0, 0xff0000

    iget-object v4, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v7, v4, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    const v4, -0x7f7f80

    if-eq v7, v4, :cond_5

    iget-object v4, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v4, v4, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    shr-int/lit8 v5, v4, 0x18

    and-int/lit16 v8, v5, 0xff

    and-int v9, v4, v0

    and-int v10, v4, v2

    and-int/lit16 v11, v4, 0xff

    and-int v4, v7, v0

    const/high16 v5, 0x800000

    sub-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0x1

    const/high16 v5, 0xfe0000

    if-ne v4, v5, :cond_a

    move v6, v0

    :goto_0
    and-int v4, v7, v2

    add-int/lit16 v4, v4, -0x8000

    shl-int/lit8 v4, v4, 0x1

    const v5, 0xfe00

    if-ne v4, v5, :cond_9

    move v5, v2

    :goto_1
    and-int/lit16 v2, v7, 0xff

    add-int/lit8 v2, v2, -0x80

    shl-int/lit8 v2, v2, 0x1

    const/16 v4, 0xfe

    if-ne v2, v4, :cond_8

    move v4, v3

    :goto_2
    shr-int/lit8 v2, v7, 0x18

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v3, :cond_0

    const/16 v2, 0x100

    :cond_0
    mul-int/2addr v2, v8

    shr-int/lit8 v7, v2, 0x8

    add-int v3, v9, v6

    add-int v2, v10, v5

    add-int/2addr v4, v11

    if-gez v3, :cond_1

    move v3, v1

    :cond_1
    if-gez v2, :cond_2

    move v2, v1

    :cond_2
    if-gez v4, :cond_7

    :goto_3
    if-le v3, v0, :cond_3

    move v3, v0

    :cond_3
    if-le v2, v0, :cond_4

    move v2, v0

    :cond_4
    if-le v1, v0, :cond_6

    :goto_4
    iget-object v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->vertexBuffer:Ljavax/microedition/m3g/VertexBuffer;

    shl-int/lit8 v4, v7, 0x18

    or-int/2addr v3, v4

    or-int/2addr v2, v3

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Ljavax/microedition/m3g/VertexBuffer;->setDefaultColor(I)V

    :cond_5
    return-void

    :cond_6
    move v0, v1

    goto :goto_4

    :cond_7
    move v1, v4

    goto :goto_3

    :cond_8
    move v4, v2

    goto :goto_2

    :cond_9
    move v5, v4

    goto :goto_1

    :cond_a
    move v6, v4

    goto :goto_0
.end method

.method private unapplyClipping(Ljavax/microedition/m3g/Graphics3D;)V
    .locals 3

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {p1, v2, v2, v0, v1}, Ljavax/microedition/m3g/Graphics3D;->setViewport(IIII)V

    return-void
.end method

.method private unboundContext()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->graphics3d:Ljavax/microedition/m3g/Graphics3D;

    invoke-virtual {v0}, Ljavax/microedition/m3g/Graphics3D;->releaseTarget()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->currentContext:Ljavax/microedition/lcdui/Graphics;

    return-void
.end method


# virtual methods
.method public beginRenderingFrame(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method public clipRect(IIII)V
    .locals 6

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->getClipX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->getClipY()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->getClipWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->getClipHeight()I

    move-result v4

    add-int v2, p1, p3

    if-le v2, v1, :cond_0

    add-int v2, p2, p4

    if-le v2, v0, :cond_0

    add-int v2, v1, v3

    if-ge p1, v2, :cond_0

    add-int v2, v0, v4

    if-lt p2, v2, :cond_1

    :cond_0
    invoke-virtual {p0, v1, v0, v5, v5}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setClip(IIII)V

    :goto_0
    return-void

    :cond_1
    add-int v2, p1, p3

    add-int v5, v1, v3

    if-le v2, v5, :cond_2

    add-int v2, v1, v3

    :cond_2
    if-ge p1, v1, :cond_3

    move p1, v1

    :cond_3
    add-int v1, p2, p4

    add-int v3, v0, v4

    if-le v1, v3, :cond_4

    add-int v1, v0, v4

    :cond_4
    if-ge p2, v0, :cond_5

    move p2, v0

    :cond_5
    sub-int v0, v2, p1

    sub-int/2addr v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setClip(IIII)V

    goto :goto_0
.end method

.method public continueRenderingFrame()V
    .locals 0

    return-void
.end method

.method public disableAllEffects()V
    .locals 3

    const/16 v1, 0x400

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    const v1, -0x7f7f80

    iput v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput v2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput v2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput v2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    invoke-virtual {p0, v2}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setRenderMode(I)V

    invoke-virtual {p0, v2}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setFilters(I)V

    return-void
.end method

.method public drawImage(Lcom/dchoc/toolkit/DChocImage;IIII)V
    .locals 0

    return-void
.end method

.method public drawLine(IIII)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "TODO drawLine!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public drawRect(IIII)V
    .locals 3

    add-int v0, p1, p3

    invoke-virtual {p0, p1, p2, v0, p2}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->drawLine(IIII)V

    add-int v0, p2, p4

    add-int v1, p1, p3

    add-int v2, p2, p4

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->drawLine(IIII)V

    add-int v0, p2, p4

    invoke-virtual {p0, p1, p2, p1, v0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->drawLine(IIII)V

    add-int v0, p1, p3

    add-int v1, p1, p3

    add-int v2, p2, p4

    invoke-virtual {p0, v0, p2, v1, v2}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->drawLine(IIII)V

    return-void
.end method

.method public endRenderingFrame()V
    .locals 0

    return-void
.end method

.method public fillBezier([III)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "TODO fillBezier!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public fillEllipse(IIII)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "TODO fillEllipse!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public fillPolygon([III)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "TODO fillPolygon!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public fillRect(IIII)V
    .locals 0

    return-void
.end method

.method public fillTriangle(IIIIII)V
    .locals 0

    return-void
.end method

.method public getBlurHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    return v0
.end method

.method public getBlurWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    return v0
.end method

.method public getClipHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipHeight:I

    return v0
.end method

.method public getClipWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipWidth:I

    return v0
.end method

.method public getClipX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipX:I

    return v0
.end method

.method public getClipY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipY:I

    return v0
.end method

.method public getColor()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    return v0
.end method

.method public getColorModification()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    return v0
.end method

.method public getFilters()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    return v0
.end method

.method public getGraphicsContext()Ljavax/microedition/lcdui/Graphics;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget-object v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->context:Ljavax/microedition/lcdui/Graphics;

    return-object v0
.end method

.method public getPivotX()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotX:I

    return v0
.end method

.method public getPivotY()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotY:I

    return v0
.end method

.method public getRenderMode()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->renderMode:I

    return v0
.end method

.method public getRotation()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    return v0
.end method

.method public getScaleHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    return v0
.end method

.method public getScaleWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    return v0
.end method

.method public isFilterEnabled(I)Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v0, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFrameUpToDate(Lcom/dchoc/toolkit/DChocImage;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public makeImageTransparent(Lcom/dchoc/toolkit/DChocImage;II)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "TODO! M3G platform makeImageTransparent"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public platformBeginFrame(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method public platformEndFrame()V
    .locals 0

    return-void
.end method

.method public popParameters()V
    .locals 2

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "M3GRenderingPlattform ParameterStack out of bounds warning!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack:[Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    goto :goto_0
.end method

.method public pushParameters()V
    .locals 2

    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "M3GRenderingPlattform ParameterStack out of bounds warning!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack:[Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->copy(Lcom/dchoc/toolkit/M3GRenderingPlatform$State;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack:[Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->stack_index:I

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    goto :goto_0
.end method

.method public resetToDefaultContext()V
    .locals 0

    return-void
.end method

.method public setBlur(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurWidth:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->blurHeight:I

    return-void
.end method

.method public setClip(IIII)V
    .locals 0

    iput p3, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipWidth:I

    iput p4, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipHeight:I

    iput p1, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipX:I

    iput p2, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->clipY:I

    return-void
.end method

.method public setColor(I)V
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setColorARGB(I)V

    return-void
.end method

.method public setColor(IIII)V
    .locals 2

    and-int/lit16 v0, p1, 0xff

    shl-int/lit8 v0, v0, 0x18

    and-int/lit16 v1, p2, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int/lit16 v1, p3, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, p4, 0xff

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setColorARGB(I)V

    return-void
.end method

.method public setColorARGB(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->color:I

    return-void
.end method

.method public setColorKey(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->transparentColorKey:I

    return-void
.end method

.method public setColorModification(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->colorModification:I

    return-void
.end method

.method public setColorModification(IIII)V
    .locals 4

    shr-int/lit8 v0, p2, 0x1

    add-int/lit16 v0, v0, 0x80

    shr-int/lit8 v1, p3, 0x1

    add-int/lit16 v1, v1, 0x80

    shr-int/lit8 v2, p4, 0x1

    add-int/lit16 v2, v2, 0x80

    and-int/lit16 v3, p1, 0xff

    shl-int/lit8 v3, v3, 0x18

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v3

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, v2, 0xff

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->setColorModification(I)V

    return-void
.end method

.method public setFiltering(IZ)V
    .locals 3

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    or-int/2addr v1, p1

    iput v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iget v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    xor-int/lit8 v2, p1, -0x1

    and-int/2addr v1, v2

    iput v1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    goto :goto_0
.end method

.method public setFilters(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->filterMode:I

    return-void
.end method

.method public setGraphicsContext(Lcom/dchoc/toolkit/DChocImage;)V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Render to Image not supported."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->currentContext:Ljavax/microedition/lcdui/Graphics;

    if-ne p1, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/M3GRenderingPlatform;->bindContext(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0
.end method

.method public setPivot(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotX:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->pivotY:I

    return-void
.end method

.method public setRenderMode(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->renderMode:I

    return-void
.end method

.method public setRotation(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->rotation:I

    return-void
.end method

.method public setScale(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p1, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleX:I

    iget-object v0, p0, Lcom/dchoc/toolkit/M3GRenderingPlatform;->state:Lcom/dchoc/toolkit/M3GRenderingPlatform$State;

    iput p2, v0, Lcom/dchoc/toolkit/M3GRenderingPlatform$State;->scaleY:I

    return-void
.end method
