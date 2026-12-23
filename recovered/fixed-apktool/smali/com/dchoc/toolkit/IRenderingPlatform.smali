.class public interface abstract Lcom/dchoc/toolkit/IRenderingPlatform;
.super Ljava/lang/Object;


# static fields
.field public static final BOTTOM:I = 0x20

.field public static final FILTER_ANTI_ALIAS_PRIMITIVES:I = 0x2

.field public static final FILTER_BILINEAR:I = 0x1

.field public static final HCENTER:I = 0x1

.field public static final LEFT:I = 0x4

.field public static final NEUTRAL_COLOR:I = -0x7f7f80

.field public static final NO_SCALING:I = 0x400

.field public static final RENDER_MODE_ADD:I = 0x1

.field public static final RENDER_MODE_NORMAL:I = 0x0

.field public static final RENDER_MODE_SUB:I = 0x2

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


# virtual methods
.method public abstract clipRect(IIII)V
.end method

.method public abstract disableAllEffects()V
.end method

.method public abstract drawImage(Lcom/dchoc/toolkit/DChocImage;IIII)V
.end method

.method public abstract drawLine(IIII)V
.end method

.method public abstract drawRect(IIII)V
.end method

.method public abstract fillBezier([III)V
.end method

.method public abstract fillEllipse(IIII)V
.end method

.method public abstract fillPolygon([III)V
.end method

.method public abstract fillRect(IIII)V
.end method

.method public abstract fillTriangle(IIIIII)V
.end method

.method public abstract getBlurHeight()I
.end method

.method public abstract getBlurWidth()I
.end method

.method public abstract getClipHeight()I
.end method

.method public abstract getClipWidth()I
.end method

.method public abstract getClipX()I
.end method

.method public abstract getClipY()I
.end method

.method public abstract getColor()I
.end method

.method public abstract getColorModification()I
.end method

.method public abstract getFilters()I
.end method

.method public abstract getGraphicsContext()Ljavax/microedition/lcdui/Graphics;
.end method

.method public abstract getPivotX()I
.end method

.method public abstract getPivotY()I
.end method

.method public abstract getRenderMode()I
.end method

.method public abstract getRotation()I
.end method

.method public abstract getScaleHeight()I
.end method

.method public abstract getScaleWidth()I
.end method

.method public abstract isFilterEnabled(I)Z
.end method

.method public abstract isFrameUpToDate(Lcom/dchoc/toolkit/DChocImage;)Z
.end method

.method public abstract makeImageTransparent(Lcom/dchoc/toolkit/DChocImage;II)V
.end method

.method public abstract platformBeginFrame(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract platformEndFrame()V
.end method

.method public abstract popParameters()V
.end method

.method public abstract pushParameters()V
.end method

.method public abstract setBlur(II)V
.end method

.method public abstract setClip(IIII)V
.end method

.method public abstract setColor(I)V
.end method

.method public abstract setColor(IIII)V
.end method

.method public abstract setColorARGB(I)V
.end method

.method public abstract setColorKey(I)V
.end method

.method public abstract setColorModification(I)V
.end method

.method public abstract setColorModification(IIII)V
.end method

.method public abstract setFiltering(IZ)V
.end method

.method public abstract setFilters(I)V
.end method

.method public abstract setGraphicsContext(Lcom/dchoc/toolkit/DChocImage;)V
.end method

.method public abstract setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract setPivot(II)V
.end method

.method public abstract setRenderMode(I)V
.end method

.method public abstract setRotation(I)V
.end method

.method public abstract setScale(II)V
.end method
