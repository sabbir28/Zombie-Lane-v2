.class public Ljavax/microedition/lcdui/GLGraphics;
.super Ljavax/microedition/lcdui/Graphics;


# static fields
.field public static final RENDER_MODE_QUAD:I = 0x0

.field public static final RENDER_MODE_TEXTURE_EXT:I = 0x1

.field public static final RENDER_MODE_VBO:I = 0x2

.field private static instance:Ljavax/microedition/lcdui/GLGraphics;

.field public static renderMode:I


# instance fields
.field private final STRING_DRAW_TEXTURE_EXT:Ljava/lang/String;

.field private final STRING_VBO_EXTENSION:Ljava/lang/String;

.field blue:F

.field clipH:I

.field clipW:I

.field clipX:I

.field clipY:I

.field private gl:Ljavax/microedition/khronos/opengles/GL11;

.field green:F

.field private mTextureBufferIndex:I

.field private mVertexBufferIndex:I

.field red:F

.field private renderModeDecided:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Ljavax/microedition/lcdui/GLGraphics;->renderMode:I

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljavax/microedition/lcdui/Graphics;-><init>()V

    const-string v0, "GL_OES_draw_texture"

    iput-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->STRING_DRAW_TEXTURE_EXT:Ljava/lang/String;

    const-string v0, "GL_ARB_vertex_buffer_object"

    iput-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->STRING_VBO_EXTENSION:Ljava/lang/String;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getWidth()I

    move-result v0

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v0

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    return-void
.end method

.method private begin()V
    .locals 8

    const/high16 v7, 0x43340000    # 180.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1701

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v3

    int-to-float v4, v3

    const/high16 v5, -0x40800000    # -1.0f

    move v3, v1

    invoke-interface/range {v0 .. v6}, Ljavax/microedition/khronos/opengles/GL11;->glOrthof(FFFFFF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1700

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v7, v1, v1, v6}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-interface {v0, v1, v2, v1}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v7, v1, v6, v1}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glPushMatrix()V

    return-void
.end method

