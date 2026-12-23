.class public Ljavax/microedition/lcdui/Graphics;
.super Ljava/lang/Object;


# static fields
.field public static final BASELINE:I = 0x40

.field public static final BOTTOM:I = 0x20

.field public static final DOTTED:I = 0x1

.field public static final HCENTER:I = 0x1

.field public static final LEFT:I = 0x4

.field public static final RIGHT:I = 0x8

.field public static final SOLID:I = 0x0

.field public static final TOP:I = 0x10

.field public static final VCENTER:I = 0x2

.field private static instance:Ljavax/microedition/lcdui/Graphics;


# instance fields
.field private __p:Landroid/graphics/Paint;

.field private _p:Landroid/graphics/Paint;

.field private buffer:[I

.field private canvas:Landroid/graphics/Canvas;

.field private f:Ljavax/microedition/lcdui/Font;

.field private p:Landroid/graphics/Paint;

.field private pathObject:Landroid/graphics/Path;

.field private tmpRect:Landroid/graphics/Rect;

.field private tx:I

.field private ty:I


# direct methods
.method protected constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljavax/microedition/lcdui/Font;->getDefaultFont()Ljavax/microedition/lcdui/Font;

    move-result-object v0

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->f:Ljavax/microedition/lcdui/Font;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->f:Ljavax/microedition/lcdui/Font;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Graphics;->setFont(Ljavax/microedition/lcdui/Font;)V

    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->__p:Landroid/graphics/Paint;

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->__p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    return-void
.end method

.method protected constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    invoke-direct {p0}, Ljavax/microedition/lcdui/Graphics;-><init>()V

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    return-void
.end method

.method private getHAlign(I)Landroid/graphics/Paint$Align;
    .locals 1

    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_0
    return-object v0

    :cond_0
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_1

    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_1
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_2

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method protected static getInstance()Ljavax/microedition/lcdui/Graphics;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Graphics;->instance:Ljavax/microedition/lcdui/Graphics;

    if-nez v0, :cond_0

    new-instance v0, Ljavax/microedition/lcdui/Graphics;

    invoke-direct {v0}, Ljavax/microedition/lcdui/Graphics;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/Graphics;->instance:Ljavax/microedition/lcdui/Graphics;

    :cond_0
    sget-object v0, Ljavax/microedition/lcdui/Graphics;->instance:Ljavax/microedition/lcdui/Graphics;

    return-object v0
.end method

.method private getMatrix(I)Landroid/graphics/Matrix;
    .locals 2

    const/4 v0, 0x0

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    return-object v1

    :pswitch_1
    const/16 v0, 0x5a

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xb4

    goto :goto_0

    :pswitch_3
    const/16 v0, 0x10e

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method

.method private getVAdjustForString(I)I
    .locals 1

    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    :goto_0
    return v0

    :cond_0
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_1
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    and-int/lit8 v0, p1, 0x40

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method


# virtual methods
.method public clipRect(IIII)V
    .locals 3

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    add-int v1, p1, p3

    add-int v2, p2, p4

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    return-void
.end method

.method public copyArea(IIIIIII)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public drawArc(IIIIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/RectF;

    int-to-float v2, p1

    int-to-float v3, p2

    add-int v4, p1, p3

    int-to-float v4, v4

    add-int v5, p2, p4

    int-to-float v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v2, p5

    neg-int v3, p6

    int-to-float v3, v3

    const/4 v4, 0x0

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawChar(CIII)V
    .locals 7

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-direct {p0, p4}, Ljavax/microedition/lcdui/Graphics;->getHAlign(I)Landroid/graphics/Paint$Align;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-direct {p0, p4}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForString(I)I

    move-result v0

    add-int v5, p3, v0

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-array v1, v3, [C

    aput-char p1, v1, v2

    int-to-float v4, p2

    int-to-float v5, v5

    iget-object v6, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawChars([CIIIII)V
    .locals 7

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-direct {p0, p6}, Ljavax/microedition/lcdui/Graphics;->getHAlign(I)Landroid/graphics/Paint$Align;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-direct {p0, p6}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForString(I)I

    move-result v0

    add-int v1, p5, v0

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v4, p4

    int-to-float v5, v1

    iget-object v6, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawImage(Ljavax/microedition/lcdui/Image;III)V
    .locals 5

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v0

    invoke-virtual {p0, p4, v0}, Ljavax/microedition/lcdui/Graphics;->getHAdjustForImage(II)I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v1

    invoke-virtual {p0, p4, v1}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForImage(II)I

    move-result v1

    add-int/2addr v1, p3

    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getBmp()Landroid/graphics/Bitmap;

    move-result-object v3

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v4, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawLine(IIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v1, p1

    int-to-float v2, p2

    int-to-float v3, p3

    int-to-float v4, p4

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawRGB([IIIIIIIZ)V
    .locals 10

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v9, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Landroid/graphics/Canvas;->drawBitmap([IIIIIIIZLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawRect(IIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v1, p1

    int-to-float v2, p2

    add-int v3, p3, p1

    int-to-float v3, v3

    add-int v4, p4, p2

    int-to-float v4, v4

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V
    .locals 0

    invoke-virtual/range {p0 .. p9}, Ljavax/microedition/lcdui/Graphics;->drawRegionNormal(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    return-void
.end method

.method public drawRegionAlt(Ljavax/microedition/lcdui/Image;IIIIIIII)V
    .locals 10

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->buffer:[I

    if-nez v1, :cond_0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getWidth()I

    move-result v1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    new-array v1, v1, [I

    iput-object v1, p0, Ljavax/microedition/lcdui/Graphics;->buffer:[I

    :cond_0
    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->buffer:[I

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v4

    move-object v1, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-virtual/range {v1 .. v8}, Ljavax/microedition/lcdui/Image;->getRGB([IIIIIII)V

    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->buffer:[I

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v4

    move/from16 v0, p9

    invoke-virtual {p0, v0, p4}, Ljavax/microedition/lcdui/Graphics;->getHAdjustForImage(II)I

    move-result v1

    add-int v5, p7, v1

    move/from16 v0, p9

    invoke-virtual {p0, v0, p5}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForImage(II)I

    move-result v1

    add-int v6, p8, v1

    const/4 v9, 0x1

    move-object v1, p0

    move v7, p4

    move v8, p5

    invoke-virtual/range {v1 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    return-void
.end method

.method public drawRegionNormal(Ljavax/microedition/lcdui/Image;IIIIIIII)V
    .locals 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getBmp()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {p0, p6}, Ljavax/microedition/lcdui/Graphics;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v6

    const/4 v7, 0x0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    move/from16 v0, p9

    invoke-virtual {p0, v0, v2}, Ljavax/microedition/lcdui/Graphics;->getHAdjustForImage(II)I

    move-result v2

    add-int/2addr v2, p7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    move/from16 v0, p9

    invoke-virtual {p0, v0, v3}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForImage(II)I

    move-result v3

    add-int v3, v3, p8

    const/4 v4, 0x2

    if-eq p6, v4, :cond_0

    const/4 v4, 0x1

    if-ne p6, v4, :cond_1

    :cond_0
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    add-int/2addr v2, v5

    int-to-float v2, v2

    int-to-float v3, v3

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    :goto_0
    return-void

    :cond_1
    const/4 v4, 0x4

    if-eq p6, v4, :cond_2

    const/4 v4, 0x7

    if-ne p6, v4, :cond_3

    :cond_2
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v3, v5

    int-to-float v3, v3

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_3
    iget-object v4, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v2, v2

    int-to-float v3, v3

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0
.end method

.method public drawRoundRect(IIIIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/RectF;

    int-to-float v2, p1

    int-to-float v3, p2

    add-int v4, p1, p3

    int-to-float v4, v4

    add-int v5, p2, p4

    int-to-float v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v2, p5

    int-to-float v3, p6

    iget-object v4, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawString(Ljava/lang/String;III)V
    .locals 4

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-direct {p0, p4}, Ljavax/microedition/lcdui/Graphics;->getHAlign(I)Landroid/graphics/Paint$Align;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-direct {p0, p4}, Ljavax/microedition/lcdui/Graphics;->getVAdjustForString(I)I

    move-result v0

    add-int/2addr v0, p3

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v2, p2

    int-to-float v0, v0

    iget-object v3, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawSubstring(Ljava/lang/String;IIIII)V
    .locals 1

    add-int v0, p2, p3

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p4, p5, p6}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    return-void
.end method

.method public fillArc(IIIIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/RectF;

    int-to-float v2, p1

    int-to-float v3, p2

    add-int v4, p1, p3

    int-to-float v4, v4

    add-int v5, p2, p4

    int-to-float v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v2, p5

    neg-int v3, p6

    int-to-float v3, v3

    const/4 v4, 0x1

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method public fillRect(IIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v1, p1

    int-to-float v2, p2

    add-int v3, p3, p1

    int-to-float v3, v3

    add-int v4, p4, p2

    int-to-float v4, v4

    iget-object v5, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public fillRoundRect(IIIIII)V
    .locals 6

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/RectF;

    int-to-float v2, p1

    int-to-float v3, p2

    add-int v4, p1, p3

    int-to-float v4, v4

    add-int v5, p2, p4

    int-to-float v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v2, p5

    int-to-float v3, p6

    iget-object v4, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public fillTriangle(IIIIII)V
    .locals 3

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    int-to-float v1, p3

    int-to-float v2, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    int-to-float v1, p5

    int-to-float v2, p6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->pathObject:Landroid/graphics/Path;

    iget-object v2, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getBlueComponent()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getClipHeight()I
    .locals 2

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getClipWidth()I
    .locals 2

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getClipX()I
    .locals 2

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    return v0
.end method

.method public getClipY()I
    .locals 2

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->tmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method public getColor()I
    .locals 2

    const v0, 0xffffff

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method

.method public getDisplayColor(I)I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getFont()Ljavax/microedition/lcdui/Font;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->f:Ljavax/microedition/lcdui/Font;

    return-object v0
.end method

.method public getGrayScale()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getGreenComponent()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getHAdjustForImage(II)I
    .locals 1

    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_1

    neg-int v0, p2

    goto :goto_0

    :cond_1
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_2

    neg-int v0, p2

    div-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public getRedComponent()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getStrokeStyle()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTranslateX()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Graphics;->tx:I

    return v0
.end method

.method public getTranslateY()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Graphics;->ty:I

    return v0
.end method

.method protected getVAdjustForImage(II)I
    .locals 1

    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    neg-int v0, p2

    div-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_2

    neg-int v0, p2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method protected setCanvas(Landroid/graphics/Canvas;)V
    .locals 1

    iput-object p1, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    return-void
.end method

.method public setClip(IIII)V
    .locals 3

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    add-int v1, p1, p3

    add-int v2, p2, p4

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    return-void
.end method

.method public setColor(I)V
    .locals 2

    const/high16 v1, -0x1000000

    and-int v0, p1, v1

    if-nez v0, :cond_0

    or-int/2addr p1, v1

    :cond_0
    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setColor(III)V
    .locals 2

    const/16 v1, 0xff

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, p1, p2, p3}, Landroid/graphics/Paint;->setARGB(IIII)V

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->_p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, p1, p2, p3}, Landroid/graphics/Paint;->setARGB(IIII)V

    return-void
.end method

.method public setFont(Ljavax/microedition/lcdui/Font;)V
    .locals 3

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Font;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v0

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Font;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->isUnderlineText()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    iget-object v1, p0, Ljavax/microedition/lcdui/Graphics;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iput-object p1, p0, Ljavax/microedition/lcdui/Graphics;->f:Ljavax/microedition/lcdui/Font;

    return-void
.end method

.method public setGrayScale(I)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setStrokeStyle(I)V
    .locals 0

    return-void
.end method

.method public translate(II)V
    .locals 3

    iget v0, p0, Ljavax/microedition/lcdui/Graphics;->tx:I

    add-int/2addr v0, p1

    iput v0, p0, Ljavax/microedition/lcdui/Graphics;->tx:I

    iget v0, p0, Ljavax/microedition/lcdui/Graphics;->ty:I

    add-int/2addr v0, p2

    iput v0, p0, Ljavax/microedition/lcdui/Graphics;->ty:I

    iget-object v0, p0, Ljavax/microedition/lcdui/Graphics;->canvas:Landroid/graphics/Canvas;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method
