.class public Lcom/dchoc/toolkit/MIDP2RenderingPlatform;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IRenderingPlatform;


# static fields
.field private static final BEZIER_POINT_PER_PIXELS:I = 0x8

.field private static final BEZIER_STEP_FP:I = 0xf

.field private static final BILINEAR_ACCURACY:I = 0x8

.field private static final BUFFER_BLUR_CHANNEL:I = 0x4

.field private static final BUFFER_BLUR_RESULT:I = 0x3

.field private static final BUFFER_COLOR:I = 0x1

.field private static final BUFFER_COUNT:I = 0x5

.field private static final BUFFER_EXTRA:I = 0x78

.field private static final BUFFER_MODIFIED:I = 0x2

.field private static final BUFFER_ORIGINAL:I = 0x0

.field private static final PARAM_ANGLE:I = 0x2

.field private static final PARAM_BLUR_HEIGHT:I = 0xb

.field private static final PARAM_BLUR_WIDTH:I = 0xa

.field private static final PARAM_COLOR_MODIFICATION:I = 0x0

.field private static final PARAM_COUNT:I = 0xd

.field private static final PARAM_DO_GET_RGB:I = 0x5

.field private static final PARAM_FILTERS:I = 0x1

.field private static final PARAM_PIVOT_X:I = 0x7

.field private static final PARAM_PIVOT_Y:I = 0x8

.field private static final PARAM_PRIMITIVE_COLOR:I = 0xc

.field private static final PARAM_RENDER_MODE:I = 0x9

.field private static final PARAM_SCALE_HEIGHT:I = 0x4

.field private static final PARAM_SCALE_WIDTH:I = 0x3

.field private static final PARAM_TRANSFORMATION:I = 0x6

.field private static final TEMP_BUFFER_BG:I = 0x2

.field private static final TEMP_BUFFER_GENERIC:I = 0x0

.field private static final TEMP_BUFFER_GENERIC_2:I = 0x1

.field private static final TEMP_BUFFER_LINE:I = 0x3

.field private static final TRANSPARENT_COLOR:I = -0xff01

