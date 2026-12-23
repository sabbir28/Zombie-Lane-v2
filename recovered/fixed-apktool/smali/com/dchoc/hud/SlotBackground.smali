.class public final Lcom/dchoc/hud/SlotBackground;
.super Lcom/dchoc/hud/HUDObject;


# direct methods
.method public constructor <init>(IIII)V
    .locals 1

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/hud/SlotBackground;->setSizes(IIII)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 4

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/hud/SlotBackground;->setSizes(IIII)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V
    .locals 1

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/SlotBackground;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    invoke-virtual {p0, p2}, Lcom/dchoc/hud/SlotBackground;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 7

    const/4 v6, 0x0

    const/16 v5, -0x514

    const/16 v4, -0xb2b

    const v0, -0x7fc0c3d5

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v0, -0x1c6096

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    add-int/lit8 v2, v2, -0x4

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    add-int/lit8 v3, v3, -0x4

    div-int/lit8 v3, v3, 0x2

    invoke-static {v0, v1, v2, v3, v6}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    add-int/lit8 v2, v2, -0x4

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    add-int/lit8 v3, v3, -0x4

    div-int/lit8 v3, v3, 0x2

    invoke-static {v0, v1, v2, v3, v6}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    return-void
.end method

.method public drawAlpha()V
    .locals 7

    const v6, 0x33fffaec    # 1.1920005E-7f

    const v5, 0x33fff4d5

    const/4 v4, 0x0

    const v0, 0x333f3c2b

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v0, 0x33e39f6a

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    add-int/lit8 v2, v2, -0x4

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    add-int/lit8 v3, v3, -0x4

    div-int/lit8 v3, v3, 0x2

    invoke-static {v0, v1, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getX()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/dchoc/hud/SlotBackground;->getY()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/SlotBackground;->mWidth:I

    add-int/lit8 v2, v2, -0x4

    iget v3, p0, Lcom/dchoc/hud/SlotBackground;->mHeight:I

    add-int/lit8 v3, v3, -0x4

    div-int/lit8 v3, v3, 0x2

    invoke-static {v0, v1, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    return-void
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method
