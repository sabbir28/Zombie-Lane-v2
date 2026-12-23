.class public Lcom/dchoc/opengl/OGLHelpers;
.super Ljava/lang/Object;


# static fields
.field public static final BLEND_MODE_ADD:I = 0x1

.field public static final BLEND_MODE_ALPHA:I = 0x3

.field public static final BLEND_MODE_DEFAULT:I = 0x0

.field public static final BLEND_MODE_SUB:I = 0x2

.field public static final COLOR_MODE_ADD:I = 0x0

.field public static final COLOR_MODE_ADD_SUB:I = 0x2

.field public static final COLOR_MODE_SUB:I = 0x1

.field private static smColorBufferEnabled:Z

.field private static smGradientBufferEnabled:Z

.field private static smNativeColors:Ljava/lang/Object;

.field private static smNativeCoordinates:Ljava/lang/Object;

.field private static smNativeGradients:Ljava/lang/Object;

.field private static smNativeVertices:Ljava/lang/Object;

.field private static smTextureBufferEnabled:Z

.field private static smVertexBufferEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v1, 0x20

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smVertexBufferEnabled:Z

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smTextureBufferEnabled:Z

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smColorBufferEnabled:Z

    const/16 v0, 0x200

    invoke-static {v0}, Lcom/dchoc/opengl/BufferUtils;->createFloatBuffer(I)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeVertices:Ljava/lang/Object;

    invoke-static {v1}, Lcom/dchoc/opengl/BufferUtils;->createFloatBuffer(I)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeCoordinates:Ljava/lang/Object;

    invoke-static {v1}, Lcom/dchoc/opengl/BufferUtils;->createFloatBuffer(I)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeColors:Ljava/lang/Object;

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/dchoc/opengl/BufferUtils;->createFloatBuffer(I)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeGradients:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindTexture(Ljavax/microedition/khronos/opengles/GL11;Lcom/dchoc/opengl/OGLTexture;)V
    .locals 2

    const/16 v1, 0xde1

    if-eqz p1, :cond_0

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    invoke-virtual {p1}, Lcom/dchoc/opengl/OGLTexture;->getID()I

    move-result v0

    invoke-interface {p0, v1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    :goto_0
    return-void

    :cond_0
    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    goto :goto_0
.end method

.method public static clearBuffers(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 4

    const/4 v3, 0x0

    sget-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smVertexBufferEnabled:Z

    if-eqz v0, :cond_0

    const v0, 0x8074

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    sput-boolean v3, Lcom/dchoc/opengl/OGLHelpers;->smVertexBufferEnabled:Z

    :cond_0
    sget-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smTextureBufferEnabled:Z

    if-eqz v0, :cond_1

    const v0, 0x8078

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    sput-boolean v3, Lcom/dchoc/opengl/OGLHelpers;->smTextureBufferEnabled:Z

    :cond_1
    sget-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smColorBufferEnabled:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x2300

    const/16 v1, 0x2200

    const/16 v2, 0x1e01

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    sput-boolean v3, Lcom/dchoc/opengl/OGLHelpers;->smColorBufferEnabled:Z

    :cond_2
    sget-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smGradientBufferEnabled:Z

    if-eqz v0, :cond_3

    const v0, 0x8076

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    sput-boolean v3, Lcom/dchoc/opengl/OGLHelpers;->smGradientBufferEnabled:Z

    :cond_3
    return-void
.end method

.method public static color(Ljavax/microedition/khronos/opengles/GL11;FFFF)V
    .locals 0

    invoke-interface {p0, p1, p2, p3, p4}, Ljavax/microedition/khronos/opengles/GL11;->glColor4f(FFFF)V

    return-void
.end method

.method public static drawLines(Ljavax/microedition/khronos/opengles/GL11;IIZ)V
    .locals 1

    if-eqz p3, :cond_0

    const/4 v0, 0x3

    invoke-interface {p0, v0, p1, p2}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    :goto_0
    return-void

    :cond_0
    const/16 v0, 0xb20

    invoke-interface {p0, v0, p1, p2}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    goto :goto_0
.end method

.method public static drawTriangles(Ljavax/microedition/khronos/opengles/GL11;IIZ)V
    .locals 1

    if-eqz p3, :cond_0

    const/4 v0, 0x5

    invoke-interface {p0, v0, p1, p2}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x4

    invoke-interface {p0, v0, p1, p2}, Ljavax/microedition/khronos/opengles/GL11;->glDrawArrays(III)V

    goto :goto_0
.end method

.method public static popMatrix(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 0

    invoke-interface {p0}, Ljavax/microedition/khronos/opengles/GL11;->glPopMatrix()V

    return-void
.end method

.method public static pushMatrix(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 0

    invoke-interface {p0}, Ljavax/microedition/khronos/opengles/GL11;->glPushMatrix()V

    return-void
.end method

.method public static rotate(Ljavax/microedition/khronos/opengles/GL11;FFFF)V
    .locals 0

    invoke-interface {p0, p1, p2, p3, p4}, Ljavax/microedition/khronos/opengles/GL11;->glRotatef(FFFF)V

    return-void
.end method

.method public static scale(Ljavax/microedition/khronos/opengles/GL11;FFF)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Ljavax/microedition/khronos/opengles/GL11;->glScalef(FFF)V

    return-void
.end method

.method public static setAlphaBlending(Ljavax/microedition/khronos/opengles/GL11;F)V
    .locals 4

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-interface {p0, v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    const/16 v0, 0x2300

    const/16 v1, 0x2200

    const/16 v2, 0x2100

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    invoke-static {p0, v3, v3, v3, p1}, Lcom/dchoc/opengl/OGLHelpers;->color(Ljavax/microedition/khronos/opengles/GL11;FFFF)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smColorBufferEnabled:Z

    return-void
.end method

.method public static setBlending(Ljavax/microedition/khronos/opengles/GL11;Z)V
    .locals 1

    const/16 v0, 0xbe2

    if-eqz p1, :cond_0

    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    :goto_0
    return-void

    :cond_0
    invoke-interface {p0, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    goto :goto_0
.end method

.method public static setColorBuffer(Ljavax/microedition/khronos/opengles/GL11;[FI)V
    .locals 6

    const/4 v5, 0x1

    const v4, 0x8571

    const/16 v3, 0x2300

    sget-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeColors:Ljava/lang/Object;

    check-cast v0, Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    const/16 v1, 0x2200

    const v2, 0x8570

    invoke-interface {p0, v3, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    const v1, 0x8581

    const v2, 0x8576

    invoke-interface {p0, v3, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    const v1, 0x8591

    const/16 v2, 0x300

    invoke-interface {p0, v3, v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    const/16 v1, 0x2201

    invoke-interface {p0, v3, v1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvfv(IILjava/nio/FloatBuffer;)V

    if-nez p2, :cond_1

    const/16 v0, 0x104

    invoke-interface {p0, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    :cond_0
    :goto_0
    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-interface {p0, v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    sput-boolean v5, Lcom/dchoc/opengl/OGLHelpers;->smColorBufferEnabled:Z

    return-void

    :cond_1
    if-ne p2, v5, :cond_2

    const v0, 0x84e7

    invoke-interface {p0, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    const v0, 0x8574

    invoke-interface {p0, v3, v4, v0}, Ljavax/microedition/khronos/opengles/GL11;->glTexEnvi(III)V

    goto :goto_0
.end method

.method public static setGradientBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V
    .locals 4

    sget-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeGradients:Ljava/lang/Object;

    check-cast v0, Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    const v1, 0x8076

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    const/4 v1, 0x4

    const/16 v2, 0x1406

    const/4 v3, 0x0

    invoke-interface {p0, v1, v2, v3, v0}, Ljavax/microedition/khronos/opengles/GL11;->glColorPointer(IIILjava/nio/Buffer;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smGradientBufferEnabled:Z

    return-void
.end method

.method public static setTextureBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V
    .locals 4

    sget-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeCoordinates:Ljava/lang/Object;

    check-cast v0, Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    const v1, 0x8078

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    invoke-interface {p0, v1, v2, v3, v0}, Ljavax/microedition/khronos/opengles/GL11;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smTextureBufferEnabled:Z

    return-void
.end method

.method public static setVertexBuffer(Ljavax/microedition/khronos/opengles/GL11;[F)V
    .locals 4

    sget-object v0, Lcom/dchoc/opengl/OGLHelpers;->smNativeVertices:Ljava/lang/Object;

    check-cast v0, Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    const v1, 0x8074

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    invoke-interface {p0, v1, v2, v3, v0}, Ljavax/microedition/khronos/opengles/GL11;->glVertexPointer(IIILjava/nio/Buffer;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/opengl/OGLHelpers;->smVertexBufferEnabled:Z

    return-void
.end method

.method public static translate(Ljavax/microedition/khronos/opengles/GL11;FFF)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Ljavax/microedition/khronos/opengles/GL11;->glTranslatef(FFF)V

    return-void
.end method