.method private createVBOBuffer(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->mVertexBufferIndex:I

    if-nez v0, :cond_0

    instance-of v0, p1, Ljavax/microedition/khronos/opengles/GL11;

    if-eqz v0, :cond_0

    check-cast p1, Ljavax/microedition/khronos/opengles/GL11;

    new-array v0, v3, [I

    invoke-interface {p1, v3, v0, v2}, Ljavax/microedition/khronos/opengles/GL11;->glGenBuffers(I[II)V

    aget v1, v0, v2

    iput v1, p0, Ljavax/microedition/lcdui/GLGraphics;->mVertexBufferIndex:I

    invoke-interface {p1, v3, v0, v2}, Ljavax/microedition/khronos/opengles/GL11;->glGenBuffers(I[II)V

    aget v0, v0, v2

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->mTextureBufferIndex:I

    :cond_0
    return-void
.end method

.method private end()V
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glPopMatrix()V

    return-void
.end method

.method protected static getInstance()Ljavax/microedition/lcdui/GLGraphics;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/GLGraphics;->instance:Ljavax/microedition/lcdui/GLGraphics;

    if-nez v0, :cond_0

    new-instance v0, Ljavax/microedition/lcdui/GLGraphics;

    invoke-direct {v0}, Ljavax/microedition/lcdui/GLGraphics;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/GLGraphics;->instance:Ljavax/microedition/lcdui/GLGraphics;

    :cond_0
    sget-object v0, Ljavax/microedition/lcdui/GLGraphics;->instance:Ljavax/microedition/lcdui/GLGraphics;

    return-object v0
.end method

.method private getNextpowerOf2(I)I
    .locals 1

    const/4 v0, 0x1

    :goto_0
    if-ge v0, p1, :cond_0

    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private init()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getWidth()I

    move-result v1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v2

    invoke-interface {v0, v3, v3, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glViewport(IIII)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v1, 0x1

    const/16 v2, 0x303

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8074

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    invoke-direct {p0}, Ljavax/microedition/lcdui/GLGraphics;->begin()V

    return-void
.end method

.method private setUpGLRenderMode()V
    .locals 3

    const/4 v2, -0x1

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0x1f03

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "GL_OES_draw_texture"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_1

    const/4 v0, 0x1

    sput v0, Ljavax/microedition/lcdui/GLGraphics;->renderMode:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v1, "GL_ARB_vertex_buffer_object"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v2, :cond_0

    const/4 v0, 0x2

    sput v0, Ljavax/microedition/lcdui/GLGraphics;->renderMode:I

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-direct {p0, v0}, Ljavax/microedition/lcdui/GLGraphics;->createVBOBuffer(Ljavax/microedition/khronos/opengles/GL10;)V

    goto :goto_0
.end method


# virtual methods
.method public clipRect(IIII)V
    .locals 6

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    if-le p1, v2, :cond_0

    move v0, p1

    :cond_0
    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    if-le p2, v2, :cond_1

    move v1, p2

    :cond_1
    add-int v2, p1, p3

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    iget v4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    add-int/2addr v3, v4

    if-ge v2, v3, :cond_2

    add-int v2, p1, p3

    sub-int/2addr v2, v0

    :goto_0
    add-int v3, p2, p4

    iget v4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    iget v5, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_3

    add-int v3, p2, p4

    sub-int/2addr v3, v1

    :goto_1
    invoke-virtual {p0, v0, v1, v2, v3}, Ljavax/microedition/lcdui/GLGraphics;->setClip(IIII)V

    return-void

    :cond_2
    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v0

    goto :goto_0

    :cond_3
    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    iget v4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    add-int/2addr v3, v4

    sub-int/2addr v3, v1

    goto :goto_1
.end method

.method public drawArc(IIIIII)V
    .locals 16

    div-int/lit8 v1, p3, 0x2

    add-int v6, p1, v1

    div-int/lit8 v1, p4, 0x2

    add-int v7, p2, v1

    const/4 v1, 0x1

    if-gez p6, :cond_0

    const/4 v1, -0x1

    move/from16 v0, p6

    neg-int v0, v0

    move/from16 p6, v0

    :cond_0
    const v8, 0x3c8efa35

    const v2, 0x40490fdb    # (float)Math.PI

    move/from16 v0, p5

    int-to-float v3, v0

    mul-float/2addr v2, v3

    const/high16 v3, 0x43340000    # 180.0f

    div-float v5, v2, v3

    shl-int/lit8 v2, p6, 0x2

    new-array v9, v2, [F

    shl-int/lit8 v2, p6, 0x3

    new-array v10, v2, [F

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    :goto_0
    move/from16 v0, p6

    if-gt v2, v0, :cond_1

    int-to-float v11, v6

    float-to-double v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    move/from16 v0, p3

    int-to-float v13, v0

    mul-float/2addr v12, v13

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    add-float/2addr v11, v12

    int-to-float v12, v7

    int-to-float v13, v1

    float-to-double v14, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v13, v14

    move/from16 v0, p4

    int-to-float v14, v0

    mul-float/2addr v13, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v13, v14

    sub-float/2addr v12, v13

    aput v11, v9, v4

    add-int/lit8 v4, v4, 0x1

    aput v12, v9, v4

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    add-float/2addr v5, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xbe2

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8078

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8076

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v5, 0x0

    invoke-static {v9}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v6

    invoke-interface {v1, v2, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x4

    const/16 v3, 0x1406

    const/4 v5, 0x0

    invoke-static {v10}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v6

    invoke-interface {v1, v2, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x3

    const/4 v3, 0x0

    shr-int/lit8 v4, v4, 0x1

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8076

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xbe2

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8078

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    return-void
.end method

.method public drawChars([CIIIII)V
    .locals 0

    return-void
.end method

.method public drawImage(Ljavax/microedition/lcdui/Image;III)V
    .locals 15

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v1

    move/from16 v0, p4

    invoke-virtual {p0, v0, v1}, Ljavax/microedition/lcdui/GLGraphics;->getHAdjustForImage(II)I

    move-result v1

    add-int v1, v1, p2

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v2

    move/from16 v0, p4

    invoke-virtual {p0, v0, v2}, Ljavax/microedition/lcdui/GLGraphics;->getVAdjustForImage(II)I

    move-result v2

    add-int v3, p3, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    iget v4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    iget v5, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    add-int/2addr v4, v5

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    add-int/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    iget v6, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    iget v7, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    add-int/2addr v6, v7

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v7

    add-int/2addr v7, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    cmpg-float v7, v4, v2

    if-lez v7, :cond_0

    cmpg-float v7, v6, v5

    if-gtz v7, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v7, Ljavax/microedition/lcdui/GLGraphics;->renderMode:I

    packed-switch v7, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 v7, 0x8

    new-array v7, v7, [F

    const/4 v8, 0x0

    aput v2, v7, v8

    const/4 v8, 0x1

    aput v5, v7, v8

    const/4 v8, 0x2

    aput v2, v7, v8

    const/4 v8, 0x3

    aput v6, v7, v8

    const/4 v8, 0x4

    aput v4, v7, v8

    const/4 v8, 0x5

    aput v5, v7, v8

    const/4 v8, 0x6

    aput v4, v7, v8

    const/4 v8, 0x7

    aput v6, v7, v8

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v9

    const/16 v10, 0x8

    new-array v10, v10, [F

    const/4 v11, 0x0

    int-to-float v12, v1

    sub-float v12, v2, v12

    int-to-float v13, v8

    div-float/2addr v12, v13

    aput v12, v10, v11

    const/4 v11, 0x1

    int-to-float v12, v3

    sub-float v12, v5, v12

    int-to-float v13, v9

    div-float/2addr v12, v13

    aput v12, v10, v11

    const/4 v11, 0x2

    int-to-float v12, v1

    sub-float/2addr v2, v12

    int-to-float v12, v8

    div-float/2addr v2, v12

    aput v2, v10, v11

    const/4 v2, 0x3

    int-to-float v11, v3

    sub-float v11, v6, v11

    int-to-float v12, v9

    div-float/2addr v11, v12

    aput v11, v10, v2

    const/4 v2, 0x4

    int-to-float v11, v1

    sub-float v11, v4, v11

    int-to-float v12, v8

    div-float/2addr v11, v12

    aput v11, v10, v2

    const/4 v2, 0x5

    int-to-float v11, v3

    sub-float/2addr v5, v11

    int-to-float v11, v9

    div-float/2addr v5, v11

    aput v5, v10, v2

    const/4 v2, 0x6

    int-to-float v1, v1

    sub-float v1, v4, v1

    int-to-float v4, v8

    div-float/2addr v1, v4

    aput v1, v10, v2

    const/4 v1, 0x7

    int-to-float v2, v3

    sub-float v2, v6, v2

    int-to-float v3, v9

    div-float/2addr v2, v3

    aput v2, v10, v1

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexture()I

    move-result v3

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static {v7}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static {v10}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/opengles/GL11;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    goto/16 :goto_0

    :pswitch_1
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0xde1

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexture()I

    move-result v4

    invoke-interface {v1, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v5

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v1, v3

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    check-cast v1, Ljavax/microedition/khronos/opengles/GL11Ext;

    const/4 v4, 0x0

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/opengles/GL11Ext;->glDrawTexfOES(FFFFF)V

    goto/16 :goto_0

    :pswitch_2
    iget-object v7, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v8, 0x8

    new-array v8, v8, [F

    const/4 v9, 0x0

    aput v2, v8, v9

    const/4 v9, 0x1

    aput v5, v8, v9

    const/4 v9, 0x2

    aput v2, v8, v9

    const/4 v9, 0x3

    aput v6, v8, v9

    const/4 v9, 0x4

    aput v4, v8, v9

    const/4 v9, 0x5

    aput v5, v8, v9

    const/4 v9, 0x6

    aput v4, v8, v9

    const/4 v9, 0x7

    aput v6, v8, v9

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v10

    const/16 v11, 0x8

    new-array v11, v11, [F

    const/4 v12, 0x0

    int-to-float v13, v1

    sub-float v13, v2, v13

    int-to-float v14, v9

    div-float/2addr v13, v14

    aput v13, v11, v12

    const/4 v12, 0x1

    int-to-float v13, v3

    sub-float v13, v5, v13

    int-to-float v14, v10

    div-float/2addr v13, v14

    aput v13, v11, v12

    const/4 v12, 0x2

    int-to-float v13, v1

    sub-float/2addr v2, v13

    int-to-float v13, v9

    div-float/2addr v2, v13

    aput v2, v11, v12

    const/4 v2, 0x3

    int-to-float v12, v3

    sub-float v12, v6, v12

    int-to-float v13, v10

    div-float/2addr v12, v13

    aput v12, v11, v2

    const/4 v2, 0x4

    int-to-float v12, v1

    sub-float v12, v4, v12

    int-to-float v13, v9

    div-float/2addr v12, v13

    aput v12, v11, v2

    const/4 v2, 0x5

    int-to-float v12, v3

    sub-float/2addr v5, v12

    int-to-float v12, v10

    div-float/2addr v5, v12

    aput v5, v11, v2

    const/4 v2, 0x6

    int-to-float v1, v1

    sub-float v1, v4, v1

    int-to-float v4, v9

    div-float/2addr v1, v4

    aput v1, v11, v2

    const/4 v1, 0x7

    int-to-float v2, v3

    sub-float v2, v6, v2

    int-to-float v3, v10

    div-float/2addr v2, v3

    aput v2, v11, v1

    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->mVertexBufferIndex:I

    if-eqz v1, :cond_2

    invoke-static {v8}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    const v2, 0x8892

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->mVertexBufferIndex:I

    invoke-interface {v7, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glBindBuffer(II)V

    const v2, 0x8892

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v3

    mul-int/lit8 v3, v3, 0x20

    const v4, 0x88e4

    invoke-interface {v7, v2, v3, v1, v4}, Ljavax/microedition/khronos/opengles/GL11;->glBufferData(IILjava/nio/Buffer;I)V

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v7, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIII)V

    :cond_2
    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->mTextureBufferIndex:I

    if-eqz v1, :cond_3

    invoke-static {v11}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    const v2, 0x8892

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->mTextureBufferIndex:I

    invoke-interface {v7, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glBindBuffer(II)V

    const v2, 0x8892

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v3

    mul-int/lit8 v3, v3, 0x20

    const v4, 0x88e4

    invoke-interface {v7, v2, v3, v1, v4}, Ljavax/microedition/khronos/opengles/GL11;->glBufferData(IILjava/nio/Buffer;I)V

    const/16 v1, 0xde1

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Image;->getTexture()I

    move-result v2

    invoke-interface {v7, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v7, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexCoordPointer(IIII)V

    :cond_3
    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-interface {v7, v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    const v1, 0x8892

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x88e4

    invoke-interface {v7, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glBufferData(IILjava/nio/Buffer;I)V

    const v1, 0x8892

    const/4 v2, 0x0

    invoke-interface {v7, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glBindBuffer(II)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public drawLine(IIII)V
    .locals 9

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x4

    const/4 v5, 0x2

    const/4 v4, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    new-array v0, v6, [F

    int-to-float v1, p1

    aput v1, v0, v4

    int-to-float v1, p2

    aput v1, v0, v7

    int-to-float v1, p3

    aput v1, v0, v5

    const/4 v1, 0x3

    int-to-float v2, p4

    aput v2, v0, v1

    invoke-static {v6}, Ljava/nio/FloatBuffer;->allocate(I)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    const/16 v0, 0x8

    new-array v0, v0, [F

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v0, v4

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v2, v0, v7

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v2, v0, v5

    const/4 v2, 0x3

    aput v8, v0, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v0, v6

    const/4 v2, 0x5

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v0, v2

    const/4 v2, 0x6

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v0, v2

    const/4 v2, 0x7

    aput v8, v0, v2

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/nio/FloatBuffer;->allocate(I)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v3, 0x8076

    invoke-interface {v0, v3}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0x1406

    invoke-interface {v0, v5, v3, v4, v1}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0x1406

    invoke-interface {v0, v6, v1, v4, v2}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v7, v4, v5}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8076

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    return-void
.end method

.method public drawRGB([IIIIIIIZ)V
    .locals 12

    const/4 v1, 0x1

    new-array v11, v1, [I

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v1, v2, v11, v3}, Ljavax/microedition/khronos/opengles/GL11;->glGenTextures(I[II)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    const/4 v3, 0x0

    aget v3, v11, v3

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    move/from16 v0, p6

    invoke-direct {p0, v0}, Ljavax/microedition/lcdui/GLGraphics;->getNextpowerOf2(I)I

    move-result v5

    move/from16 v0, p7

    invoke-direct {p0, v0}, Ljavax/microedition/lcdui/GLGraphics;->getNextpowerOf2(I)I

    move-result v6

    mul-int v1, v5, v6

    mul-int/lit8 v1, v1, 0x4

    new-array v10, v1, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    move/from16 v0, p7

    if-ge v2, v0, :cond_2

    const/4 v1, 0x0

    :goto_1
    move/from16 v0, p6

    if-ge v1, v0, :cond_1

    mul-int v3, v2, p6

    add-int/2addr v3, v1

    aget v3, p1, v3

    mul-int v4, v2, v5

    add-int/2addr v4, v1

    shl-int/lit8 v4, v4, 0x2

    add-int/lit8 v7, v4, 0x1

    shr-int/lit8 v8, v3, 0x10

    and-int/lit16 v8, v8, 0xff

    aput v8, v10, v4

    add-int/lit8 v4, v7, 0x1

    shr-int/lit8 v8, v3, 0x8

    and-int/lit16 v8, v8, 0xff

    aput v8, v10, v7

    add-int/lit8 v7, v4, 0x1

    shr-int/lit8 v8, v3, 0x0

    and-int/lit16 v8, v8, 0xff

    aput v8, v10, v4

    if-eqz p8, :cond_0

    shr-int/lit8 v3, v3, 0x18

    and-int/lit16 v3, v3, 0xff

    aput v3, v10, v7

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    const/16 v3, 0xff

    aput v3, v10, v7

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    invoke-static {v10}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v10

    invoke-interface/range {v1 .. v10}, Ljavax/microedition/khronos/opengles/GL11;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    const/16 v3, 0x2801

    const/16 v4, 0x2600

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameterx(III)V

    add-int v1, p4, p6

    add-int v2, p5, p7

    const/16 v3, 0x8

    new-array v3, v3, [F

    const/4 v4, 0x0

    move/from16 v0, p4

    int-to-float v7, v0

    aput v7, v3, v4

    const/4 v4, 0x1

    move/from16 v0, p5

    int-to-float v7, v0

    aput v7, v3, v4

    const/4 v4, 0x2

    move/from16 v0, p4

    int-to-float v7, v0

    aput v7, v3, v4

    const/4 v4, 0x3

    int-to-float v7, v2

    aput v7, v3, v4

    const/4 v4, 0x4

    int-to-float v7, v1

    aput v7, v3, v4

    const/4 v4, 0x5

    move/from16 v0, p5

    int-to-float v7, v0

    aput v7, v3, v4

    const/4 v4, 0x6

    int-to-float v1, v1

    aput v1, v3, v4

    const/4 v1, 0x7

    int-to-float v2, v2

    aput v2, v3, v1

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v4, 0x0

    aput v4, v1, v2

    const/4 v2, 0x1

    const/4 v4, 0x0

    aput v4, v1, v2

    const/4 v2, 0x2

    const/4 v4, 0x0

    aput v4, v1, v2

    const/4 v2, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p7

    int-to-float v7, v0

    mul-float/2addr v4, v7

    int-to-float v7, v6

    div-float/2addr v4, v7

    aput v4, v1, v2

    const/4 v2, 0x4

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p6

    int-to-float v7, v0

    mul-float/2addr v4, v7

    int-to-float v7, v5

    div-float/2addr v4, v7

    aput v4, v1, v2

    const/4 v2, 0x5

    const/4 v4, 0x0

    aput v4, v1, v2

    const/4 v2, 0x6

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p6

    int-to-float v7, v0

    mul-float/2addr v4, v7

    int-to-float v5, v5

    div-float/2addr v4, v5

    aput v4, v1, v2

    const/4 v2, 0x7

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p7

    int-to-float v5, v0

    mul-float/2addr v4, v5

    int-to-float v5, v6

    div-float/2addr v4, v5

    aput v4, v1, v2

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-static {v3}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v3

    invoke-interface {v2, v4, v5, v6, v3}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-interface {v2, v3, v4, v5, v1}, Ljavax/microedition/khronos/opengles/GL11;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8074

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v1, v2, v11, v3}, Ljavax/microedition/khronos/opengles/GL11;->glDeleteTextures(I[II)V

    return-void
.end method

.method public drawRect(IIII)V
    .locals 8

    const/4 v3, 0x1

    const/4 v7, 0x4

    const/4 v6, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    const/16 v0, 0x8

    new-array v0, v0, [F

    int-to-float v1, p1

    aput v1, v0, v4

    int-to-float v1, p2

    aput v1, v0, v3

    int-to-float v1, p1

    aput v1, v0, v6

    const/4 v1, 0x3

    add-int v2, p2, p4

    int-to-float v2, v2

    aput v2, v0, v1

    add-int v1, p1, p3

    int-to-float v1, v1

    aput v1, v0, v7

    const/4 v1, 0x5

    add-int v2, p2, p4

    int-to-float v2, v2

    aput v2, v0, v1

    const/4 v1, 0x6

    add-int v2, p1, p3

    int-to-float v2, v2

    aput v2, v0, v1

    const/4 v1, 0x7

    int-to-float v2, p2

    aput v2, v0, v1

    const/16 v1, 0x10

    new-array v1, v1, [F

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v4

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v2, v1, v3

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v2, v1, v6

    const/4 v2, 0x3

    aput v5, v1, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v7

    const/4 v2, 0x5

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/4 v2, 0x6

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/4 v2, 0x7

    aput v5, v1, v2

    const/16 v2, 0x8

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v3, v1, v2

    const/16 v2, 0x9

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/16 v2, 0xa

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/16 v2, 0xb

    aput v5, v1, v2

    const/16 v2, 0xc

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v3, v1, v2

    const/16 v2, 0xd

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/16 v2, 0xe

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/16 v2, 0xf

    aput v5, v1, v2

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v3, 0x8076

    invoke-interface {v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0x1406

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-interface {v2, v6, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1406

    invoke-static {v1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-interface {v0, v7, v2, v4, v1}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v6, v4, v7}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8076

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    return-void
.end method

.method public drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V
    .locals 9

    move/from16 v0, p9

    invoke-virtual {p0, v0, p4}, Ljavax/microedition/lcdui/GLGraphics;->getHAdjustForImage(II)I

    move-result v1

    add-int v1, v1, p7

    move/from16 v0, p9

    invoke-virtual {p0, v0, p5}, Ljavax/microedition/lcdui/GLGraphics;->getVAdjustForImage(II)I

    move-result v2

    add-int v2, v2, p8

    const/16 v3, 0x8

    new-array v3, v3, [F

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x2

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x3

    int-to-float v5, p5

    aput v5, v3, v4

    const/4 v4, 0x4

    int-to-float v5, p4

    aput v5, v3, v4

    const/4 v4, 0x5

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x6

    int-to-float v5, p4

    aput v5, v3, v4

    const/4 v4, 0x7

    int-to-float v5, p5

    aput v5, v3, v4

    const/16 v4, 0x8

    new-array v4, v4, [F

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v7, p2

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v7, p3

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x2

    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v7, p2

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x3

    const/high16 v6, 0x3f800000    # 1.0f

    add-int v7, p3, p5

    int-to-float v7, v7

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x4

    const/high16 v6, 0x3f800000    # 1.0f

    add-int v7, p2, p4

    int-to-float v7, v7

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x5

    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v7, p3

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x6

    const/high16 v6, 0x3f800000    # 1.0f

    add-int v7, p2, p4

    int-to-float v7, v7

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    const/4 v5, 0x7

    const/high16 v6, 0x3f800000    # 1.0f

    add-int v7, p3, p5

    int-to-float v7, v7

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v6, v7

    aput v6, v4, v5

    iget-object v5, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v5}, Ljavax/microedition/khronos/opengles/GL11;->glPushMatrix()V

    iget-object v5, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    int-to-float v1, v1

    int-to-float v2, v2

    const/4 v6, 0x0

    invoke-interface {v5, v1, v2, v6}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    if-eqz p6, :cond_0

    const/4 v1, 0x4

    if-lt p6, v1, :cond_1

    const/4 v1, 0x1

    :goto_0
    if-eqz v1, :cond_2

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    int-to-float v2, p5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    int-to-float v5, p4

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    :goto_1
    packed-switch p6, :pswitch_data_0

    :goto_2
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    neg-int v2, p4

    int-to-float v2, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    neg-int v5, p5

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    :cond_0
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Image;->getTexture()I

    move-result v5

    invoke-interface {v1, v2, v5}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-static {v3}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v3

    invoke-interface {v1, v2, v5, v6, v3}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v5, 0x0

    invoke-static {v4}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-interface {v1, v2, v3, v5, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glPopMatrix()V

    return-void

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    int-to-float v2, p4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    int-to-float v5, p5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    goto :goto_1

    :pswitch_0
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x43340000    # 180.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    goto :goto_2

    :pswitch_1
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glScalef(FFF)V

    goto :goto_2

    :pswitch_2
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x43340000    # 180.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glScalef(FFF)V

    goto/16 :goto_2

    :pswitch_3
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x42b40000    # 90.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    goto/16 :goto_2

    :pswitch_4
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x42b40000    # 90.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glScalef(FFF)V

    goto/16 :goto_2

    :pswitch_5
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x43870000    # 270.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    goto/16 :goto_2

    :pswitch_6
    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, 0x43870000    # 270.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    iget-object v1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glScalef(FFF)V

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_6
        :pswitch_3
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method public drawRoundRect(IIIIII)V
    .locals 8

    const/16 v6, 0x5a

    add-int v0, p1, p3

    sub-int v1, v0, p5

    const/4 v5, 0x0

    move-object v0, p0

    move v2, p2

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->drawArc(IIIIII)V

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p5

    move v5, p6

    move v7, v6

    invoke-virtual/range {v1 .. v7}, Ljavax/microedition/lcdui/GLGraphics;->drawArc(IIIIII)V

    add-int v0, p2, p4

    sub-int v2, v0, p6

    const/16 v5, 0xb4

    move-object v0, p0

    move v1, p1

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->drawArc(IIIIII)V

    add-int v0, p1, p3

    sub-int v1, v0, p5

    add-int v0, p2, p4

    sub-int v2, v0, p6

    const/16 v5, 0x10e

    move-object v0, p0

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->drawArc(IIIIII)V

    div-int/lit8 v0, p5, 0x2

    add-int/2addr v0, p1

    add-int v1, p1, p3

    div-int/lit8 v2, p5, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v0, p2, v1, p2}, Ljavax/microedition/lcdui/GLGraphics;->drawLine(IIII)V

    div-int/lit8 v0, p6, 0x2

    add-int/2addr v0, p2

    add-int v1, p2, p4

    div-int/lit8 v2, p6, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p0, p1, v0, p1, v1}, Ljavax/microedition/lcdui/GLGraphics;->drawLine(IIII)V

    div-int/lit8 v0, p5, 0x2

    add-int/2addr v0, p1

    add-int v1, p2, p4

    add-int v2, p1, p3

    div-int/lit8 v3, p5, 0x2

    sub-int/2addr v2, v3

    add-int v3, p2, p4

    invoke-virtual {p0, v0, v1, v2, v3}, Ljavax/microedition/lcdui/GLGraphics;->drawLine(IIII)V

    add-int v0, p1, p3

    add-int v1, p2, p4

    div-int/lit8 v2, p6, 0x2

    sub-int/2addr v1, v2

    add-int v2, p1, p3

    div-int/lit8 v3, p6, 0x2

    add-int/2addr v3, p2

    invoke-virtual {p0, v0, v1, v2, v3}, Ljavax/microedition/lcdui/GLGraphics;->drawLine(IIII)V

    return-void
.end method

.method public drawString(Ljava/lang/String;III)V
    .locals 0

    return-void
.end method

.method public fillArc(IIIIII)V
    .locals 16

    div-int/lit8 v1, p3, 0x2

    add-int v6, p1, v1

    div-int/lit8 v1, p4, 0x2

    add-int v7, p2, v1

    const/4 v1, 0x1

    if-gez p6, :cond_0

    const/4 v1, -0x1

    move/from16 v0, p6

    neg-int v0, v0

    move/from16 p6, v0

    :cond_0
    const v8, 0x3c8efa35

    const v2, 0x40490fdb    # (float)Math.PI

    move/from16 v0, p5

    int-to-float v3, v0

    mul-float/2addr v2, v3

    const/high16 v3, 0x43340000    # 180.0f

    div-float v5, v2, v3

    add-int/lit8 v2, p6, 0x1

    shl-int/lit8 v3, v2, 0x2

    new-array v9, v3, [F

    shl-int/lit8 v2, v2, 0x3

    new-array v10, v2, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, v6

    aput v4, v9, v2

    const/4 v2, 0x1

    int-to-float v4, v7

    aput v4, v9, v2

    const/4 v4, 0x2

    move-object/from16 v0, p0

    iget v2, v0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v10, v3

    const/4 v2, 0x1

    move-object/from16 v0, p0

    iget v3, v0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v10, v2

    const/4 v2, 0x2

    move-object/from16 v0, p0

    iget v3, v0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v10, v2

    const/4 v2, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v10, v2

    const/4 v3, 0x4

    const/4 v2, 0x0

    :goto_0
    move/from16 v0, p6

    if-gt v2, v0, :cond_1

    int-to-float v11, v6

    float-to-double v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    move/from16 v0, p3

    int-to-float v13, v0

    mul-float/2addr v12, v13

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    add-float/2addr v11, v12

    int-to-float v12, v7

    int-to-float v13, v1

    float-to-double v14, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v13, v14

    move/from16 v0, p4

    int-to-float v14, v0

    mul-float/2addr v13, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v13, v14

    sub-float/2addr v12, v13

    aput v11, v9, v4

    add-int/lit8 v4, v4, 0x1

    aput v12, v9, v4

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget v11, v0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    aput v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    add-float/2addr v5, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xbe2

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8078

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8076

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v5, 0x0

    invoke-static {v9}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v6

    invoke-interface {v1, v2, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x4

    const/16 v3, 0x1406

    const/4 v5, 0x0

    invoke-static {v10}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v6

    invoke-interface {v1, v2, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v2, 0x6

    const/4 v3, 0x0

    shr-int/lit8 v4, v4, 0x1

    invoke-interface {v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8076

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xbe2

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0xde1

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    move-object/from16 v0, p0

    iget-object v1, v0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v2, 0x8078

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    return-void
.end method

.method public fillRect(IIII)V
    .locals 9

    const/4 v8, 0x5

    const/4 v7, 0x2

    const/4 v6, 0x4

    const/4 v5, 0x0

    const/4 v4, 0x0

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    const/16 v0, 0x8

    new-array v0, v0, [F

    int-to-float v1, p1

    aput v1, v0, v4

    const/4 v1, 0x1

    int-to-float v2, p2

    aput v2, v0, v1

    int-to-float v1, p1

    aput v1, v0, v7

    const/4 v1, 0x3

    add-int v2, p2, p4

    int-to-float v2, v2

    aput v2, v0, v1

    add-int v1, p1, p3

    int-to-float v1, v1

    aput v1, v0, v6

    int-to-float v1, p2

    aput v1, v0, v8

    const/4 v1, 0x6

    add-int v2, p1, p3

    int-to-float v2, v2

    aput v2, v0, v1

    const/4 v1, 0x7

    add-int v2, p2, p4

    int-to-float v2, v2

    aput v2, v0, v1

    const/16 v1, 0x10

    new-array v1, v1, [F

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v4

    const/4 v2, 0x1

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v2, v1, v7

    const/4 v2, 0x3

    aput v5, v1, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v6

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v2, v1, v8

    const/4 v2, 0x6

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/4 v2, 0x7

    aput v5, v1, v2

    const/16 v2, 0x8

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v3, v1, v2

    const/16 v2, 0x9

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/16 v2, 0xa

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/16 v2, 0xb

    aput v5, v1, v2

    const/16 v2, 0xc

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v3, v1, v2

    const/16 v2, 0xd

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/16 v2, 0xe

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/16 v2, 0xf

    aput v5, v1, v2

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0x1406

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-interface {v2, v7, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1406

    invoke-static {v1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-interface {v0, v6, v2, v4, v1}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8076

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v8, v4, v6}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8076

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    return-void
.end method

.method public fillRoundRect(IIIIII)V
    .locals 8

    const/16 v6, 0x5a

    add-int v0, p1, p3

    sub-int v1, v0, p5

    const/4 v5, 0x0

    move-object v0, p0

    move v2, p2

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->fillArc(IIIIII)V

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p5

    move v5, p6

    move v7, v6

    invoke-virtual/range {v1 .. v7}, Ljavax/microedition/lcdui/GLGraphics;->fillArc(IIIIII)V

    add-int v0, p2, p4

    sub-int v2, v0, p6

    const/16 v5, 0xb4

    move-object v0, p0

    move v1, p1

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->fillArc(IIIIII)V

    add-int v0, p1, p3

    sub-int v1, v0, p5

    add-int v0, p2, p4

    sub-int v2, v0, p6

    const/16 v5, 0x10e

    move-object v0, p0

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/GLGraphics;->fillArc(IIIIII)V

    div-int/lit8 v0, p5, 0x2

    add-int/2addr v0, p1

    sub-int v1, p3, p5

    invoke-virtual {p0, v0, p2, v1, p4}, Ljavax/microedition/lcdui/GLGraphics;->fillRect(IIII)V

    div-int/lit8 v0, p6, 0x2

    add-int/2addr v0, p2

    sub-int v1, p4, p6

    invoke-virtual {p0, p1, v0, p5, v1}, Ljavax/microedition/lcdui/GLGraphics;->fillRect(IIII)V

    add-int v0, p1, p3

    div-int/lit8 v1, p5, 0x2

    sub-int/2addr v0, v1

    div-int/lit8 v1, p6, 0x2

    add-int/2addr v1, p2

    div-int/lit8 v2, p5, 0x2

    sub-int v3, p4, p6

    invoke-virtual {p0, v0, v1, v2, v3}, Ljavax/microedition/lcdui/GLGraphics;->fillRect(IIII)V

    return-void
.end method

.method public fillTriangle(IIIIII)V
    .locals 9

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v0, 0x6

    new-array v0, v0, [F

    int-to-float v1, p1

    aput v1, v0, v4

    const/4 v1, 0x1

    int-to-float v2, p2

    aput v2, v0, v1

    int-to-float v1, p3

    aput v1, v0, v7

    int-to-float v1, p4

    aput v1, v0, v8

    int-to-float v1, p5

    aput v1, v0, v5

    const/4 v1, 0x5

    int-to-float v2, p6

    aput v2, v0, v1

    const/16 v1, 0xc

    new-array v1, v1, [F

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v4

    const/4 v2, 0x1

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v2, v1, v7

    aput v6, v1, v8

    iget v2, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v2, v1, v5

    const/4 v2, 0x5

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/4 v2, 0x6

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/4 v2, 0x7

    aput v6, v1, v2

    const/16 v2, 0x8

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    aput v3, v1, v2

    const/16 v2, 0x9

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    aput v3, v1, v2

    const/16 v2, 0xa

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    aput v3, v1, v2

    const/16 v2, 0xb

    aput v6, v1, v2

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0xbe2

    invoke-interface {v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0xde1

    invoke-interface {v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v3, 0x8078

    invoke-interface {v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v3, 0x8076

    invoke-interface {v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    iget-object v2, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v3, 0x1406

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-interface {v2, v7, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1406

    invoke-static {v1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-interface {v0, v5, v2, v4, v1}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, v5, v4, v8}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8076

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xbe2

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const v1, 0x8078

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    return-void
.end method

.method public getBlueComponent()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    float-to-int v0, v0

    return v0
.end method

.method public getClipHeight()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    return v0
.end method

.method public getClipWidth()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    return v0
.end method

.method public getClipX()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    return v0
.end method

.method public getClipY()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    return v0
.end method

.method public getColor()I
    .locals 3

    const/high16 v2, 0x437f0000    # 255.0f

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x10

    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x0

    or-int/2addr v0, v1

    return v0
.end method

.method public getGl()Ljavax/microedition/khronos/opengles/GL11;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    return-object v0
.end method

.method public getGreenComponent()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    float-to-int v0, v0

    return v0
.end method

.method public getRedComponent()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    float-to-int v0, v0

    return v0
.end method

.method public setClip(IIII)V
    .locals 5

    iput p1, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    iput p2, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    iput p3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    iput p4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget v1, p0, Ljavax/microedition/lcdui/GLGraphics;->clipX:I

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v2

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipY:I

    sub-int/2addr v2, v3

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    sub-int/2addr v2, v3

    iget v3, p0, Ljavax/microedition/lcdui/GLGraphics;->clipW:I

    iget v4, p0, Ljavax/microedition/lcdui/GLGraphics;->clipH:I

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glScissor(IIII)V

    iget-object v0, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0xc11

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    return-void
.end method

.method public setColor(I)V
    .locals 3

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x0

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {p0, v0, v1, v2}, Ljavax/microedition/lcdui/GLGraphics;->setColor(III)V

    return-void
.end method

.method public setColor(III)V
    .locals 2

    const/high16 v1, 0x437f0000    # 255.0f

    int-to-float v0, p1

    div-float/2addr v0, v1

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->red:F

    int-to-float v0, p2

    div-float/2addr v0, v1

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->green:F

    int-to-float v0, p3

    div-float/2addr v0, v1

    iput v0, p0, Ljavax/microedition/lcdui/GLGraphics;->blue:F

    return-void
.end method

.method protected setGl(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 1

    iput-object p1, p0, Ljavax/microedition/lcdui/GLGraphics;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget-boolean v0, p0, Ljavax/microedition/lcdui/GLGraphics;->renderModeDecided:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Ljavax/microedition/lcdui/GLGraphics;->setUpGLRenderMode()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljavax/microedition/lcdui/GLGraphics;->renderModeDecided:Z

    :cond_0
    invoke-direct {p0}, Ljavax/microedition/lcdui/GLGraphics;->init()V

    return-void
.end method
