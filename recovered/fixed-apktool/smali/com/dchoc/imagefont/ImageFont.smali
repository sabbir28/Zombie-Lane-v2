.class public Lcom/dchoc/imagefont/ImageFont;
.super Ljava/lang/Object;


# static fields
.field public static final BORDER_DISABLED:I = -0x1

.field private static final CHARACTER_NOT_FOUND:I = -0x1

.field public static final LINE_CHANGE_SYMBOL:Ljava/lang/String; = "\\n"


# instance fields
.field private mCharacterAscents:[B

.field private mCharacterHeights:[B

.field private mCharacterSpacing:I

.field private mCharacterWidths:[B

.field private mCharacterXs:[I

.field private mCharacterYs:[I

.field private mFontAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFontAscent:I

.field private mFontDescent:I

.field private mFontTexture:Lcom/dchoc/opengl/OGLRegion;

.field private mHashTableEntries:[I


# direct methods
.method public constructor <init>(ILcom/dchoc/toolkit/IByteArray;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v3, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v1, p1, v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    new-array v1, v0, [Lcom/dchoc/opengl/OGLRegion;

    iget-object v2, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/AnimationFrame;->getTextures([Lcom/dchoc/opengl/OGLRegion;)I

    aget-object v1, v1, v3

    iput-object v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    iput v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    iput v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    iput v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    :goto_0
    if-ge v0, v2, :cond_0

    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lcom/dchoc/imagefont/ImageFont;->hashTableCreate(I)V

    new-array v0, v2, [I

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterXs:[I

    new-array v0, v2, [I

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterYs:[I

    new-array v0, v2, [B

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    new-array v0, v2, [B

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterHeights:[B

    new-array v0, v2, [B

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterAscents:[B

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLRegion;->getRegionX()I

    move-result v5

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLRegion;->getRegionY()I

    move-result v6

    :goto_1
    if-lez v2, :cond_2

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v0

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v3

    int-to-char v0, v0

    move v3, v2

    :goto_2
    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_1

    add-int/lit8 v1, v3, -0x1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterXs:[I

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    int-to-float v8, v5

    add-float/2addr v7, v8

    float-to-int v7, v7

    aput v7, v3, v1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterYs:[I

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    int-to-float v8, v6

    add-float/2addr v7, v8

    float-to-int v7, v7

    aput v7, v3, v1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    float-to-int v7, v7

    int-to-byte v7, v7

    aput-byte v7, v3, v1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterHeights:[B

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    float-to-int v7, v7

    int-to-byte v7, v7

    aput-byte v7, v3, v1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterAscents:[B

    invoke-interface {p2}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    float-to-int v7, v7

    int-to-byte v7, v7

    aput-byte v7, v3, v1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/imagefont/ImageFont;->hashTablePut(CI)V

    add-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    move v3, v1

    move v1, v2

    goto :goto_2

    :cond_1
    move v2, v3

    goto :goto_1

    :cond_2
    return-void
.end method

.method private getCharIndex(C)I
    .locals 2

    invoke-direct {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->hashTableGet(C)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x20

    invoke-direct {p0, v0}, Lcom/dchoc/imagefont/ImageFont;->hashTableGet(C)I

    move-result v0

    :cond_0
    return v0
.end method

.method private hashTableCreate(I)V
    .locals 1

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    return-void
.end method

.method private hashTableGet(C)I
    .locals 5

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    array-length v0, v0

    add-int/lit8 v1, v0, -0x1

    move v0, v1

    move v2, p1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    and-int v4, v2, v1

    aget v3, v3, v4

    ushr-int/lit8 v4, v3, 0x10

    if-ne v4, p1, :cond_0

    const v0, 0xffff

    and-int/2addr v0, v3

    :goto_1
    return v0

    :cond_0
    if-nez v3, :cond_2

    :cond_1
    const/4 v0, -0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method private hashTablePut(CI)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    array-length v0, v0

    add-int/lit8 v1, v0, -0x1

    move v0, v1

    move v2, p1

    :goto_0
    if-ltz v0, :cond_0

    and-int/2addr v2, v1

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    aget v3, v3, v2

    if-nez v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mHashTableEntries:[I

    shl-int/lit8 v1, p1, 0x10

    or-int/2addr v1, p2

    aput v1, v0, v2

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method


# virtual methods
.method public charWidth(C)I
    .locals 2

    invoke-direct {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v0, v1, v0

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    add-int/2addr v0, v1

    return v0
.end method

.method public drawChar(CIII)V
    .locals 8

    const/4 v5, 0x0

    const/16 v0, 0x20

    if-ne p1, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_4

    invoke-virtual {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    sub-int/2addr p2, v0

    :cond_2
    :goto_1
    and-int/lit8 v0, p4, 0x10

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    add-int/2addr p3, v0

    :cond_3
    :goto_2
    and-int/lit8 v0, p4, 0x2

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v3, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterAscents:[B

    aget-byte v6, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterHeights:[B

    aget-byte v4, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterXs:[I

    aget v1, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    iget-object v7, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterYs:[I

    aget v2, v7, v2

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;->setRegion(IIIIZ)V

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    int-to-float v1, p2

    sub-int v2, p3, v6

    int-to-float v2, v2

    const/16 v3, 0x14

    invoke-static {v0, v1, v2, v5, v3}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    goto :goto_0

    :cond_4
    and-int/lit8 v0, p4, 0x8

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v0

    sub-int/2addr p2, v0

    goto :goto_1

    :cond_5
    and-int/lit8 v0, p4, 0x20

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    sub-int/2addr p3, v0

    goto :goto_2
.end method

.method public drawChar(Ljavax/microedition/lcdui/Graphics;CIII)V
    .locals 0

    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/dchoc/imagefont/ImageFont;->drawChar(CIII)V

    return-void
.end method

.method public drawMultiline(Ljava/lang/String;III)V
    .locals 10

    const/4 v9, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v2, 0x0

    move v5, p3

    :goto_0
    if-ge v2, v8, :cond_2

    const-string v0, "\\n"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v7

    if-eq v7, v9, :cond_0

    move v3, v7

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/imagefont/ImageFont;->drawSubstring(Ljava/lang/String;IIIII)V

    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    add-int/2addr v0, v1

    add-int/2addr v5, v0

    if-eq v7, v9, :cond_1

    const-string v0, "\\n"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v7

    :goto_2
    move v2, v0

    goto :goto_0

    :cond_0
    move v3, v8

    goto :goto_1

    :cond_1
    move v0, v8

    goto :goto_2

    :cond_2
    return-void
.end method

.method public drawString(Ljava/lang/String;III)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIZ)V

    return-void
.end method

.method public drawString(Ljava/lang/String;IIIF)V
    .locals 3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {p5, p5}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    int-to-float v0, p2

    int-to-float v1, p2

    mul-float/2addr v1, p5

    sub-float/2addr v0, v1

    int-to-float v1, p3

    int-to-float v2, p3

    mul-float/2addr v2, p5

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setPivot(FF)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    return-void
.end method

.method public drawString(Ljava/lang/String;IIIZ)V
    .locals 11

    const/4 v1, 0x0

    const/4 v0, 0x0

    and-int/lit8 v2, p4, 0x1

    if-eqz v2, :cond_2

    invoke-virtual {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    int-to-float v2, v2

    sub-float/2addr v1, v2

    :cond_0
    :goto_0
    and-int/lit8 v2, p4, 0x10

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    :cond_1
    :goto_1
    and-int/lit8 v2, p4, 0x2

    if-eqz v2, :cond_4

    :goto_2
    return-void

    :cond_2
    and-int/lit8 v2, p4, 0x8

    if-eqz v2, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    goto :goto_0

    :cond_3
    and-int/lit8 v2, p4, 0x20

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    goto :goto_1

    :cond_4
    if-eqz p5, :cond_5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleX()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleY()F

    move-result v2

    mul-float/2addr v0, v2

    :cond_5
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    int-to-float v2, p2

    add-float/2addr v1, v2

    int-to-float v2, p3

    add-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/dchoc/opengl/OGL;->setPivot(FF)V

    const/4 v1, 0x0

    const/4 v8, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v0, 0x0

    move v6, v0

    move v7, v1

    :goto_3
    if-ge v6, v9, :cond_7

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v2

    iget-object v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v3, v1, v2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_6

    const/16 v1, 0xa0

    if-eq v0, v1, :cond_6

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterAscents:[B

    aget-byte v0, v0, v2

    int-to-float v10, v0

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterHeights:[B

    aget-byte v4, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterXs:[I

    aget v1, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    iget-object v5, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterYs:[I

    aget v2, v5, v2

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;->setRegion(IIIIZ)V

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    sub-float v1, v8, v10

    const/4 v2, 0x0

    const/16 v4, 0x14

    invoke-static {v0, v7, v1, v2, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    :cond_6
    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    add-int/2addr v0, v3

    int-to-float v0, v0

    add-float v1, v7, v0

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    move v7, v1

    goto :goto_3

    :cond_7
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto :goto_2
.end method

.method public drawString(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III)V
    .locals 0

    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    return-void
.end method

.method public drawSubstring(Ljava/lang/String;IIIII)V
    .locals 9

    const/4 v5, 0x0

    and-int/lit8 v0, p6, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/imagefont/ImageFont;->substringWidth(Ljava/lang/String;II)I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    sub-int v0, p4, v0

    :goto_0
    and-int/lit8 v1, p6, 0x10

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    add-int/2addr p5, v1

    :cond_0
    :goto_1
    and-int/lit8 v1, p6, 0x2

    if-eqz v1, :cond_4

    :cond_1
    return-void

    :cond_2
    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_6

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/imagefont/ImageFont;->substringWidth(Ljava/lang/String;II)I

    move-result v0

    sub-int v0, p4, v0

    goto :goto_0

    :cond_3
    and-int/lit8 v1, p6, 0x20

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    sub-int/2addr p5, v1

    goto :goto_1

    :cond_4
    move v6, v0

    :goto_2
    if-ge p2, p3, :cond_1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v2

    iget-object v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v3, v1, v2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_5

    const/16 v1, 0xa0

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterAscents:[B

    aget-byte v7, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterHeights:[B

    aget-byte v4, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterXs:[I

    aget v1, v0, v2

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    iget-object v8, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterYs:[I

    aget v2, v8, v2

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;->setRegion(IIIIZ)V

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontTexture:Lcom/dchoc/opengl/OGLRegion;

    int-to-float v1, v6

    sub-int v2, p5, v7

    int-to-float v2, v2

    const/16 v4, 0x14

    invoke-static {v0, v1, v2, v5, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    :cond_5
    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    add-int/2addr v0, v3

    add-int/2addr v0, v6

    add-int/lit8 p2, p2, 0x1

    move v6, v0

    goto :goto_2

    :cond_6
    move v0, p4

    goto :goto_0
.end method

.method public freeResources()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    :cond_0
    return-void
.end method

.method public getBaselinePosition()I
    .locals 1

    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    return v0
.end method

.method public getEmptyStringWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final getHeight()I
    .locals 2

    iget v0, p0, Lcom/dchoc/imagefont/ImageFont;->mFontAscent:I

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mFontDescent:I

    add-int/2addr v0, v1

    return v0
.end method

.method public isCharacterSupported(C)Z
    .locals 2

    invoke-direct {p0, p1}, Lcom/dchoc/imagefont/ImageFont;->hashTableGet(C)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final stringWidth(Ljava/lang/String;)I
    .locals 5

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    move v4, v0

    move v0, v1

    move v1, v4

    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-direct {p0, v2}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v2, v3, v2

    iget v3, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    add-int/2addr v2, v3

    add-int/2addr v0, v2

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    if-gez v1, :cond_1

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    sub-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method public final substringWidth(Ljava/lang/String;II)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-direct {p0, v1}, Lcom/dchoc/imagefont/ImageFont;->getCharIndex(C)I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterWidths:[B

    aget-byte v1, v2, v1

    iget v2, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    if-gez v1, :cond_1

    iget v1, p0, Lcom/dchoc/imagefont/ImageFont;->mCharacterSpacing:I

    sub-int/2addr v0, v1

    :cond_1
    return v0
.end method
