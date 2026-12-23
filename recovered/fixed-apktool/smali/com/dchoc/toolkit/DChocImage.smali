.class public Lcom/dchoc/toolkit/DChocImage;
.super Ljava/lang/Object;


# static fields
.field public static final COLOR_DEPTH_4444:B = 0x2t

.field public static final COLOR_DEPTH_5551:B = 0x1t

.field public static final COLOR_DEPTH_565:B = 0x3t

.field public static final COLOR_DEPTH_8888:B = 0x0t

.field public static final COLOR_DEPTH_DEFAULT:B = -0x1t

.field private static smGetRGBGraphics:Ljavax/microedition/lcdui/Graphics;

.field private static smGetRGBImage:Ljavax/microedition/lcdui/Image;


# instance fields
.field private image2d:Ljavax/microedition/m3g/Image2D;

.field private mBuffer:[[I

.field private mDelegate:Ljavax/microedition/lcdui/Image;

.field private mEffectParam:[I

.field private mGraphics:Ljavax/microedition/lcdui/Graphics;

.field private mRegionHeight:I

.field private mRegionWidth:I

.field private mRegionX:I

.field private mRegionY:I

.field private texture2d:Ljavax/microedition/m3g/Texture2D;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getImage(I)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/DChocImage;-><init>(Ljavax/microedition/lcdui/Image;)V

    return-void
.end method

.method public constructor <init>(IB)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getImage(I)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/toolkit/DChocImage;-><init>(Ljavax/microedition/lcdui/Image;)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1, p2}, Ljavax/microedition/lcdui/Image;->createImage(II)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/toolkit/DChocImage;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getImage()Ljavax/microedition/lcdui/Image;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionY()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocImage;->getRegionHeight()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/toolkit/DChocImage;->setRegion(IIII)V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/lcdui/Image;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    :cond_0
    return-void
.end method


# virtual methods
.method public clearRegion()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/dchoc/toolkit/DChocImage;->setRegion(IIII)V

    return-void
.end method

.method public copyEffectParam([I)V
    .locals 3

    if-eqz p1, :cond_1

    array-length v0, p1

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocImage;->mEffectParam:[I

    if-nez v1, :cond_0

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/dchoc/toolkit/DChocImage;->mEffectParam:[I

    :cond_0
    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocImage;->mEffectParam:[I

    aget v2, p1, v0

    aput v2, v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mEffectParam:[I

    :cond_2
    return-void
.end method

.method public getBuffer()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mBuffer:[[I

    return-object v0
.end method

.method public getEffectParams()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mEffectParam:[I

    return-object v0
.end method

.method public getGraphics()Ljavax/microedition/lcdui/Graphics;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionHeight:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionHeight:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getImage()Ljavax/microedition/lcdui/Image;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    return-object v0
.end method

.method public getImage2D()Ljavax/microedition/m3g/Image2D;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->image2d:Ljavax/microedition/m3g/Image2D;

    return-object v0
.end method

.method public getRGB([IIIIIII)V
    .locals 8

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocImage;->isRegioned()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionX:I

    add-int v4, p4, v0

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionY:I

    add-int v5, p5, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Ljavax/microedition/lcdui/Image;->getRGB([IIIIIII)V

    return-void

    :cond_0
    move v5, p5

    move v4, p4

    goto :goto_0
.end method

.method public getRegionHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionHeight:I

    return v0
.end method

.method public getRegionWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionWidth:I

    return v0
.end method

.method public getRegionX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionX:I

    return v0
.end method

.method public getRegionY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionY:I

    return v0
.end method

.method public getTexture2D()Ljavax/microedition/m3g/Texture2D;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->texture2d:Ljavax/microedition/m3g/Texture2D;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionWidth:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionWidth:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v0

    goto :goto_0
.end method

.method public isLoadingCompleted()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isMutable()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->isMutable()Z

    move-result v0

    return v0
.end method

.method public isRegioned()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionWidth:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionHeight:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setBuffer([[I)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/DChocImage;->mBuffer:[[I

    return-void
.end method

.method public setRegion(IIII)V
    .locals 4

    const/4 v3, 0x0

    iput p1, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionX:I

    iput p2, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionY:I

    iput p3, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionWidth:I

    iput p4, p0, Lcom/dchoc/toolkit/DChocImage;->mRegionHeight:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocImage;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocImage;->isRegioned()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, p1, p2, p3, p4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocImage;->mGraphics:Ljavax/microedition/lcdui/Graphics;

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/toolkit/DChocImage;->mDelegate:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v2}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v2

    invoke-virtual {v0, v3, v3, v1, v2}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    goto :goto_0
.end method