.field private static smBezierPolygon:[I

.field private static smColorKey:[I

.field private static smEdgeDeltaX:[I

.field private static smEdgeEndY:[I

.field private static smEdgeLastX:[I

.field private static smEdgeStartX:[I

.field private static smEdgeStartY:[I

.field private static smEllipseX:[I

.field private static smPolygonEdge:[I

.field private static smStopPoint:[I

.field private static smTempBuffer:[[I

.field private static smTempColorKeyGraphics:Ljavax/microedition/lcdui/Graphics;

.field private static smTempColorKeyImage:Ljavax/microedition/lcdui/Image;

.field private static sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;


# instance fields
.field private mEffectParam:[I

.field private mEffectStack:Ljava/util/Vector;

.field private mFrameHeight:I

.field private mFrameWidth:I

.field private mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

.field private mGraphicsStack:Ljava/util/Vector;

.field private mPolygonX:[I

.field private mPolygonY:[I

.field private mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

.field private mRenderTargetStack:Ljava/util/Vector;

.field private mRotatedHeight:I

.field private mRotatedMinX:I

.field private mRotatedMinY:I

.field private mRotatedWidth:I

.field private mRotatedX:[I

.field private mRotatedY:[I

.field private mUsableEffectStorage:Ljava/util/Vector;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [[I

    sput-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xd

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->disableAllEffects()V

    return-void
.end method

.method private allocateBuffer(IIZ[[I)V
    .locals 1

    aget-object v0, p4, p1

    if-eqz v0, :cond_0

    aget-object v0, p4, p1

    array-length v0, v0

    if-le p2, v0, :cond_2

    :cond_0
    if-eqz p3, :cond_1

    mul-int/lit8 v0, p2, 0x78

    div-int/lit8 p2, v0, 0x64

    :cond_1
    new-array v0, p2, [I

    aput-object v0, p4, p1

    :cond_2
    return-void
.end method

.method private bezierPoint(IIIII)I
    .locals 5

    const v0, 0x8000

    sub-int/2addr v0, p5

    mul-int v1, v0, v0

    shr-int/lit8 v1, v1, 0xf

    mul-int v2, p5, p5

    shr-int/lit8 v2, v2, 0xf

    mul-int v3, v1, v0

    shr-int/lit8 v3, v3, 0xf

    mul-int/2addr v3, p1

    mul-int/lit8 v4, p5, 0x3

    mul-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0xf

    mul-int/2addr v1, p2

    add-int/2addr v1, v3

    mul-int/lit8 v3, v2, 0x3

    mul-int/2addr v0, v3

    shr-int/lit8 v0, v0, 0xf

    mul-int/2addr v0, p3

    add-int/2addr v0, v1

    mul-int v1, v2, p5

    shr-int/lit8 v1, v1, 0xf

    mul-int/2addr v1, p4

    add-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0xf

    return v0
.end method

.method private bilinearFilter([IIIII)I
    .locals 11

    shr-int/lit8 v4, p2, 0x8

    shr-int/lit8 v5, p3, 0x8

    mul-int v0, v5, p4

    add-int v6, v0, v4

    const/4 v0, -0x1

    if-eq v4, v0, :cond_2

    const/4 v0, -0x1

    if-eq v5, v0, :cond_2

    aget v3, p1, v6

    add-int/lit8 v0, p4, -0x1

    if-ge v4, v0, :cond_1

    add-int/lit8 v0, v6, 0x1

    aget v2, p1, v0

    :goto_0
    const v0, 0xffffff

    and-int/2addr v0, v2

    const v1, 0xffffff

    and-int/2addr v1, v3

    add-int/lit8 v7, p5, -0x1

    if-ge v5, v7, :cond_7

    add-int v1, v6, p4

    add-int/lit8 v5, p4, -0x1

    if-ge v4, v5, :cond_0

    add-int/lit8 v0, v1, 0x1

    aget v0, p1, v0

    :cond_0
    aget v1, p1, v1

    move v10, v1

    move v1, v0

    move v0, v10

    :goto_1
    and-int/lit16 v4, p3, 0xff

    and-int/lit16 v5, p2, 0xff

    ushr-int/lit8 v6, v3, 0x18

    ushr-int/lit8 v7, v0, 0x18

    sub-int/2addr v7, v6

    mul-int/2addr v7, v4

    shr-int/lit8 v7, v7, 0x8

    add-int/2addr v6, v7

    ushr-int/lit8 v7, v2, 0x18

    ushr-int/lit8 v8, v1, 0x18

    sub-int/2addr v8, v7

    mul-int/2addr v8, v4

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    sub-int/2addr v7, v6

    mul-int/2addr v7, v5

    shr-int/lit8 v7, v7, 0x8

    add-int/2addr v6, v7

    shl-int/lit8 v6, v6, 0x18

    const v7, 0xff00ff

    and-int/2addr v7, v3

    const v8, 0xff00ff

    and-int/2addr v8, v0

    sub-int/2addr v8, v7

    mul-int/2addr v8, v4

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v8, v2

    const v9, 0xff00ff

    and-int/2addr v9, v1

    sub-int/2addr v9, v8

    mul-int/2addr v9, v4

    shr-int/lit8 v9, v9, 0x8

    add-int/2addr v8, v9

    const v9, 0xff00ff

    and-int/2addr v8, v9

    sub-int/2addr v8, v7

    mul-int/2addr v8, v5

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v7, v8

    or-int/2addr v6, v7

    const v7, 0xff00

    and-int/2addr v3, v7

    const v7, 0xff00

    and-int/2addr v0, v7

    sub-int/2addr v0, v3

    mul-int/2addr v0, v4

    shr-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v3

    const v3, 0xff00

    and-int/2addr v2, v3

    const v3, 0xff00

    and-int/2addr v1, v3

    sub-int/2addr v1, v2

    mul-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    mul-int/2addr v1, v5

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    const v1, 0xff00

    and-int/2addr v0, v1

    or-int/2addr v0, v6

    return v0

    :cond_1
    const v0, 0xffffff

    and-int v2, v3, v0

    goto/16 :goto_0

    :cond_2
    const/4 v0, -0x1

    if-ne v4, v0, :cond_4

    add-int/lit8 v0, v6, 0x1

    const/4 v1, -0x1

    if-ne v5, v1, :cond_3

    add-int/2addr v0, p4

    aget v1, p1, v0

    const v0, 0xffffff

    and-int/2addr v0, v1

    move v2, v0

    move v3, v0

    goto/16 :goto_1

    :cond_3
    aget v3, p1, v0

    const v1, 0xffffff

    and-int/2addr v1, v3

    add-int/lit8 v2, p5, -0x1

    if-ge v5, v2, :cond_6

    add-int/2addr v0, p4

    aget v0, p1, v0

    :goto_2
    const v2, 0xffffff

    and-int/2addr v2, v0

    move v10, v2

    move v2, v3

    move v3, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1

    :cond_4
    add-int v0, v6, p4

    aget v2, p1, v0

    const v1, 0xffffff

    and-int/2addr v1, v2

    add-int/lit8 v3, p4, -0x1

    if-ge v4, v3, :cond_5

    add-int/lit8 v0, v0, 0x1

    aget v0, p1, v0

    :goto_3
    const v3, 0xffffff

    and-int/2addr v3, v0

    move v10, v2

    move v2, v3

    move v3, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1

    :cond_5
    move v0, v1

    goto :goto_3

    :cond_6
    move v0, v1

    goto :goto_2

    :cond_7
    move v10, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1
.end method

.method private calculateRotatedFrameSize(III)V
    .locals 12

    invoke-static {p1}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v0

    invoke-static {p1}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v1

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    neg-int v4, v2

    mul-int/2addr v4, p2

    shr-int/lit8 v4, v4, 0xa

    shl-int/lit8 v2, v2, 0x1

    mul-int/2addr v2, p2

    shr-int/lit8 v2, v2, 0xa

    add-int/2addr v2, v4

    neg-int v5, v3

    mul-int/2addr v5, p3

    shr-int/lit8 v5, v5, 0xa

    shl-int/lit8 v3, v3, 0x1

    mul-int/2addr v3, p3

    shr-int/lit8 v3, v3, 0xa

    add-int/2addr v3, v5

    iget-object v6, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    const/4 v7, 0x0

    mul-int v8, v4, v1

    mul-int v9, v5, v0

    sub-int/2addr v8, v9

    aput v8, v6, v7

    iget-object v6, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    const/4 v7, 0x0

    mul-int v8, v5, v1

    mul-int v9, v4, v0

    add-int/2addr v8, v9

    aput v8, v6, v7

    iget-object v6, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    const/4 v7, 0x1

    mul-int v8, v2, v1

    mul-int v9, v5, v0

    sub-int/2addr v8, v9

    aput v8, v6, v7

    iget-object v6, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    const/4 v7, 0x1

    mul-int/2addr v5, v1

    mul-int v8, v2, v0

    add-int/2addr v5, v8

    aput v5, v6, v7

    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    const/4 v6, 0x2

    mul-int v7, v2, v1

    mul-int v8, v3, v0

    sub-int/2addr v7, v8

    aput v7, v5, v6

    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    const/4 v6, 0x2

    mul-int v7, v3, v1

    mul-int/2addr v2, v0

    add-int/2addr v2, v7

    aput v2, v5, v6

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    const/4 v5, 0x3

    mul-int v6, v4, v1

    mul-int v7, v3, v0

    sub-int/2addr v6, v7

    aput v6, v2, v5

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    const/4 v5, 0x3

    mul-int/2addr v1, v3

    mul-int/2addr v0, v4

    add-int/2addr v0, v1

    aput v0, v2, v5

    const v4, 0x7fffffff

    const/high16 v3, -0x80000000

    const v1, 0x7fffffff

    const/high16 v2, -0x80000000

    const/4 v0, 0x4

    move v10, v0

    move v0, v3

    move v3, v10

    move v11, v1

    move v1, v4

    move v4, v11

    :cond_0
    :goto_0
    add-int/lit8 v3, v3, -0x1

    if-ltz v3, :cond_4

    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    aget v5, v5, v3

    if-le v5, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    aget v0, v0, v3

    :cond_1
    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    aget v5, v5, v3

    if-ge v5, v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    aget v1, v1, v3

    :cond_2
    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    aget v5, v5, v3

    if-le v5, v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    aget v2, v2, v3

    :cond_3
    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    aget v5, v5, v3

    if-ge v5, v4, :cond_0

    iget-object v4, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    aget v4, v4, v3

    goto :goto_0

    :cond_4
    shr-int/lit8 v1, v1, 0x10

    shr-int/lit8 v3, v4, 0x10

    shr-int/lit8 v0, v0, 0x10

    shr-int/lit8 v2, v2, 0x10

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    iget v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    if-nez v0, :cond_5

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    :cond_5
    sub-int v0, v2, v3

    iput v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    iget v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    :cond_6
    iput v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinX:I

    iput v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinY:I

    return-void
.end method

.method private createPixelBuffer(Lcom/dchoc/toolkit/DChocImage;I)V
    .locals 9

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v0, v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getBuffer()[[I

    move-result-object v8

    invoke-direct {p0, v2, v0, v2, v8}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    aget-object v1, v8, v2

    iget v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v6, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v7, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    move-object v0, p1

    move v4, v2

    move v5, v2

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/toolkit/DChocImage;->getRGB([IIIIIII)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_0

    aget-object v0, v8, v2

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    invoke-direct {p0, v0, v1, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->fixTransparentPixels([III)V

    :cond_0
    aget-object v0, v8, v2

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->transformBuffer([IIII)V

    return-void
.end method

.method private doBlur([IIIII[[I)[I
    .locals 14

    const/4 v1, 0x1

    move/from16 v0, p4

    if-ge v0, v1, :cond_0

    const/16 p4, 0x1

    :cond_0
    const/4 v1, 0x1

    move/from16 v0, p5

    if-ge v0, v1, :cond_1

    const/16 p5, 0x1

    :cond_1
    mul-int v1, p2, p3

    const/4 v2, 0x3

    const/4 v3, 0x1

    move-object/from16 v0, p6

    invoke-direct {p0, v2, v1, v3, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    const/4 v2, 0x4

    const/4 v3, 0x1

    move-object/from16 v0, p6

    invoke-direct {p0, v2, v1, v3, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    const/4 v2, 0x3

    aget-object v8, p6, v2

    const/4 v2, 0x4

    aget-object v5, p6, v2

    const/high16 v2, 0x10000

    shl-int/lit8 v3, p4, 0x1

    add-int/lit8 v3, v3, 0x1

    shl-int/lit8 v4, p5, 0x1

    add-int/lit8 v4, v4, 0x1

    mul-int/2addr v3, v4

    div-int v9, v2, v3

    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_2

    const/4 v2, 0x0

    aput v2, v8, v1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_1
    const/16 v1, 0x18

    if-gt v6, v1, :cond_7

    move-object v1, p0

    move-object v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->doBlurPreComputation([III[II)V

    const/4 v2, 0x0

    const/4 v1, 0x0

    move v7, v1

    :goto_2
    move/from16 v0, p3

    if-ge v7, v0, :cond_6

    sub-int v1, v7, p5

    if-gez v1, :cond_9

    const/4 v1, 0x0

    move v3, v1

    :goto_3
    add-int v1, v7, p5

    move/from16 v0, p3

    if-lt v1, v0, :cond_3

    add-int/lit8 v1, p3, -0x1

    :cond_3
    mul-int v10, v3, p2

    mul-int v11, v1, p2

    const/4 v1, 0x0

    move v3, v1

    move v4, v2

    :goto_4
    move/from16 v0, p2

    if-ge v3, v0, :cond_5

    sub-int v1, v3, p4

    if-gez v1, :cond_8

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    add-int v1, v3, p4

    move/from16 v0, p2

    if-lt v1, v0, :cond_4

    add-int/lit8 v1, p2, -0x1

    :cond_4
    add-int v12, v1, v11

    aget v12, v5, v12

    add-int v13, v2, v10

    aget v13, v5, v13

    add-int/2addr v12, v13

    add-int/2addr v2, v11

    aget v2, v5, v2

    sub-int v2, v12, v2

    add-int/2addr v1, v10

    aget v1, v5, v1

    sub-int v1, v2, v1

    add-int/lit8 v2, v4, 0x1

    aget v12, v8, v4

    mul-int/2addr v1, v9

    shr-int/lit8 v1, v1, 0x10

    shl-int/2addr v1, v6

    or-int/2addr v1, v12

    aput v1, v8, v4

    add-int/lit8 v1, v3, 0x1

    move v3, v1

    move v4, v2

    goto :goto_4

    :cond_5
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    move v2, v4

    goto :goto_2

    :cond_6
    add-int/lit8 v6, v6, 0x8

    goto :goto_1

    :cond_7
    return-object v8

    :cond_8
    move v2, v1

    goto :goto_5

    :cond_9
    move v3, v1

    goto :goto_3
.end method

.method private doBlurPreComputation([III[II)V
    .locals 5

    const/4 v2, 0x1

    const/4 v1, 0x0

    aget v0, p1, v1

    ushr-int/2addr v0, p5

    and-int/lit16 v0, v0, 0xff

    aput v0, p4, v1

    add-int v0, v2, p2

    add-int/lit8 v1, v0, -0x1

    move v0, v2

    :goto_0
    if-ge v0, v1, :cond_0

    aget v3, p1, v0

    ushr-int/2addr v3, p5

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v0, -0x1

    aget v4, p4, v4

    add-int/2addr v3, v4

    aput v3, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_1
    add-int/lit8 p3, p3, -0x1

    if-lt p3, v2, :cond_2

    add-int/lit8 v0, v1, 0x1

    aget v3, p1, v0

    ushr-int/2addr v3, p5

    and-int/lit16 v3, v3, 0xff

    sub-int v4, v0, p2

    aget v4, p4, v4

    add-int/2addr v3, v4

    aput v3, p4, v1

    add-int v1, v0, p2

    add-int/lit8 v1, v1, -0x1

    :goto_2
    if-ge v0, v1, :cond_1

    aget v3, p1, v0

    ushr-int/2addr v3, p5

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v0, -0x1

    aget v4, p4, v4

    add-int/2addr v3, v4

    sub-int v4, v0, p2

    add-int/lit8 v4, v4, -0x1

    aget v4, p4, v4

    sub-int/2addr v3, v4

    sub-int v4, v0, p2

    aget v4, p4, v4

    add-int/2addr v3, v4

    aput v3, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    move v1, v0

    goto :goto_1

    :cond_2
    return-void
.end method

.method private doRotation(III[[I)V
    .locals 28

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    if-nez v2, :cond_0

    const/4 v2, 0x4

    new-array v2, v2, [I

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedX:[I

    const/4 v2, 0x4

    new-array v2, v2, [I

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedY:[I

    :cond_0
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPixelBuffer([[I)[I

    move-result-object v3

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    invoke-direct/range {p0 .. p3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->calculateRotatedFrameSize(III)V

    const/4 v2, 0x2

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    mul-int/2addr v4, v5

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v2, v4, v5, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    const/4 v2, 0x2

    aget-object v23, p4, v2

    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    move/from16 v0, p1

    neg-int v2, v0

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v2

    move/from16 v0, p1

    neg-int v4, v0

    invoke-static {v4}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v4

    shl-int/lit8 v5, v2, 0xa

    div-int v24, v5, p2

    shl-int/lit8 v2, v2, 0xa

    div-int v16, v2, p3

    shl-int/lit8 v2, v4, 0xa

    div-int v17, v2, p2

    shl-int/lit8 v2, v4, 0xa

    div-int v25, v2, p3

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinX:I

    mul-int v2, v2, v17

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinY:I

    mul-int v4, v4, v24

    sub-int/2addr v2, v4

    shl-int/lit8 v4, v6, 0xe

    add-int v10, v2, v4

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinY:I

    mul-int v2, v2, v25

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedMinX:I

    mul-int v4, v4, v16

    add-int/2addr v2, v4

    shl-int/lit8 v4, v7, 0xe

    add-int v5, v2, v4

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v26

    if-eqz v26, :cond_4

    const/16 v2, -0x8000

    move v8, v2

    :goto_0
    const/4 v11, 0x0

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    :goto_1
    add-int/lit8 v20, v2, -0x1

    if-ltz v20, :cond_f

    sub-int v22, v10, v24

    add-int v21, v5, v25

    const/4 v4, 0x0

    const/4 v12, 0x0

    const/4 v2, 0x0

    move/from16 v19, v2

    :goto_2
    const/4 v2, 0x2

    move/from16 v0, v19

    if-ge v0, v2, :cond_15

    const/4 v2, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    move/from16 v0, v19

    if-ne v0, v14, :cond_14

    move v14, v7

    move/from16 v15, v16

    move/from16 v18, v5

    :goto_3
    shl-int/lit8 v14, v14, 0xf

    move/from16 v0, v18

    if-ge v0, v8, :cond_5

    if-lez v15, :cond_13

    sub-int v2, v18, v8

    neg-int v2, v2

    div-int/2addr v2, v15

    mul-int v27, v2, v15

    add-int v27, v27, v18

    move/from16 v0, v27

    if-ge v0, v8, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    :goto_4
    mul-int v27, v9, v15

    sub-int v27, v27, v15

    add-int v18, v18, v27

    move/from16 v0, v18

    if-ge v0, v8, :cond_6

    if-gez v15, :cond_12

    sub-int v13, v18, v8

    div-int/2addr v13, v15

    mul-int v14, v13, v15

    sub-int v14, v18, v14

    if-ge v14, v8, :cond_2

    add-int/lit8 v13, v13, 0x1

    :cond_2
    :goto_5
    if-le v13, v12, :cond_8

    if-lt v13, v9, :cond_7

    move v2, v9

    :goto_6
    add-int v12, v4, v2

    if-lt v12, v9, :cond_b

    const/4 v2, 0x0

    move v4, v2

    move v2, v9

    :cond_3
    :goto_7
    add-int v14, v11, v9

    add-int v12, v4, v11

    sub-int v15, v14, v2

    move v2, v11

    :goto_8
    if-ge v2, v12, :cond_c

    add-int/lit8 v4, v2, 0x1

    const/4 v11, 0x0

    aput v11, v23, v2

    move v2, v4

    goto :goto_8

    :cond_4
    const/4 v2, 0x0

    move v8, v2

    goto :goto_0

    :cond_5
    move/from16 v0, v18

    if-lt v0, v14, :cond_1

    if-gez v15, :cond_13

    sub-int v2, v18, v14

    neg-int v0, v15

    move/from16 v27, v0

    div-int v2, v2, v27

    mul-int v27, v2, v15

    add-int v27, v27, v18

    move/from16 v0, v27

    if-lt v0, v14, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_6
    move/from16 v0, v18

    if-lt v0, v14, :cond_2

    if-lez v15, :cond_12

    sub-int v13, v18, v14

    div-int/2addr v13, v15

    mul-int/2addr v15, v13

    sub-int v15, v18, v15

    if-lt v15, v14, :cond_2

    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    :cond_7
    move v12, v13

    :cond_8
    if-le v2, v4, :cond_9

    if-lt v2, v9, :cond_a

    move v2, v12

    move v4, v9

    goto :goto_6

    :cond_9
    move v2, v4

    :cond_a
    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v4

    move v4, v2

    goto/16 :goto_2

    :cond_b
    if-eqz v4, :cond_3

    mul-int v12, v4, v17

    add-int/2addr v10, v12

    mul-int v12, v4, v16

    add-int/2addr v5, v12

    goto :goto_7

    :cond_c
    if-nez v26, :cond_11

    :goto_9
    if-ge v2, v15, :cond_d

    add-int/lit8 v4, v2, 0x1

    shr-int/lit8 v11, v10, 0xf

    shr-int/lit8 v12, v5, 0xf

    mul-int/2addr v12, v6

    add-int/2addr v11, v12

    aget v11, v3, v11

    aput v11, v23, v2

    add-int v10, v10, v17

    add-int v5, v5, v16

    move v2, v4

    goto :goto_9

    :goto_a
    if-ge v10, v15, :cond_10

    add-int/lit8 v13, v10, 0x1

    shr-int/lit8 v4, v12, 0x7

    shr-int/lit8 v5, v11, 0x7

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->bilinearFilter([IIIII)I

    move-result v2

    aput v2, v23, v10

    add-int v10, v12, v17

    add-int v5, v11, v16

    move v11, v5

    move v12, v10

    move v10, v13

    goto :goto_a

    :cond_d
    :goto_b
    if-ge v2, v14, :cond_e

    add-int/lit8 v4, v2, 0x1

    const/4 v5, 0x0

    aput v5, v23, v2

    move v2, v4

    goto :goto_b

    :cond_e
    move v11, v2

    move/from16 v5, v21

    move/from16 v10, v22

    move/from16 v2, v20

    goto/16 :goto_1

    :cond_f
    return-void

    :cond_10
    move v2, v10

    goto :goto_b

    :cond_11
    move v11, v5

    move v12, v10

    move v10, v2

    goto :goto_a

    :cond_12
    move v13, v9

    goto/16 :goto_5

    :cond_13
    move v2, v9

    goto/16 :goto_4

    :cond_14
    move v14, v6

    move/from16 v15, v17

    move/from16 v18, v10

    goto/16 :goto_3

    :cond_15
    move v2, v12

    goto/16 :goto_6
.end method

.method private static drawAlphaHLine([IIIIZ)V
    .locals 7

    const v0, 0xffff

    const v1, 0xffffff

    and-int v3, p3, v1

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    aget v0, p0, p1

    const/high16 v1, -0x80000000

    or-int/2addr v1, v3

    or-int/2addr v0, v1

    aput v0, p0, p1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v1, p2, 0x1

    div-int v2, v0, v1

    const/4 v1, 0x0

    if-nez p4, :cond_2

    neg-int v1, v2

    :goto_0
    add-int/2addr v0, v1

    add-int v4, p2, p1

    :goto_1
    if-ge p1, v4, :cond_0

    add-int/lit8 v2, p1, 0x1

    aget v5, p0, p1

    shr-int/lit8 v6, v0, 0x8

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v6, v3

    or-int/2addr v5, v6

    aput v5, p0, p1

    add-int/2addr v0, v1

    move p1, v2

    goto :goto_1

    :cond_2
    move v0, v1

    move v1, v2

    goto :goto_0
.end method

.method private drawBuffer([IIIII)V
    .locals 16

    if-lez p4, :cond_0

    if-gtz p5, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipX()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipWidth()I

    move-result v1

    add-int v3, v5, v1

    if-lez v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipY()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipHeight()I

    move-result v1

    add-int v4, v6, v1

    if-lez v4, :cond_0

    if-gez v6, :cond_2

    const/4 v6, 0x0

    :cond_2
    if-gez v5, :cond_3

    const/4 v5, 0x0

    :cond_3
    move/from16 v0, p2

    if-ge v0, v3, :cond_0

    move/from16 v0, p3

    if-ge v0, v4, :cond_0

    add-int v1, p2, p4

    if-le v1, v5, :cond_0

    add-int v1, p3, p5

    if-le v1, v6, :cond_0

    const/4 v2, 0x0

    const/4 v1, 0x0

    add-int v7, p2, p4

    if-le v7, v3, :cond_10

    add-int v7, p2, p4

    sub-int v3, v7, v3

    sub-int v7, p4, v3

    :goto_1
    move/from16 v0, p2

    if-ge v0, v5, :cond_f

    sub-int v3, p2, v5

    sub-int/2addr v2, v3

    sub-int v3, p2, v5

    add-int/2addr v7, v3

    move v11, v2

    :goto_2
    add-int v2, p3, p5

    if-le v2, v4, :cond_e

    add-int v2, p3, p5

    sub-int/2addr v2, v4

    sub-int v8, p5, v2

    :goto_3
    move/from16 v0, p3

    if-ge v0, v6, :cond_d

    sub-int v2, p3, v6

    sub-int/2addr v1, v2

    sub-int v2, p3, v6

    add-int/2addr v8, v2

    move v9, v1

    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRenderMode()I

    move-result v10

    if-nez v10, :cond_4

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    mul-int v2, v9, p4

    add-int v3, v2, v11

    const/4 v9, 0x1

    move-object/from16 v2, p1

    move/from16 v4, p4

    invoke-virtual/range {v1 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    goto :goto_0

    :cond_4
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    if-eqz v1, :cond_0

    mul-int v1, p4, p5

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    const/4 v2, 0x2

    aget-object v2, v1, v2

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    mul-int v3, v9, p4

    add-int/2addr v3, v11

    move/from16 v4, p4

    invoke-virtual/range {v1 .. v8}, Lcom/dchoc/toolkit/DChocImage;->getRGB([IIIIIII)V

    const/4 v1, 0x1

    if-ne v10, v1, :cond_6

    mul-int v1, p4, p5

    :goto_5
    add-int/lit8 v10, v1, -0x1

    if-ltz v10, :cond_8

    aget v12, v2, v10

    aget v3, p1, v10

    ushr-int/lit8 v13, v3, 0x18

    const v1, 0xff00ff

    and-int/2addr v1, v3

    mul-int/2addr v1, v13

    shr-int/lit8 v14, v1, 0x8

    const/high16 v1, 0xff0000

    and-int/2addr v1, v12

    const/high16 v4, 0xff0000

    and-int/2addr v4, v14

    add-int/2addr v1, v4

    const/high16 v4, 0xff0000

    if-le v1, v4, :cond_c

    const/high16 v1, 0xff0000

    move v4, v1

    :goto_6
    const v1, 0xff00

    and-int/2addr v1, v12

    const v15, 0xff00

    and-int/2addr v3, v15

    mul-int/2addr v3, v13

    shr-int/lit8 v3, v3, 0x8

    const v13, 0xff00

    and-int/2addr v3, v13

    add-int/2addr v1, v3

    const v3, 0xff00

    if-le v1, v3, :cond_b

    const v1, 0xff00

    move v3, v1

    :goto_7
    and-int/lit16 v1, v12, 0xff

    and-int/lit16 v12, v14, 0xff

    add-int/2addr v1, v12

    const/16 v12, 0xff

    if-le v1, v12, :cond_5

    const/16 v1, 0xff

    :cond_5
    or-int/2addr v3, v4

    or-int/2addr v1, v3

    aput v1, v2, v10

    move v1, v10

    goto :goto_5

    :cond_6
    mul-int v1, p4, p5

    :goto_8
    add-int/lit8 v10, v1, -0x1

    if-ltz v10, :cond_8

    aget v12, v2, v10

    aget v3, p1, v10

    ushr-int/lit8 v13, v3, 0x18

    const v1, 0xff00ff

    and-int/2addr v1, v3

    mul-int/2addr v1, v13

    shr-int/lit8 v14, v1, 0x8

    const/high16 v1, 0xff0000

    and-int/2addr v1, v12

    const/high16 v4, 0xff0000

    and-int/2addr v4, v14

    sub-int/2addr v1, v4

    if-gez v1, :cond_a

    const/4 v1, 0x0

    move v4, v1

    :goto_9
    const v1, 0xff00

    and-int/2addr v1, v12

    const v15, 0xff00

    and-int/2addr v3, v15

    mul-int/2addr v3, v13

    shr-int/lit8 v3, v3, 0x8

    const v13, 0xff00

    and-int/2addr v3, v13

    sub-int/2addr v1, v3

    if-gez v1, :cond_9

    const/4 v1, 0x0

    move v3, v1

    :goto_a
    and-int/lit16 v1, v12, 0xff

    and-int/lit16 v12, v14, 0xff

    sub-int/2addr v1, v12

    if-gez v1, :cond_7

    const/4 v1, 0x0

    :cond_7
    or-int/2addr v3, v4

    or-int/2addr v1, v3

    aput v1, v2, v10

    move v1, v10

    goto :goto_8

    :cond_8
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    mul-int v3, v9, p4

    add-int/2addr v3, v11

    const/4 v9, 0x0

    move/from16 v4, p4

    invoke-virtual/range {v1 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    goto/16 :goto_0

    :cond_9
    move v3, v1

    goto :goto_a

    :cond_a
    move v4, v1

    goto :goto_9

    :cond_b
    move v3, v1

    goto :goto_7

    :cond_c
    move v4, v1

    goto :goto_6

    :cond_d
    move v9, v1

    move/from16 v6, p3

    goto/16 :goto_4

    :cond_e
    move/from16 v8, p5

    goto/16 :goto_3

    :cond_f
    move v11, v2

    move/from16 v5, p2

    goto/16 :goto_2

    :cond_10
    move/from16 v7, p4

    goto/16 :goto_1
.end method

.method private drawImageWithoutEffects(Lcom/dchoc/toolkit/DChocImage;III)V
    .locals 11

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getImage()Ljavax/microedition/lcdui/Image;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v0

    add-int v7, p2, v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v0

    add-int v8, p3, v0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->isRegioned()Z

    move-result v9

    if-eqz p4, :cond_7

    const/4 v6, 0x0

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    const/4 v6, 0x2

    :cond_0
    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_1

    or-int/lit8 v6, v6, 0x1

    :cond_1
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_4

    or-int/lit8 v6, v6, 0x5

    :cond_2
    :goto_0
    if-nez v9, :cond_6

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getHeight()I

    move-result v5

    const/16 v9, 0x14

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    :cond_3
    :goto_1
    return-void

    :cond_4
    and-int/lit8 v0, p4, 0x8

    if-eqz v0, :cond_5

    or-int/lit8 v6, v6, 0x3

    goto :goto_0

    :cond_5
    and-int/lit8 v0, p4, 0x10

    if-eqz v0, :cond_2

    or-int/lit8 v6, v6, 0x6

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionX()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionY()I

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionWidth()I

    move-result v4

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionHeight()I

    move-result v5

    const/16 v9, 0x14

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    goto :goto_1

    :cond_7
    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v0, 0x0

    if-eqz v9, :cond_9

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v4

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v3

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v0

    and-int/lit8 v5, p4, 0x4

    if-nez v5, :cond_8

    and-int/lit8 v5, p4, 0x10

    if-eqz v5, :cond_a

    :cond_8
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionHeight()I

    move-result v6

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionWidth()I

    move-result v5

    :goto_2
    add-int v10, v7, v6

    if-le v10, v4, :cond_3

    add-int v10, v8, v5

    if-le v10, v3, :cond_3

    add-int v10, v4, v2

    if-ge v7, v10, :cond_3

    add-int v10, v3, v0

    if-ge v8, v10, :cond_3

    iget-object v10, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v10, v7, v8, v6, v5}, Ljavax/microedition/lcdui/Graphics;->clipRect(IIII)V

    :cond_9
    if-eqz p4, :cond_b

    :goto_3
    if-eqz v9, :cond_3

    iget-object v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v1, v4, v3, v2, v0}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    goto :goto_1

    :cond_a
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionWidth()I

    move-result v6

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionHeight()I

    move-result v5

    goto :goto_2

    :cond_b
    if-eqz v9, :cond_c

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionX()I

    move-result v5

    sub-int/2addr v7, v5

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionY()I

    move-result v5

    sub-int/2addr v8, v5

    :cond_c
    iget-object v5, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    const/16 v6, 0x14

    invoke-virtual {v5, v1, v7, v8, v6}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    goto :goto_3
.end method

.method private fixTransparentPixels([III)V
    .locals 3

    invoke-direct {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorKey()I

    move-result v1

    mul-int v0, p2, p3

    :cond_0
    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    aget v2, p1, v0

    if-ne v2, v1, :cond_0

    const/4 v2, 0x0

    aput v2, p1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getColorKey()I
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smColorKey:[I

    if-nez v0, :cond_0

    const v0, -0xff01

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorKey(I)V

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smColorKey:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method private getColorModification([I)I
    .locals 1

    const/4 v0, 0x0

    aget v0, p1, v0

    return v0
.end method

.method private getDirectGraphics()Lcom/nokia/mid/ui/DirectGraphics;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private getPixelBuffer([[I)[I
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v0, v0, v2

    const v1, -0x7f7f80

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    aget-object v0, p1, v0

    :goto_0
    return-object v0

    :cond_0
    aget-object v0, p1, v2

    goto :goto_0
.end method

.method private getRange(II)I
    .locals 2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-le v1, v0, :cond_0

    mul-int/lit8 v0, v0, 0x6a

    shr-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    mul-int/lit8 v1, v1, 0x6a

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public static getRenderingPlatform()Lcom/dchoc/toolkit/IRenderingPlatform;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;

    invoke-direct {v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    return-object v0
.end method

.method private getRotation([I)I
    .locals 1

    const/4 v0, 0x2

    aget v0, p1, v0

    return v0
.end method

.method private getScaleHeight([I)I
    .locals 1

    const/4 v0, 0x4

    aget v0, p1, v0

    return v0
.end method

.method private getScaleWidth([I)I
    .locals 1

    const/4 v0, 0x3

    aget v0, p1, v0

    return v0
.end method

.method private isAnyEffectEnabled()Z
    .locals 4

    const/16 v3, 0x400

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorModification()I

    move-result v1

    const v2, -0x7f7f80

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v1

    if-ne v1, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v1

    if-ne v1, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRenderMode()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurWidth()I

    move-result v1

    if-gt v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurHeight()I

    move-result v1

    if-gt v1, v0, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method private renderPrimitiveWithAPI()Z
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorModification()I

    move-result v1

    const v2, -0x7f7f80

    if-ne v1, v2, :cond_0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRenderMode()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurWidth()I

    move-result v1

    if-gt v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurHeight()I

    move-result v1

    if-gt v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private transformBuffer([IIII)V
    .locals 9

    const/4 v0, 0x0

    if-nez p4, :cond_1

    :cond_0
    return-void

    :cond_1
    and-int/lit8 v1, p4, 0x3

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    mul-int v1, p2, p3

    shr-int/lit8 v4, v1, 0x1

    add-int/lit8 v1, v1, -0x1

    move v3, v0

    :goto_0
    if-lt v1, v4, :cond_6

    aget v5, p1, v1

    add-int/lit8 v2, v1, -0x1

    aget v6, p1, v3

    aput v6, p1, v1

    add-int/lit8 v1, v3, 0x1

    aput v5, p1, v3

    move v3, v1

    move v1, v2

    goto :goto_0

    :cond_2
    and-int/lit8 v1, p4, 0x1

    if-eqz v1, :cond_4

    shr-int/lit8 v5, p2, 0x1

    move v1, p3

    move v2, v0

    :goto_1
    add-int/lit8 v4, v1, -0x1

    if-ltz v4, :cond_6

    add-int v1, v2, p2

    add-int/lit8 v1, v1, -0x1

    add-int v6, v2, v5

    :goto_2
    if-ge v2, v6, :cond_3

    aget v7, p1, v2

    add-int/lit8 v3, v2, 0x1

    aget v8, p1, v1

    aput v8, p1, v2

    add-int/lit8 v2, v1, -0x1

    aput v7, p1, v1

    move v1, v2

    move v2, v3

    goto :goto_2

    :cond_3
    sub-int v1, p2, v5

    add-int/2addr v2, v1

    move v1, v4

    goto :goto_1

    :cond_4
    and-int/lit8 v1, p4, 0x2

    if-eqz v1, :cond_6

    add-int/lit8 v1, p3, -0x1

    mul-int v4, v1, p2

    shr-int/lit8 v1, p3, 0x1

    mul-int v5, v1, p2

    move v3, p2

    :cond_5
    add-int/lit8 v3, v3, -0x1

    if-ltz v3, :cond_6

    add-int v1, v4, v3

    add-int v6, v3, v5

    move v2, v3

    :goto_3
    if-ge v2, v6, :cond_5

    aget v7, p1, v2

    aget v8, p1, v1

    aput v8, p1, v2

    aput v7, p1, v1

    add-int/2addr v2, p2

    sub-int/2addr v1, p2

    goto :goto_3

    :cond_6
    and-int/lit8 v1, p4, 0x8

    if-eqz v1, :cond_7

    mul-int v1, p2, p3

    shr-int/lit8 v3, v1, 0x1

    add-int/lit8 v1, v1, -0x1

    move v2, v0

    move v0, v1

    :goto_4
    if-lt v0, v3, :cond_0

    aget v4, p1, v0

    add-int/lit8 v1, v0, -0x1

    aget v5, p1, v2

    aput v5, p1, v0

    add-int/lit8 v0, v2, 0x1

    aput v4, p1, v2

    move v2, v0

    move v0, v1

    goto :goto_4

    :cond_7
    and-int/lit8 v1, p4, 0x4

    if-nez v1, :cond_8

    and-int/lit8 v1, p4, 0x10

    if-eqz v1, :cond_0

    :cond_8
    mul-int v1, p2, p3

    const/4 v2, 0x1

    sget-object v3, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    aget-object v5, v1, v0

    mul-int v1, p2, p3

    :goto_5
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_9

    aget v2, p1, v1

    aput v2, v5, v1

    goto :goto_5

    :cond_9
    and-int/lit8 v1, p4, 0x4

    if-eqz v1, :cond_b

    move v4, v0

    move v1, v0

    :goto_6
    if-ge v4, p2, :cond_0

    add-int/lit8 v0, p3, -0x1

    mul-int/2addr v0, p2

    add-int/2addr v0, v4

    move v2, v1

    move v1, v0

    move v0, p3

    :goto_7
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_a

    add-int/lit8 v3, v2, 0x1

    aget v6, v5, v1

    aput v6, p1, v2

    sub-int/2addr v1, p2

    move v2, v3

    goto :goto_7

    :cond_a
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    move v1, v2

    goto :goto_6

    :cond_b
    move v2, p2

    :goto_8
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_0

    move v1, v2

    move v3, v0

    move v0, p3

    :goto_9
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_c

    add-int/lit8 v4, v3, 0x1

    aget v6, v5, v1

    aput v6, p1, v3

    add-int/2addr v1, p2

    move v3, v4

    goto :goto_9

    :cond_c
    move v0, v3

    goto :goto_8
.end method

.method private updateBufferARGB(ILcom/dchoc/toolkit/DChocImage;)V
    .locals 12

    const v0, -0x7f7f80

    if-ne p1, v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p2}, Lcom/dchoc/toolkit/DChocImage;->getBuffer()[[I

    move-result-object v0

    const/4 v1, 0x0

    aget-object v7, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    const/4 v1, 0x1

    aget-object v8, v0, v1

    const/high16 v0, -0x1000000

    and-int v9, p1, v0

    const/high16 v0, 0xff0000

    and-int/2addr v0, p1

    const/high16 v1, 0x800000

    sub-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x1

    const/high16 v1, 0xfe0000

    if-ne v0, v1, :cond_1c

    const/high16 v0, 0xff0000

    move v6, v0

    :goto_0
    const v0, 0xff00

    and-int/2addr v0, p1

    add-int/lit16 v0, v0, -0x8000

    shl-int/lit8 v0, v0, 0x1

    const v1, 0xfe00

    if-ne v0, v1, :cond_1b

    const v0, 0xff00

    move v5, v0

    :goto_1
    and-int/lit16 v0, p1, 0xff

    add-int/lit8 v0, v0, -0x80

    shl-int/lit8 v0, v0, 0x1

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_2

    const/16 v0, 0xff

    :cond_2
    invoke-virtual {p2}, Lcom/dchoc/toolkit/DChocImage;->isMutable()Z

    move-result v1

    if-eqz v1, :cond_a

    if-nez v6, :cond_4

    if-nez v5, :cond_4

    if-nez v0, :cond_4

    iget v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v0, v1

    :goto_2
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    aget v1, v7, v0

    const/high16 v2, -0x1000000

    and-int/2addr v2, v1

    if-nez v2, :cond_3

    const/4 v1, 0x0

    aput v1, v8, v0

    goto :goto_2

    :cond_3
    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr v1, v9

    aput v1, v8, v0

    goto :goto_2

    :cond_4
    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v1, v2

    :goto_3
    add-int/lit8 v4, v1, -0x1

    if-ltz v4, :cond_0

    aget v10, v7, v4

    const/high16 v1, -0x1000000

    and-int/2addr v1, v10

    if-nez v1, :cond_5

    const/4 v1, 0x0

    aput v1, v8, v4

    move v1, v4

    goto :goto_3

    :cond_5
    const/high16 v1, 0xff0000

    and-int/2addr v1, v10

    add-int/2addr v1, v6

    const/high16 v2, 0xff0000

    if-le v1, v2, :cond_7

    const/high16 v1, 0xff0000

    move v3, v1

    :goto_4
    const v1, 0xff00

    and-int/2addr v1, v10

    add-int/2addr v1, v5

    const v2, 0xff00

    if-le v1, v2, :cond_8

    const v1, 0xff00

    move v2, v1

    :goto_5
    and-int/lit16 v1, v10, 0xff

    add-int/2addr v1, v0

    const/16 v10, 0xff

    if-le v1, v10, :cond_9

    const/16 v1, 0xff

    :cond_6
    :goto_6
    or-int/2addr v3, v9

    or-int/2addr v2, v3

    or-int/2addr v1, v2

    aput v1, v8, v4

    move v1, v4

    goto :goto_3

    :cond_7
    if-gez v1, :cond_1a

    const/4 v1, 0x0

    move v3, v1

    goto :goto_4

    :cond_8
    if-gez v1, :cond_19

    const/4 v1, 0x0

    move v2, v1

    goto :goto_5

    :cond_9
    if-gez v1, :cond_6

    const/4 v1, 0x0

    goto :goto_6

    :cond_a
    const/16 v1, 0xff

    if-ne v9, v1, :cond_f

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v1, v2

    :goto_7
    add-int/lit8 v4, v1, -0x1

    if-ltz v4, :cond_0

    aget v9, v7, v4

    const/high16 v1, 0xff0000

    and-int/2addr v1, v9

    add-int/2addr v1, v6

    const/high16 v2, 0xff0000

    if-le v1, v2, :cond_c

    const/high16 v1, 0xff0000

    move v3, v1

    :goto_8
    const v1, 0xff00

    and-int/2addr v1, v9

    add-int/2addr v1, v5

    const v2, 0xff00

    if-le v1, v2, :cond_d

    const v1, 0xff00

    move v2, v1

    :goto_9
    and-int/lit16 v1, v9, 0xff

    add-int/2addr v1, v0

    const/16 v10, 0xff

    if-le v1, v10, :cond_e

    const/16 v1, 0xff

    :cond_b
    :goto_a
    const/high16 v10, -0x1000000

    and-int/2addr v9, v10

    or-int/2addr v3, v9

    or-int/2addr v2, v3

    or-int/2addr v1, v2

    aput v1, v8, v4

    move v1, v4

    goto :goto_7

    :cond_c
    if-gez v1, :cond_18

    const/4 v1, 0x0

    move v3, v1

    goto :goto_8

    :cond_d
    if-gez v1, :cond_17

    const/4 v1, 0x0

    move v2, v1

    goto :goto_9

    :cond_e
    if-gez v1, :cond_b

    const/4 v1, 0x0

    goto :goto_a

    :cond_f
    ushr-int/lit8 v9, v9, 0x8

    if-nez v6, :cond_10

    if-nez v5, :cond_10

    if-nez v0, :cond_10

    iget v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v0, v1

    :goto_b
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    aget v1, v7, v0

    ushr-int/lit8 v2, v1, 0x18

    mul-int/2addr v2, v9

    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    const v3, 0xffffff

    and-int/2addr v1, v3

    or-int/2addr v1, v2

    aput v1, v8, v0

    goto :goto_b

    :cond_10
    iget v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    iget v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int/2addr v1, v2

    :goto_c
    add-int/lit8 v4, v1, -0x1

    if-ltz v4, :cond_0

    aget v10, v7, v4

    const/high16 v1, 0xff0000

    and-int/2addr v1, v10

    add-int/2addr v1, v6

    const/high16 v2, 0xff0000

    if-le v1, v2, :cond_12

    const/high16 v1, 0xff0000

    move v3, v1

    :goto_d
    const v1, 0xff00

    and-int/2addr v1, v10

    add-int/2addr v1, v5

    const v2, 0xff00

    if-le v1, v2, :cond_13

    const v1, 0xff00

    move v2, v1

    :goto_e
    and-int/lit16 v1, v10, 0xff

    add-int/2addr v1, v0

    const/16 v11, 0xff

    if-le v1, v11, :cond_14

    const/16 v1, 0xff

    :cond_11
    :goto_f
    ushr-int/lit8 v10, v10, 0x18

    mul-int/2addr v10, v9

    const/high16 v11, -0x1000000

    and-int/2addr v10, v11

    or-int/2addr v3, v10

    or-int/2addr v2, v3

    or-int/2addr v1, v2

    aput v1, v8, v4

    move v1, v4

    goto :goto_c

    :cond_12
    if-gez v1, :cond_16

    const/4 v1, 0x0

    move v3, v1

    goto :goto_d

    :cond_13
    if-gez v1, :cond_15

    const/4 v1, 0x0

    move v2, v1

    goto :goto_e

    :cond_14
    if-gez v1, :cond_11

    const/4 v1, 0x0

    goto :goto_f

    :cond_15
    move v2, v1

    goto :goto_e

    :cond_16
    move v3, v1

    goto :goto_d

    :cond_17
    move v2, v1

    goto/16 :goto_9

    :cond_18
    move v3, v1

    goto/16 :goto_8

    :cond_19
    move v2, v1

    goto/16 :goto_5

    :cond_1a
    move v3, v1

    goto/16 :goto_4

    :cond_1b
    move v5, v0

    goto/16 :goto_1

    :cond_1c
    move v6, v0

    goto/16 :goto_0
.end method


# virtual methods
.method public clipRect(IIII)V
    .locals 6

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipY()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getClipHeight()I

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
    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v2, v1, v0, v5, v5}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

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
    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    sub-int/2addr v2, p1

    sub-int/2addr v1, p2

    invoke-virtual {v0, p1, p2, v2, v1}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    goto :goto_0
.end method

.method public disableAllEffects()V
    .locals 3

    const/16 v2, 0x400

    const/4 v1, 0x0

    const v0, -0x7f7f80

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorModification(I)V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setRotation(I)V

    invoke-virtual {p0, v2, v2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setScale(II)V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setRenderMode(I)V

    invoke-virtual {p0, v1, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setBlur(II)V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setFilters(I)V

    return-void
.end method

.method public drawImage(Lcom/dchoc/toolkit/DChocImage;IIII)V
    .locals 26

    and-int/lit8 v4, p5, 0x1

    if-eqz v4, :cond_2

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    sub-int v14, p2, v4

    :goto_0
    and-int/lit8 v4, p5, 0x2

    if-eqz v4, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getHeight()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    sub-int p3, p3, v4

    :cond_0
    :goto_1
    invoke-direct/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isAnyEffectEnabled()Z

    move-result v4

    if-nez v4, :cond_4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-direct {v0, v1, v14, v2, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawImageWithoutEffects(Lcom/dchoc/toolkit/DChocImage;III)V

    :cond_1
    :goto_2
    return-void

    :cond_2
    and-int/lit8 v4, p5, 0x8

    if-eqz v4, :cond_1d

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getWidth()I

    move-result v4

    sub-int v14, p2, v4

    goto :goto_0

    :cond_3
    and-int/lit8 v4, p5, 0x20

    if-eqz v4, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getHeight()I

    move-result v4

    sub-int p3, p3, v4

    goto :goto_1

    :cond_4
    const/4 v4, 0x1

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getEffectParams()[I

    move-result-object v7

    if-eqz v7, :cond_7

    const/4 v5, 0x0

    const/16 v6, 0xd

    :cond_5
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_6

    const/16 v8, 0xc

    if-eq v6, v8, :cond_5

    aget v8, v7, v6

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v9, v9, v6

    if-eq v8, v9, :cond_5

    const/4 v5, 0x1

    :cond_6
    if-nez v5, :cond_7

    const/4 v4, 0x0

    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getBuffer()[[I

    move-result-object v10

    if-nez v10, :cond_8

    const/4 v5, 0x5

    new-array v10, v5, [[I

    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Lcom/dchoc/toolkit/DChocImage;->setBuffer([[I)V

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getWidth()I

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/toolkit/DChocImage;->getHeight()I

    move-result v5

    move-object/from16 v0, p0

    iput v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    if-eqz v7, :cond_9

    const/4 v5, 0x5

    aget v5, v7, v5

    if-nez v5, :cond_9

    const/4 v5, 0x6

    aget v5, v7, v5

    move/from16 v0, p4

    if-eq v0, v5, :cond_a

    :cond_9
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    invoke-direct {v0, v1, v2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->createPixelBuffer(Lcom/dchoc/toolkit/DChocImage;I)V

    const/4 v4, 0x1

    :cond_a
    and-int/lit8 v5, p4, 0x4

    if-nez v5, :cond_b

    and-int/lit8 v5, p4, 0x10

    if-eqz v5, :cond_c

    :cond_b
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    move-object/from16 v0, p0

    iput v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    move-object/from16 v0, p0

    iput v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    :cond_c
    move-object/from16 v0, p0

    iget v8, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v22

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v23

    mul-int v5, v8, v22

    shr-int/lit8 v13, v5, 0xa

    const/4 v5, 0x1

    if-lt v13, v5, :cond_1

    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    mul-int v5, v9, v23

    shr-int/lit8 v12, v5, 0xa

    const/4 v5, 0x1

    if-lt v12, v5, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorModification()I

    move-result v5

    if-nez v4, :cond_d

    if-eqz v7, :cond_d

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorModification([I)I

    move-result v11

    if-eq v5, v11, :cond_e

    :cond_d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v5, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->updateBufferARGB(ILcom/dchoc/toolkit/DChocImage;)V

    const/4 v4, 0x1

    :cond_e
    move-object/from16 v0, p0

    invoke-direct {v0, v10}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPixelBuffer([[I)[I

    move-result-object v5

    if-eqz v7, :cond_f

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation([I)I

    move-result v11

    if-ne v6, v11, :cond_f

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth([I)I

    move-result v11

    move/from16 v0, v22

    if-ne v0, v11, :cond_f

    move-object/from16 v0, p0

    invoke-direct {v0, v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight([I)I

    move-result v7

    move/from16 v0, v23

    if-eq v0, v7, :cond_1c

    :cond_f
    const/4 v4, 0x1

    move/from16 v21, v4

    :goto_3
    if-eqz v6, :cond_12

    if-eqz v21, :cond_11

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v1, v2, v10}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->doRotation(III[[I)V

    :goto_4
    invoke-static {v6}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v5

    invoke-static {v6}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v8

    neg-int v4, v14

    shl-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameWidth:I

    sub-int/2addr v4, v6

    mul-int v4, v4, v22

    shr-int/lit8 v9, v4, 0xa

    move/from16 v0, p3

    neg-int v4, v0

    shl-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mFrameHeight:I

    sub-int/2addr v4, v6

    mul-int v4, v4, v23

    shr-int/lit8 v11, v4, 0xa

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedWidth:I

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRotatedHeight:I

    mul-int v4, v9, v8

    mul-int v12, v11, v5

    sub-int/2addr v4, v12

    shl-int/lit8 v12, v6, 0xf

    add-int/2addr v4, v12

    shr-int/lit8 v4, v4, 0x10

    neg-int v4, v4

    mul-int/2addr v8, v11

    mul-int/2addr v5, v9

    add-int/2addr v5, v8

    shl-int/lit8 v8, v7, 0xf

    add-int/2addr v5, v8

    shr-int/lit8 v5, v5, 0x10

    neg-int v0, v5

    move/from16 p3, v0

    const/4 v5, 0x2

    aget-object v5, v10, v5

    move v11, v4

    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurWidth()I

    move-result v4

    const/4 v8, 0x1

    if-gt v4, v8, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurHeight()I

    move-result v4

    const/4 v8, 0x1

    if-le v4, v8, :cond_19

    :cond_10
    if-eqz v21, :cond_18

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getBlurHeight()I

    move-result v9

    move-object/from16 v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->doBlur([IIIII[[I)[I

    move-result-object v9

    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v4

    add-int v10, v4, v11

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v4

    add-int v11, v4, p3

    move-object/from16 v8, p0

    move v12, v6

    move v13, v7

    invoke-direct/range {v8 .. v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v5, 0x5

    const/4 v6, 0x0

    aput v6, v4, v5

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v5, 0x6

    aput p4, v4, v5

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/dchoc/toolkit/DChocImage;->copyEffectParam([I)V

    goto/16 :goto_2

    :cond_11
    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v1, v2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->calculateRotatedFrameSize(III)V

    goto/16 :goto_4

    :cond_12
    const/16 v4, 0x400

    move/from16 v0, v22

    if-ne v0, v4, :cond_13

    const/16 v4, 0x400

    move/from16 v0, v23

    if-eq v0, v4, :cond_1b

    :cond_13
    mul-int v4, v13, v12

    const/4 v6, 0x2

    const/4 v7, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v4, v7, v10}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    const/4 v4, 0x2

    aget-object v11, v10, v4

    if-eqz v21, :cond_17

    shl-int/lit8 v4, v8, 0xa

    div-int v24, v4, v13

    shl-int/lit8 v4, v9, 0xa

    div-int v25, v4, v12

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v7

    if-nez v7, :cond_15

    move/from16 v16, v4

    move v4, v12

    :goto_7
    add-int/lit8 v15, v4, -0x1

    if-ltz v15, :cond_17

    shr-int/lit8 v4, v16, 0xa

    mul-int/2addr v4, v8

    shl-int/lit8 v4, v4, 0xa

    move v7, v6

    move v6, v4

    move v4, v13

    :goto_8
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_14

    add-int/lit8 v9, v7, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v7

    add-int v6, v6, v24

    const/16 v7, 0x8

    if-le v4, v7, :cond_1a

    add-int/lit8 v7, v9, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v9

    add-int v6, v6, v24

    add-int/lit8 v9, v7, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v7

    add-int v6, v6, v24

    add-int/lit8 v7, v9, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v9

    add-int v6, v6, v24

    add-int/lit8 v9, v7, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v7

    add-int v6, v6, v24

    add-int/lit8 v7, v9, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v9

    add-int v6, v6, v24

    add-int/lit8 v9, v7, 0x1

    shr-int/lit8 v17, v6, 0xa

    aget v17, v5, v17

    aput v17, v11, v7

    add-int v6, v6, v24

    add-int/lit8 v17, v9, 0x1

    shr-int/lit8 v7, v6, 0xa

    aget v7, v5, v7

    aput v7, v11, v9

    add-int v6, v6, v24

    add-int/lit8 v7, v17, 0x1

    shr-int/lit8 v9, v6, 0xa

    aget v9, v5, v9

    aput v9, v11, v17

    add-int v6, v6, v24

    add-int/lit8 v4, v4, -0x8

    goto :goto_8

    :cond_14
    add-int v4, v16, v25

    move v6, v7

    move/from16 v16, v4

    move v4, v15

    goto :goto_7

    :cond_15
    move/from16 v20, v4

    move v4, v12

    :goto_9
    add-int/lit8 v19, v4, -0x1

    if-ltz v19, :cond_17

    shr-int/lit8 v4, v20, 0xa

    mul-int/2addr v4, v8

    shl-int/lit8 v4, v4, 0xa

    const/4 v4, 0x0

    shr-int/lit8 v7, v20, 0x2

    move/from16 v16, v4

    move/from16 v17, v6

    move v4, v13

    :goto_a
    add-int/lit8 v15, v4, -0x1

    if-ltz v15, :cond_16

    add-int/lit8 v18, v17, 0x1

    shr-int/lit8 v6, v16, 0x2

    move-object/from16 v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->bilinearFilter([IIIII)I

    move-result v4

    aput v4, v11, v17

    add-int v4, v16, v24

    move/from16 v16, v4

    move/from16 v17, v18

    move v4, v15

    goto :goto_a

    :cond_16
    add-int v4, v20, v25

    move/from16 v6, v17

    move/from16 v20, v4

    move/from16 v4, v19

    goto :goto_9

    :cond_17
    mul-int v4, v14, v22

    shr-int/lit8 v4, v4, 0xa

    mul-int v5, p3, v23

    shr-int/lit8 p3, v5, 0xa

    move-object v5, v11

    move v7, v12

    move v6, v13

    move v11, v4

    goto/16 :goto_5

    :cond_18
    const/4 v4, 0x3

    aget-object v9, v10, v4

    goto/16 :goto_6

    :cond_19
    move-object v9, v5

    goto/16 :goto_6

    :cond_1a
    move v7, v9

    goto/16 :goto_8

    :cond_1b
    move v7, v9

    move v6, v8

    move v11, v14

    goto/16 :goto_5

    :cond_1c
    move/from16 v21, v4

    goto/16 :goto_3

    :cond_1d
    move/from16 v14, p2

    goto/16 :goto_0
.end method

.method public drawLine(IIII)V
    .locals 18

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v4

    const/16 v5, 0x400

    if-ne v1, v5, :cond_0

    const/16 v5, 0x400

    if-eq v2, v5, :cond_1

    :cond_0
    mul-int v5, p1, v1

    shr-int/lit8 p1, v5, 0xa

    mul-int v1, v1, p3

    shr-int/lit8 p3, v1, 0xa

    mul-int v1, p2, v2

    shr-int/lit8 p2, v1, 0xa

    mul-int v1, p4, v2

    shr-int/lit8 p4, v1, 0xa

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v6

    mul-int v1, p1, v5

    mul-int v2, p2, v6

    sub-int/2addr v1, v2

    shr-int/lit8 v2, v1, 0xf

    mul-int v1, p2, v5

    mul-int v7, p1, v6

    add-int/2addr v1, v7

    shr-int/lit8 p2, v1, 0xf

    mul-int v1, p3, v5

    mul-int v7, p4, v6

    sub-int/2addr v1, v7

    shr-int/lit8 v1, v1, 0xf

    mul-int v5, v5, p4

    mul-int v6, v6, p3

    add-int/2addr v5, v6

    shr-int/lit8 p4, v5, 0xf

    move/from16 p3, v1

    move/from16 p1, v2

    :cond_2
    add-int v8, p1, v3

    add-int v7, p3, v3

    add-int v3, p2, v4

    add-int v4, v4, p4

    const/4 v1, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v1

    if-nez v1, :cond_4

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v1, v8, v3, v7, v4}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    :cond_3
    return-void

    :cond_4
    const/4 v1, 0x0

    const/4 v9, 0x0

    sub-int v2, v7, v8

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/lit8 v5, v2, 0x3

    sub-int v2, v4, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/lit8 v6, v2, 0x3

    mul-int v2, v5, v6

    const/4 v10, 0x3

    const/4 v11, 0x1

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v2, v11, v12}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    const/4 v10, 0x3

    aget-object v2, v2, v10

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColor()I

    move-result v11

    ushr-int/lit8 v10, v11, 0x18

    const/16 v12, 0xff

    if-ne v10, v12, :cond_12

    const/16 v10, 0x100

    move v12, v10

    :goto_0
    const v10, 0xffffff

    and-int v13, v11, v10

    if-lt v5, v6, :cond_7

    add-int/lit8 v5, v5, -0x1

    if-ge v7, v8, :cond_11

    move v11, v4

    move v10, v7

    move/from16 v17, v3

    move v3, v7

    move v7, v4

    move/from16 v4, v17

    :goto_1
    const/4 v1, 0x0

    sub-int v14, v8, v10

    if-eqz v14, :cond_10

    sub-int v1, v4, v7

    shl-int/lit8 v1, v1, 0x10

    div-int/2addr v1, v14

    move v10, v1

    :goto_2
    const/4 v4, 0x0

    if-gez v10, :cond_f

    add-int/lit8 v1, v6, -0x2

    move v8, v1

    :goto_3
    shl-int/lit8 v1, v8, 0x10

    const v7, 0xffff

    if-gt v10, v7, :cond_e

    add-int/2addr v1, v10

    move v7, v1

    :goto_4
    move v1, v7

    :goto_5
    if-gt v4, v14, :cond_6

    shr-int/lit8 v9, v1, 0x10

    mul-int/2addr v9, v5

    add-int/2addr v9, v4

    const v15, 0xffff

    and-int/2addr v15, v1

    const v16, 0xffff

    sub-int v16, v16, v15

    mul-int v16, v16, v12

    shr-int/lit8 v16, v16, 0x10

    shl-int/lit8 v16, v16, 0x18

    or-int v16, v16, v13

    aput v16, v2, v9

    if-eqz v15, :cond_5

    mul-int/2addr v15, v12

    shr-int/lit8 v15, v15, 0x10

    shl-int/lit8 v15, v15, 0x18

    add-int/2addr v9, v5

    or-int/2addr v15, v13

    aput v15, v2, v9

    :cond_5
    add-int/2addr v1, v10

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_6
    sub-int v4, v11, v8

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    const/4 v1, 0x0

    :goto_6
    if-gt v1, v14, :cond_3

    shr-int/lit8 v3, v7, 0x10

    mul-int/2addr v3, v5

    add-int/2addr v3, v1

    const/4 v4, 0x0

    aput v4, v2, v3

    add-int/2addr v3, v5

    const/4 v4, 0x0

    aput v4, v2, v3

    add-int/2addr v7, v10

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v6, v6, -0x1

    if-ge v4, v3, :cond_d

    move v10, v7

    move v9, v4

    move v11, v7

    move v7, v3

    :goto_7
    const/4 v3, 0x0

    sub-int v14, v7, v9

    if-eqz v14, :cond_c

    sub-int v3, v8, v11

    shl-int/lit8 v3, v3, 0x10

    div-int/2addr v3, v14

    move v9, v3

    :goto_8
    const/4 v3, 0x0

    if-gez v9, :cond_b

    add-int/lit8 v1, v5, -0x2

    move v8, v1

    :goto_9
    shl-int/lit8 v1, v8, 0x10

    const v7, 0xffff

    if-gt v9, v7, :cond_a

    add-int/2addr v1, v9

    move v7, v1

    :goto_a
    mul-int v11, v14, v5

    move v1, v3

    move v3, v7

    :goto_b
    if-gt v1, v11, :cond_9

    shr-int/lit8 v14, v3, 0x10

    add-int/2addr v14, v1

    const v15, 0xffff

    and-int/2addr v15, v3

    const v16, 0xffff

    sub-int v16, v16, v15

    mul-int v16, v16, v12

    shr-int/lit8 v16, v16, 0x10

    shl-int/lit8 v16, v16, 0x18

    or-int v16, v16, v13

    aput v16, v2, v14

    if-eqz v15, :cond_8

    mul-int/2addr v15, v12

    shr-int/lit8 v15, v15, 0x10

    shl-int/lit8 v15, v15, 0x18

    add-int/lit8 v14, v14, 0x1

    or-int/2addr v15, v13

    aput v15, v2, v14

    :cond_8
    add-int/2addr v3, v9

    add-int/2addr v1, v5

    goto :goto_b

    :cond_9
    sub-int v3, v10, v8

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    const/4 v1, 0x0

    :goto_c
    if-gt v1, v11, :cond_3

    shr-int/lit8 v3, v7, 0x10

    add-int/2addr v3, v1

    const/4 v4, 0x0

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x0

    aput v4, v2, v3

    add-int/2addr v7, v9

    add-int/2addr v1, v5

    goto :goto_c

    :cond_a
    move v7, v1

    goto :goto_a

    :cond_b
    move v8, v1

    goto :goto_9

    :cond_c
    move v9, v3

    goto :goto_8

    :cond_d
    move v10, v8

    move v9, v3

    move v11, v8

    move v8, v7

    move v7, v4

    move v4, v3

    goto :goto_7

    :cond_e
    move v7, v1

    goto/16 :goto_4

    :cond_f
    move v8, v9

    goto/16 :goto_3

    :cond_10
    move v10, v1

    goto/16 :goto_2

    :cond_11
    move v11, v3

    move v10, v8

    move/from16 v17, v7

    move v7, v3

    move v3, v8

    move/from16 v8, v17

    goto/16 :goto_1

    :cond_12
    move v12, v10

    goto/16 :goto_0
.end method

.method public drawRect(IIII)V
    .locals 5

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v1

    mul-int v2, p1, v0

    shr-int/lit8 v2, v2, 0xa

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v3

    add-int/2addr v2, v3

    mul-int v3, p2, v1

    shr-int/lit8 v3, v3, 0xa

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v4

    add-int/2addr v3, v4

    mul-int/2addr v0, p3

    shr-int/lit8 v0, v0, 0xa

    mul-int/2addr v1, p4

    shr-int/lit8 v1, v1, 0xa

    iget-object v4, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4, v2, v3, v0, v1}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    return-void
.end method

.method public fillBezier([III)V
    .locals 24

    const/4 v15, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    move/from16 v20, v2

    :goto_0
    const/4 v2, 0x2

    move/from16 v0, v20

    if-ge v0, v2, :cond_7

    const/4 v2, 0x1

    move/from16 v0, v20

    if-ne v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    array-length v2, v2

    mul-int/lit8 v3, v15, 0x2

    if-ge v2, v3, :cond_1

    :cond_0
    mul-int/lit8 v2, v15, 0x2

    new-array v2, v2, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    :cond_1
    const/4 v2, 0x0

    move/from16 v19, v2

    move/from16 v14, p2

    :goto_1
    move/from16 v0, v19

    move/from16 v1, p3

    if-ge v0, v1, :cond_6

    aget v3, p1, v14

    add-int/lit8 v2, v14, 0x1

    aget v9, p1, v2

    add-int/lit8 v2, v14, 0x4

    aget v4, p1, v2

    add-int/lit8 v2, v14, 0x5

    aget v10, p1, v2

    add-int/lit8 v14, v14, 0x6

    add-int/lit8 v2, p3, -0x1

    move/from16 v0, v19

    if-ne v0, v2, :cond_9

    move/from16 v2, p2

    :goto_2
    add-int/lit8 v5, v2, 0x2

    aget v5, p1, v5

    add-int/lit8 v6, v2, 0x3

    aget v11, p1, v6

    aget v6, p1, v2

    add-int/lit8 v2, v2, 0x1

    aget v12, p1, v2

    if-ne v3, v4, :cond_3

    if-ne v9, v10, :cond_3

    if-ne v5, v6, :cond_3

    if-ne v11, v12, :cond_3

    if-nez v20, :cond_2

    add-int/lit8 v2, v15, 0x1

    move v3, v2

    move v2, v7

    :goto_3
    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v4

    move v7, v2

    move v15, v3

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    add-int/lit8 v4, v7, 0x1

    int-to-short v3, v3

    aput v3, v2, v7

    sget-object v3, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    add-int/lit8 v2, v4, 0x1

    int-to-short v5, v9

    aput v5, v3, v4

    move v3, v15

    goto :goto_3

    :cond_3
    sub-int v2, v3, v4

    sub-int v8, v9, v10

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v8}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRange(II)I

    move-result v2

    sub-int v8, v4, v5

    sub-int v13, v10, v11

    move-object/from16 v0, p0

    invoke-direct {v0, v8, v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRange(II)I

    move-result v8

    add-int/2addr v2, v8

    sub-int v8, v5, v6

    sub-int v13, v11, v12

    move-object/from16 v0, p0

    invoke-direct {v0, v8, v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRange(II)I

    move-result v8

    add-int/2addr v2, v8

    const/16 v8, 0x8

    if-le v2, v8, :cond_4

    div-int/lit8 v2, v2, 0x8

    move/from16 v18, v2

    :goto_4
    if-nez v20, :cond_5

    add-int v2, v15, v18

    move v3, v2

    move v2, v7

    goto :goto_3

    :cond_4
    const/4 v2, 0x1

    move/from16 v18, v2

    goto :goto_4

    :cond_5
    const v2, 0x8000

    div-int v21, v2, v18

    const/4 v8, 0x0

    const/4 v2, 0x0

    move/from16 v16, v2

    move/from16 v23, v8

    move v8, v7

    move/from16 v7, v23

    :goto_5
    move/from16 v0, v16

    move/from16 v1, v18

    if-ge v0, v1, :cond_8

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    add-int/lit8 v22, v8, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->bezierPoint(IIIII)I

    move-result v2

    int-to-short v2, v2

    aput v2, v13, v8

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    add-int/lit8 v17, v22, 0x1

    move-object/from16 v8, p0

    move v13, v7

    invoke-direct/range {v8 .. v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->bezierPoint(IIIII)I

    move-result v8

    int-to-short v8, v8

    aput v8, v2, v22

    add-int v7, v7, v21

    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    move/from16 v8, v17

    goto :goto_5

    :cond_6
    add-int/lit8 v2, v20, 0x1

    move/from16 v20, v2

    goto/16 :goto_0

    :cond_7
    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smBezierPolygon:[I

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3, v15}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->fillPolygon([III)V

    return-void

    :cond_8
    move v2, v8

    move v3, v15

    goto/16 :goto_3

    :cond_9
    move v2, v14

    goto/16 :goto_2
.end method

.method public fillEllipse(IIII)V
    .locals 24

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v3

    mul-int v3, v3, p3

    shr-int/lit8 v6, v3, 0xa

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v3

    mul-int v3, v3, p4

    shr-int/lit8 v7, v3, 0xa

    if-lez v6, :cond_0

    if-gtz v7, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v3

    mul-int v3, v3, p1

    shr-int/lit8 v4, v3, 0xa

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v3

    mul-int v3, v3, p2

    shr-int/lit8 v3, v3, 0xa

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v5

    if-eqz v5, :cond_2

    shr-int/lit8 v5, v6, 0x1

    shr-int/lit8 v8, v7, 0x1

    add-int/2addr v4, v5

    add-int/2addr v3, v8

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v9

    invoke-static {v9}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v10

    invoke-static {v10}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v10

    mul-int v11, v4, v9

    mul-int v12, v3, v10

    sub-int/2addr v11, v12

    shr-int/lit8 v11, v11, 0xf

    mul-int/2addr v3, v9

    mul-int/2addr v4, v10

    add-int/2addr v3, v4

    shr-int/lit8 v3, v3, 0xf

    sub-int v4, v11, v5

    sub-int/2addr v3, v8

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v5

    add-int/2addr v5, v3

    invoke-direct/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->renderPrimitiveWithAPI()Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    const/4 v8, 0x0

    const/16 v9, 0x168

    invoke-virtual/range {v3 .. v9}, Ljavax/microedition/lcdui/Graphics;->fillArc(IIIIII)V

    goto :goto_0

    :cond_3
    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v20

    shr-int/lit8 v9, v6, 0x1

    const/high16 v8, 0x10000

    shl-int/lit8 v3, v7, 0x10

    div-int/2addr v3, v6

    if-le v7, v6, :cond_16

    shr-int/lit8 v9, v7, 0x1

    shl-int/lit8 v3, v6, 0x10

    div-int v8, v3, v7

    const/high16 v3, 0x10000

    move v10, v9

    :goto_1
    add-int/lit8 v11, v7, 0x1

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    if-eqz v9, :cond_4

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    array-length v9, v9

    if-le v11, v9, :cond_5

    :cond_4
    mul-int/lit8 v9, v11, 0xc

    div-int/lit8 v9, v9, 0xa

    new-array v9, v9, [I

    sput-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    :cond_5
    const/4 v9, 0x0

    :goto_2
    if-ge v9, v11, :cond_6

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    const/4 v13, -0x1

    aput v13, v12, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_6
    if-eqz v20, :cond_7

    mul-int v9, v6, v7

    const/4 v11, 0x0

    const/4 v12, 0x1

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v9, v12, v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    :cond_7
    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    const/4 v11, 0x0

    aget-object v9, v9, v11

    if-eqz v20, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColor()I

    move-result v11

    const/high16 v12, -0x1000000

    or-int/2addr v11, v12

    :goto_3
    rsub-int/lit8 v15, v10, 0x1

    const/4 v14, 0x1

    neg-int v12, v10

    shl-int/lit8 v13, v12, 0x1

    const/4 v12, 0x0

    move/from16 v16, v14

    move v14, v15

    move v15, v12

    move v12, v10

    :goto_4
    if-ge v15, v12, :cond_a

    if-ltz v14, :cond_8

    add-int/lit8 v12, v12, -0x1

    add-int/lit8 v13, v13, 0x2

    add-int/2addr v14, v13

    :cond_8
    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v16, v16, 0x2

    add-int v14, v14, v16

    sget-object v17, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    sub-int v18, v10, v12

    mul-int v18, v18, v3

    shr-int/lit8 v18, v18, 0x10

    aput v15, v17, v18

    sget-object v17, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    add-int v18, v10, v12

    mul-int v18, v18, v3

    shr-int/lit8 v18, v18, 0x10

    aput v15, v17, v18

    sget-object v17, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    sub-int v18, v10, v15

    mul-int v18, v18, v3

    shr-int/lit8 v18, v18, 0x10

    aput v12, v17, v18

    sget-object v17, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    add-int v18, v10, v15

    mul-int v18, v18, v3

    shr-int/lit8 v18, v18, 0x10

    aput v12, v17, v18

    goto :goto_4

    :cond_9
    const/4 v11, 0x0

    goto :goto_3

    :cond_a
    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    mul-int/2addr v3, v10

    shr-int/lit8 v3, v3, 0x10

    aput v10, v12, v3

    and-int/lit8 v21, v6, 0x1

    const/high16 v17, -0x80000000

    const/4 v15, 0x0

    const/4 v13, 0x0

    const/4 v3, 0x0

    const/16 v16, 0x0

    :goto_5
    move/from16 v0, v16

    if-ge v0, v7, :cond_14

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEllipseX:[I

    aget v12, v12, v16

    const/4 v14, -0x1

    if-eq v12, v14, :cond_13

    sub-int v14, v10, v12

    mul-int/2addr v14, v8

    shr-int/lit8 v14, v14, 0x10

    add-int/2addr v12, v10

    mul-int/2addr v12, v8

    shr-int/lit8 v12, v12, 0x10

    add-int v12, v12, v21

    if-eqz v20, :cond_12

    const/16 v18, 0x0

    move/from16 v23, v18

    move/from16 v18, v3

    move/from16 v3, v23

    :goto_6
    if-ge v3, v14, :cond_b

    add-int/lit8 v19, v18, 0x1

    const/16 v22, 0x0

    aput v22, v9, v18

    add-int/lit8 v3, v3, 0x1

    move/from16 v18, v19

    goto :goto_6

    :cond_b
    :goto_7
    if-ge v3, v12, :cond_15

    add-int/lit8 v19, v18, 0x1

    aput v11, v9, v18

    add-int/lit8 v3, v3, 0x1

    move/from16 v18, v19

    goto :goto_7

    :goto_8
    move/from16 v0, v18

    if-ge v0, v6, :cond_c

    add-int/lit8 v19, v3, 0x1

    const/16 v22, 0x0

    aput v22, v9, v3

    add-int/lit8 v3, v18, 0x1

    move/from16 v18, v3

    move/from16 v3, v19

    goto :goto_8

    :cond_c
    const/high16 v18, -0x80000000

    move/from16 v0, v17

    move/from16 v1, v18

    if-eq v0, v1, :cond_e

    sub-int v17, v14, v15

    if-gez v17, :cond_10

    add-int/lit8 v15, v16, -0x1

    mul-int/2addr v15, v6

    add-int/2addr v15, v14

    move/from16 v0, v17

    neg-int v0, v0

    move/from16 v17, v0

    const/16 v18, 0x1

    move/from16 v0, v17

    move/from16 v1, v18

    invoke-static {v9, v15, v0, v11, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    :cond_d
    :goto_9
    sub-int v15, v12, v13

    if-gez v15, :cond_11

    mul-int v13, v16, v6

    add-int/2addr v13, v12

    neg-int v15, v15

    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-static {v9, v13, v15, v11, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    :cond_e
    :goto_a
    move v13, v14

    move/from16 v14, v16

    :goto_b
    move v15, v13

    move/from16 v17, v14

    move v13, v12

    :cond_f
    add-int/lit8 v16, v16, 0x1

    goto :goto_5

    :cond_10
    if-lez v17, :cond_d

    mul-int v18, v16, v6

    add-int v15, v15, v18

    const/16 v18, 0x1

    move/from16 v0, v17

    move/from16 v1, v18

    invoke-static {v9, v15, v0, v11, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    goto :goto_9

    :cond_11
    if-lez v15, :cond_e

    add-int/lit8 v17, v16, -0x1

    mul-int v17, v17, v6

    add-int v13, v13, v17

    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-static {v9, v13, v15, v11, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    goto :goto_a

    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    move-object/from16 v18, v0

    add-int v19, v4, v14

    add-int v22, v5, v16

    sub-int/2addr v12, v14

    const/4 v14, 0x1

    move-object/from16 v0, v18

    move/from16 v1, v19

    move/from16 v2, v22

    invoke-virtual {v0, v1, v2, v12, v14}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    move v12, v13

    move/from16 v14, v17

    move v13, v15

    goto :goto_b

    :cond_13
    if-eqz v20, :cond_f

    move v12, v6

    :goto_c
    add-int/lit8 v12, v12, -0x1

    if-ltz v12, :cond_f

    add-int/lit8 v14, v3, 0x1

    const/16 v18, 0x0

    aput v18, v9, v3

    move v3, v14

    goto :goto_c

    :cond_14
    if-eqz v20, :cond_0

    move-object/from16 v8, p0

    move v10, v4

    move v11, v5

    move v12, v6

    move v13, v7

    invoke-direct/range {v8 .. v13}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    goto/16 :goto_0

    :cond_15
    move/from16 v23, v3

    move/from16 v3, v18

    move/from16 v18, v23

    goto/16 :goto_8

    :cond_16
    move v10, v9

    goto/16 :goto_1
.end method

.method public fillPolygon([III)V
    .locals 26

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    if-eqz v2, :cond_0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    array-length v2, v2

    move/from16 v0, p3

    if-ge v2, v0, :cond_1

    :cond_0
    move/from16 v0, p3

    new-array v2, v0, [I

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v7

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v8

    const/4 v2, 0x0

    :goto_0
    move/from16 v0, p3

    if-ge v2, v0, :cond_2

    add-int/lit8 v9, p2, 0x1

    aget v10, p1, p2

    mul-int/2addr v10, v3

    shr-int/lit8 v10, v10, 0xa

    add-int/lit8 p2, v9, 0x1

    aget v9, p1, v9

    mul-int/2addr v9, v4

    shr-int/lit8 v9, v9, 0xa

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    mul-int v12, v10, v8

    mul-int v13, v9, v7

    sub-int/2addr v12, v13

    shr-int/lit8 v12, v12, 0xf

    add-int/2addr v12, v5

    aput v12, v11, v2

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    mul-int/2addr v9, v8

    mul-int/2addr v10, v7

    add-int/2addr v9, v10

    shr-int/lit8 v9, v9, 0xf

    add-int/2addr v9, v6

    aput v9, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->renderPrimitiveWithAPI()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x3

    move/from16 v0, p3

    if-ne v0, v2, :cond_4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    const/4 v8, 0x2

    aget v7, v7, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    const/4 v9, 0x2

    aget v8, v8, v9

    invoke-virtual/range {v2 .. v8}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    :cond_3
    :goto_1
    return-void

    :cond_4
    const/4 v2, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->isFilterEnabled(I)Z

    move-result v19

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    if-eqz v2, :cond_5

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    array-length v2, v2

    move/from16 v0, p3

    if-le v0, v2, :cond_6

    :cond_5
    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    :cond_6
    if-eqz v19, :cond_8

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    if-eqz v2, :cond_7

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    array-length v2, v2

    move/from16 v0, p3

    if-le v0, v2, :cond_8

    :cond_7
    move/from16 v0, p3

    new-array v2, v0, [I

    sput-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    :cond_8
    const v4, 0x7fffffff

    const v5, 0x7fffffff

    const/high16 v9, -0x80000000

    const/high16 v8, -0x80000000

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v19, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColor()I

    move-result v2

    const/high16 v3, -0x1000000

    or-int/2addr v2, v3

    move/from16 v18, v2

    :goto_2
    const/4 v3, 0x0

    if-eqz v19, :cond_d

    const/4 v2, 0x0

    move v7, v2

    move v6, v9

    move v3, v4

    move v4, v5

    move v5, v8

    :goto_3
    move/from16 v0, p3

    if-ge v7, v0, :cond_c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    aget v2, v2, v7

    if-le v2, v6, :cond_9

    move v6, v2

    :cond_9
    if-ge v2, v3, :cond_32

    :goto_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    aget v3, v3, v7

    if-le v3, v5, :cond_a

    move v5, v3

    :cond_a
    if-ge v3, v4, :cond_31

    :goto_5
    add-int/lit8 v4, v7, 0x1

    move v7, v4

    move v4, v3

    move v3, v2

    goto :goto_3

    :cond_b
    const/4 v2, 0x0

    move/from16 v18, v2

    goto :goto_2

    :cond_c
    sub-int v2, v5, v4

    add-int/lit8 v7, v2, 0x1

    sub-int v2, v6, v3

    add-int/lit8 v6, v2, 0x1

    mul-int v2, v6, v7

    const/4 v5, 0x0

    const/4 v8, 0x1

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v2, v8, v9}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    const/4 v5, 0x0

    aget-object v2, v2, v5

    move v5, v4

    move v4, v3

    move-object v3, v2

    :cond_d
    const/4 v2, 0x0

    :goto_6
    move/from16 v0, p3

    if-ge v2, v0, :cond_f

    if-eqz v19, :cond_e

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    aget v9, v9, v2

    sub-int/2addr v9, v4

    shl-int/lit8 v9, v9, 0x10

    aput v9, v8, v2

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    aget v9, v9, v2

    sub-int/2addr v9, v5

    aput v9, v8, v2

    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_e
    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonX:[I

    aget v9, v9, v2

    shl-int/lit8 v9, v9, 0x10

    aput v9, v8, v2

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mPolygonY:[I

    aget v9, v9, v2

    aput v9, v8, v2

    goto :goto_7

    :cond_f
    const/4 v2, 0x0

    move v8, v2

    :goto_8
    move/from16 v0, p3

    if-ge v8, v0, :cond_11

    add-int/lit8 v2, v8, 0x1

    move/from16 v0, p3

    if-ne v2, v0, :cond_10

    const/4 v2, 0x0

    :cond_10
    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    aget v10, v10, v2

    aput v10, v9, v8

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v2, v10, v2

    aput v2, v9, v8

    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto :goto_8

    :cond_11
    const/16 v17, 0x0

    const/4 v2, 0x0

    move v10, v2

    :goto_9
    move/from16 v0, p3

    if-ge v10, v0, :cond_17

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    aget v2, v2, v10

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    aget v8, v8, v10

    sub-int/2addr v2, v8

    if-eqz v2, :cond_13

    if-gez v2, :cond_12

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    aget v8, v8, v10

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    sget-object v11, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    aget v11, v11, v10

    aput v11, v9, v10

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    aput v8, v9, v10

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v8, v8, v10

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    sget-object v11, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v11, v11, v10

    aput v11, v9, v10

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aput v8, v9, v10

    neg-int v2, v2

    :cond_12
    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v9, v8, v10

    sget-object v11, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v11, v11, v10

    sub-int/2addr v9, v11

    aput v9, v8, v10

    sget-object v8, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v9, v8, v10

    div-int v2, v9, v2

    aput v2, v8, v10

    :cond_13
    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    aget v11, v2, v10

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    aget v12, v2, v10

    const/4 v8, 0x0

    const/4 v2, 0x0

    move v9, v2

    move v2, v8

    move/from16 v8, v17

    :cond_14
    :goto_a
    add-int/lit8 v8, v8, -0x1

    if-ltz v8, :cond_16

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v13, v13, v8

    if-ne v13, v11, :cond_15

    const/4 v2, 0x1

    :cond_15
    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v13, v13, v8

    if-ne v13, v12, :cond_14

    const/4 v9, 0x1

    goto :goto_a

    :cond_16
    if-nez v2, :cond_30

    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    add-int/lit8 v8, v17, 0x1

    aput v11, v2, v17

    :goto_b
    if-nez v9, :cond_2f

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    add-int/lit8 v2, v8, 0x1

    aput v12, v9, v8

    :goto_c
    add-int/lit8 v8, v10, 0x1

    move v10, v8

    move/from16 v17, v2

    goto :goto_9

    :cond_17
    const/4 v2, 0x0

    move v8, v2

    :goto_d
    move/from16 v0, v17

    if-ge v8, v0, :cond_1a

    add-int/lit8 v2, v8, 0x1

    :goto_e
    move/from16 v0, v17

    if-ge v2, v0, :cond_19

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v9, v9, v8

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v10, v10, v2

    if-le v9, v10, :cond_18

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v9, v9, v8

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    sget-object v11, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aget v11, v11, v2

    aput v11, v10, v8

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    aput v9, v10, v2

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_19
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto :goto_d

    :cond_1a
    sget-object v2, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    const/4 v8, 0x0

    aget v9, v2, v8

    const/4 v8, 0x1

    const/4 v2, -0x1

    move v10, v9

    :goto_f
    const/4 v11, 0x0

    move/from16 v9, p3

    :cond_1b
    :goto_10
    add-int/lit8 v9, v9, -0x1

    if-ltz v9, :cond_1c

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartY:[I

    aget v12, v12, v9

    if-gt v12, v10, :cond_1b

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeEndY:[I

    aget v12, v12, v9

    if-le v12, v10, :cond_1b

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    add-int/lit8 v12, v11, 0x1

    aput v9, v13, v11

    move v11, v12

    goto :goto_10

    :cond_1c
    if-eqz v19, :cond_1e

    if-eq v11, v2, :cond_1e

    move v2, v11

    :goto_11
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_1d

    sget-object v9, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    const v12, 0x7fffffff

    aput v12, v9, v2

    goto :goto_11

    :cond_1d
    move v2, v11

    :cond_1e
    const/4 v9, 0x0

    move v12, v9

    :goto_12
    if-ge v12, v11, :cond_22

    add-int/lit8 v9, v12, 0x1

    :goto_13
    if-ge v9, v11, :cond_21

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    aget v13, v13, v12

    sget-object v14, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v14, v14, v13

    sget-object v15, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    aget v15, v15, v9

    sget-object v16, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v16, v16, v15

    move/from16 v0, v16

    if-gt v14, v0, :cond_1f

    move/from16 v0, v16

    if-ne v14, v0, :cond_20

    sget-object v14, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v14, v14, v13

    sget-object v16, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v16, v16, v15

    move/from16 v0, v16

    if-le v14, v0, :cond_20

    :cond_1f
    sget-object v14, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    aput v13, v14, v9

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    aput v15, v13, v12

    :cond_20
    add-int/lit8 v9, v9, 0x1

    goto :goto_13

    :cond_21
    add-int/lit8 v9, v12, 0x1

    move v12, v9

    goto :goto_12

    :cond_22
    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smStopPoint:[I

    add-int/lit8 v9, v8, 0x1

    aget v8, v12, v8

    move/from16 v0, v17

    if-ne v9, v0, :cond_2e

    add-int/lit8 v8, v8, 0x1

    move/from16 v16, v8

    move v8, v10

    :goto_14
    move/from16 v0, v16

    if-ge v8, v0, :cond_2b

    const/high16 v12, -0x80000000

    if-eqz v19, :cond_23

    mul-int v10, v8, v6

    add-int v14, v10, v6

    :goto_15
    if-ge v10, v14, :cond_23

    add-int/lit8 v13, v10, 0x1

    const/4 v15, 0x0

    aput v15, v3, v10

    move v10, v13

    goto :goto_15

    :cond_23
    const/4 v10, 0x0

    move/from16 v25, v10

    move v10, v12

    move/from16 v12, v25

    :goto_16
    if-ge v12, v11, :cond_2a

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    add-int/lit8 v15, v12, 0x1

    aget v20, v13, v12

    sget-object v12, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v12, v12, v20

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smPolygonEdge:[I

    add-int/lit8 v14, v15, 0x1

    aget v21, v13, v15

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v13, v13, v21

    shr-int/lit8 v15, v12, 0x10

    const v22, 0xffff

    and-int v12, v12, v22

    shr-int/lit8 v12, v12, 0xf

    add-int/2addr v12, v15

    shr-int/lit8 v15, v13, 0x10

    const v22, 0xffff

    and-int v13, v13, v22

    shr-int/lit8 v13, v13, 0xf

    add-int/2addr v13, v15

    add-int/lit8 v15, v13, 0x1

    if-ge v12, v10, :cond_2d

    move v13, v10

    :goto_17
    if-eqz v19, :cond_29

    add-int/lit8 v22, v14, -0x2

    add-int/lit8 v23, v14, -0x1

    sub-int v12, v15, v13

    mul-int v10, v8, v6

    add-int/2addr v10, v13

    add-int v24, v10, v12

    :goto_18
    move/from16 v0, v24

    if-ge v10, v0, :cond_24

    add-int/lit8 v12, v10, 0x1

    aput v18, v3, v10

    move v10, v12

    goto :goto_18

    :cond_24
    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v10, v10, v22

    const v12, 0x7fffffff

    if-eq v10, v12, :cond_25

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v10, v10, v22

    sub-int v10, v13, v10

    if-gez v10, :cond_27

    add-int/lit8 v12, v8, -0x1

    mul-int/2addr v12, v6

    add-int/2addr v12, v13

    neg-int v10, v10

    const/16 v24, 0x1

    move/from16 v0, v18

    move/from16 v1, v24

    invoke-static {v3, v12, v10, v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    :cond_25
    :goto_19
    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v10, v10, v23

    const v12, 0x7fffffff

    if-eq v10, v12, :cond_26

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v10, v10, v23

    sub-int v10, v15, v10

    if-gez v10, :cond_28

    mul-int v12, v8, v6

    add-int/2addr v12, v15

    neg-int v10, v10

    const/16 v24, 0x0

    move/from16 v0, v18

    move/from16 v1, v24

    invoke-static {v3, v12, v10, v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    :cond_26
    :goto_1a
    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aput v13, v10, v22

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aput v15, v10, v23

    :goto_1b
    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v12, v10, v20

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v13, v13, v20

    add-int/2addr v12, v13

    aput v12, v10, v20

    sget-object v10, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeStartX:[I

    aget v12, v10, v21

    sget-object v13, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeDeltaX:[I

    aget v13, v13, v21

    add-int/2addr v12, v13

    aput v12, v10, v21

    move v12, v14

    move v10, v15

    goto/16 :goto_16

    :cond_27
    if-lez v10, :cond_25

    mul-int v12, v8, v6

    sget-object v24, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v24, v24, v22

    add-int v12, v12, v24

    const/16 v24, 0x1

    move/from16 v0, v18

    move/from16 v1, v24

    invoke-static {v3, v12, v10, v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    goto :goto_19

    :cond_28
    if-lez v10, :cond_26

    add-int/lit8 v12, v8, -0x1

    mul-int/2addr v12, v6

    sget-object v24, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smEdgeLastX:[I

    aget v24, v24, v23

    add-int v12, v12, v24

    const/16 v24, 0x0

    move/from16 v0, v18

    move/from16 v1, v24

    invoke-static {v3, v12, v10, v0, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawAlphaHLine([IIIIZ)V

    goto :goto_1a

    :cond_29
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    sub-int v12, v15, v13

    const/16 v22, 0x1

    move/from16 v0, v22

    invoke-virtual {v10, v13, v8, v12, v0}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    goto :goto_1b

    :cond_2a
    add-int/lit8 v10, v8, 0x1

    move v8, v10

    goto/16 :goto_14

    :cond_2b
    move/from16 v0, v17

    if-lt v9, v0, :cond_2c

    if-eqz v19, :cond_3

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    goto/16 :goto_1

    :cond_2c
    move v10, v8

    move v8, v9

    goto/16 :goto_f

    :cond_2d
    move v13, v12

    goto/16 :goto_17

    :cond_2e
    move/from16 v16, v8

    move v8, v10

    goto/16 :goto_14

    :cond_2f
    move v2, v8

    goto/16 :goto_c

    :cond_30
    move/from16 v8, v17

    goto/16 :goto_b

    :cond_31
    move v3, v4

    goto/16 :goto_5

    :cond_32
    move v2, v3

    goto/16 :goto_4
.end method

.method public fillRect(IIII)V
    .locals 9

    const/4 v4, 0x5

    const/4 v3, 0x4

    const/4 v2, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColor()I

    move-result v6

    ushr-int/lit8 v0, v6, 0x18

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation()I

    move-result v1

    if-eqz v1, :cond_1

    const/16 v0, 0x8

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    invoke-direct {p0, v7, v0, v7, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    aget-object v0, v0, v7

    aput p1, v0, v7

    aput p2, v0, v8

    add-int v1, p1, p3

    add-int/lit8 v1, v1, -0x1

    aput v1, v0, v2

    const/4 v1, 0x3

    aput p2, v0, v1

    aget v1, v0, v2

    aput v1, v0, v3

    add-int v1, p2, p4

    add-int/lit8 v1, v1, -0x1

    aput v1, v0, v4

    const/4 v1, 0x6

    aput p1, v0, v1

    const/4 v1, 0x7

    aget v2, v0, v4

    aput v2, v0, v1

    invoke-virtual {p0, v0, v7, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->fillPolygon([III)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight()I

    move-result v5

    mul-int v2, p1, v1

    shr-int/lit8 v2, v2, 0xa

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotX()I

    move-result v3

    add-int/2addr v2, v3

    mul-int v3, p2, v5

    shr-int/lit8 v3, v3, 0xa

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getPivotY()I

    move-result v4

    add-int/2addr v3, v4

    mul-int/2addr v1, p3

    shr-int/lit8 v4, v1, 0xa

    mul-int v1, p4, v5

    shr-int/lit8 v5, v1, 0xa

    const/16 v1, 0xff

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, v2, v3, v4, v5}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    goto :goto_0

    :cond_2
    mul-int v0, v4, v5

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    invoke-direct {p0, v7, v0, v8, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    aget-object v1, v1, v7

    :goto_1
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_3

    aput v6, v1, v0

    goto :goto_1

    :cond_3
    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->drawBuffer([IIIII)V

    goto :goto_0
.end method

.method public fillTriangle(IIIIII)V
    .locals 4

    const/4 v3, 0x3

    const/4 v2, 0x0

    const/4 v0, 0x6

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    invoke-direct {p0, v2, v0, v2, v1}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->allocateBuffer(IIZ[[I)V

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempBuffer:[[I

    aget-object v0, v0, v2

    aput p1, v0, v2

    const/4 v1, 0x1

    aput p2, v0, v1

    const/4 v1, 0x2

    aput p3, v0, v1

    aput p4, v0, v3

    const/4 v1, 0x4

    aput p5, v0, v1

    const/4 v1, 0x5

    aput p6, v0, v1

    invoke-virtual {p0, v0, v2, v3}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->fillPolygon([III)V

    return-void
.end method

.method public getBlurHeight()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xb

    aget v0, v0, v1

    return v0
.end method

.method public getBlurWidth()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xa

    aget v0, v0, v1

    return v0
.end method

.method public getClipHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v0

    return v0
.end method

.method public getClipWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v0

    return v0
.end method

.method public getClipX()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v0

    return v0
.end method

.method public getClipY()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v0

    return v0
.end method

.method public getColor()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xc

    aget v0, v0, v1

    return v0
.end method

.method public getColorModification()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorModification([I)I

    move-result v0

    return v0
.end method

.method public getFilters()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getGraphicsContext()Ljavax/microedition/lcdui/Graphics;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    return-object v0
.end method

.method public getPivotX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x7

    aget v0, v0, v1

    return v0
.end method

.method public getPivotY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0x8

    aget v0, v0, v1

    return v0
.end method

.method public getRenderMode()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0x9

    aget v0, v0, v1

    return v0
.end method

.method public getRotation()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getRotation([I)I

    move-result v0

    return v0
.end method

.method public getScaleHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleHeight([I)I

    move-result v0

    return v0
.end method

.method public getScaleWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getScaleWidth([I)I

    move-result v0

    return v0
.end method

.method public isFilterEnabled(I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getFilters()I

    move-result v0

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFrameUpToDate(Lcom/dchoc/toolkit/DChocImage;)Z
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getEffectParams()[I

    move-result-object v2

    if-nez v2, :cond_0

    :goto_0
    return v0

    :cond_0
    const/16 v1, 0xd

    :cond_1
    :pswitch_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_2

    packed-switch v1, :pswitch_data_0

    iget-object v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v3, v3, v1

    aget v4, v2, v1

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public makeImageTransparent(Lcom/dchoc/toolkit/DChocImage;II)V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getColor()I

    move-result v1

    invoke-direct {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColorKey()I

    move-result v2

    invoke-virtual {v0, v2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    invoke-virtual {v0, v3, v3, p2, p3}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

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
    .locals 5

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    iget-object v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElementAt(I)V

    const/16 v1, 0xd

    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_0

    iget-object v3, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v4, v0, v1

    aput v4, v3, v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mUsableEffectStorage:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsStack:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsStack:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->removeElementAt(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTargetStack:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/toolkit/DChocImage;

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTargetStack:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->removeElementAt(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->getColor()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorARGB(I)V

    return-void
.end method

.method public pushParameters()V
    .locals 4

    const/16 v1, 0xd

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mUsableEffectStorage:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsStack:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTargetStack:Ljava/util/Vector;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectStack:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsStack:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTargetStack:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mUsableEffectStorage:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mUsableEffectStorage:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mUsableEffectStorage:Ljava/util/Vector;

    invoke-virtual {v2, v3}, Ljava/util/Vector;->removeElementAt(I)V

    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_2

    iget-object v2, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v2, v2, v1

    aput v2, v0, v1

    goto :goto_0

    :cond_1
    new-array v0, v1, [I

    goto :goto_0

    :cond_2
    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    return-void
.end method

.method public setBlur(II)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xa

    aput p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xb

    aput p2, v0, v1

    return-void
.end method

.method public setClip(IIII)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    return-void
.end method

.method public setColor(I)V
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorARGB(I)V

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

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorARGB(I)V

    return-void
.end method

.method public setColorARGB(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0xc

    aput p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    return-void
.end method

.method public setColorKey(I)V
    .locals 8

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v0, -0x1000000

    or-int/2addr v0, p1

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smColorKey:[I

    if-nez v1, :cond_0

    new-array v1, v3, [I

    sput-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smColorKey:[I

    invoke-static {v3, v3}, Ljavax/microedition/lcdui/Image;->createImage(II)Ljavax/microedition/lcdui/Image;

    move-result-object v1

    sput-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyImage:Ljavax/microedition/lcdui/Image;

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v1

    sput-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyGraphics:Ljavax/microedition/lcdui/Graphics;

    :cond_0
    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyGraphics:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyGraphics:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, v2, v2, v3, v3}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smTempColorKeyImage:Ljavax/microedition/lcdui/Image;

    sget-object v1, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->smColorKey:[I

    move v4, v2

    move v5, v2

    move v6, v3

    move v7, v3

    invoke-virtual/range {v0 .. v7}, Ljavax/microedition/lcdui/Image;->getRGB([IIIIIII)V

    return-void
.end method

.method public setColorModification(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x0

    aput p1, v0, v1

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

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setColorModification(I)V

    return-void
.end method

.method public setFiltering(IZ)V
    .locals 4

    const/4 v3, 0x1

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v1, v0, v3

    or-int/2addr v1, p1

    aput v1, v0, v3

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    aget v1, v0, v3

    xor-int/lit8 v2, p1, -0x1

    and-int/2addr v1, v2

    aput v1, v0, v3

    goto :goto_0
.end method

.method public setFilters(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x1

    aput p1, v0, v1

    return-void
.end method

.method public setGraphicsContext(Lcom/dchoc/toolkit/DChocImage;)V
    .locals 3

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V

    iput-object p1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getEffectParams()[I

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x5

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    :cond_0
    return-void
.end method

.method public setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mGraphicsContext:Ljavax/microedition/lcdui/Graphics;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mRenderTarget:Lcom/dchoc/toolkit/DChocImage;

    return-void
.end method

.method public setPivot(II)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x7

    aput p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0x8

    aput p2, v0, v1

    return-void
.end method

.method public setRenderMode(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/16 v1, 0x9

    aput p1, v0, v1

    return-void
.end method

.method public setRotation(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x2

    aput p1, v0, v1

    return-void
.end method

.method public setScale(II)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x3

    aput p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;->mEffectParam:[I

    const/4 v1, 0x4

    aput p2, v0, v1

    return-void
.end method
