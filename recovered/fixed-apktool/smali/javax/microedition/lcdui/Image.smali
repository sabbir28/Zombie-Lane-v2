.class public Ljavax/microedition/lcdui/Image;
.super Ljava/lang/Object;


# static fields
.field private static final BITMAP_ARGB_4444_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final BITMAP_ARGB_8888_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final BITMAP_RGB_565_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final INVALID:I = -0x1


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field private mutable:Z

.field private texHeight:I

.field private texWidth:I

.field private texture:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    sput-object v0, Ljavax/microedition/lcdui/Image;->BITMAP_ARGB_4444_CONFIG:Landroid/graphics/Bitmap$Config;

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Ljavax/microedition/lcdui/Image;->BITMAP_ARGB_8888_CONFIG:Landroid/graphics/Bitmap$Config;

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    sput-object v0, Ljavax/microedition/lcdui/Image;->BITMAP_RGB_565_CONFIG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method private constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ljavax/microedition/lcdui/Image;->texture:I

    iput-object p1, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static createImage(II)Ljavax/microedition/lcdui/Image;
    .locals 2

    new-instance v1, Ljavax/microedition/lcdui/Image;

    sget-boolean v0, Lcom/dchoc/Constants;->SUPPRESS_ALPHA:Z

    if-eqz v0, :cond_0

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    :goto_0
    invoke-static {p0, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x1

    iput-boolean v0, v1, Ljavax/microedition/lcdui/Image;->mutable:Z

    return-object v1

    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0
.end method

.method public static createImage(Ljava/io/InputStream;)Ljavax/microedition/lcdui/Image;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    :cond_0
    new-instance v0, Ljavax/microedition/lcdui/Image;

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static createImage(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_1
    invoke-static {v0}, Ljavax/microedition/lcdui/Image;->createImage(Ljava/io/InputStream;)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createImage(Ljavax/microedition/lcdui/Image;)Ljavax/microedition/lcdui/Image;
    .locals 2

    new-instance v0, Ljavax/microedition/lcdui/Image;

    iget-object v1, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    invoke-static {v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static createImage(Ljavax/microedition/lcdui/Image;IIIII)Ljavax/microedition/lcdui/Image;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static createImage([BII)Ljavax/microedition/lcdui/Image;
    .locals 2

    new-instance v0, Ljavax/microedition/lcdui/Image;

    invoke-static {p0, p1, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static createRGBImage([IIIZ)Ljavax/microedition/lcdui/Image;
    .locals 2

    new-instance v1, Ljavax/microedition/lcdui/Image;

    if-eqz p3, :cond_0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_0
    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object v1

    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_0
.end method

.method public static createStretchedImage(Ljava/io/InputStream;)Ljavax/microedition/lcdui/Image;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    :cond_0
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Ljavax/microedition/lcdui/Image;

    invoke-direct {v1, v0}, Ljavax/microedition/lcdui/Image;-><init>(Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method public static createStretchedImage(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_0
    invoke-static {v0}, Ljavax/microedition/lcdui/Image;->createStretchedImage(Ljava/io/InputStream;)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getBmp()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getGraphics()Ljavax/microedition/lcdui/Graphics;
    .locals 2

    invoke-virtual {p0}, Ljavax/microedition/lcdui/Image;->isMutable()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_0
    new-instance v0, Ljavax/microedition/lcdui/Graphics;

    iget-object v1, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Ljavax/microedition/lcdui/Graphics;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0
.end method

.method public getRGB([IIIIIII)V
    .locals 8

    iget-object v0, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    return-void
.end method

.method public getTexHeight()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Image;->texHeight:I

    return v0
.end method

.method public getTexWidth()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Image;->texWidth:I

    return v0
.end method

.method public getTexture()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Image;->texture:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Image;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0
.end method

.method public isMutable()Z
    .locals 1

    iget-boolean v0, p0, Ljavax/microedition/lcdui/Image;->mutable:Z

    return v0
.end method

.method public setTexHeight(I)V
    .locals 0

    iput p1, p0, Ljavax/microedition/lcdui/Image;->texHeight:I

    return-void
.end method

.method public setTexWidth(I)V
    .locals 0

    iput p1, p0, Ljavax/microedition/lcdui/Image;->texWidth:I

    return-void
.end method

.method public setTexture(I)V
    .locals 0

    iput p1, p0, Ljavax/microedition/lcdui/Image;->texture:I

    return-void
.end method
