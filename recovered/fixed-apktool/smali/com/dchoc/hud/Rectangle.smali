.class public final Lcom/dchoc/hud/Rectangle;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final COLOR_DELIMITER:I = 0xbdaa74

.field public static final COLOR_LINE_IN_COLLECTION_ITEM:I = 0xd5ba9e

.field public static final COLOR_SEMITRANSPARENT_GREEN:I = -0x7f9f00a0

.field public static final COLOR_SEMITRANSPARENT_RED:I = -0x7f009fa0


# instance fields
.field private mColor:I


# direct methods
.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/Rectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    invoke-virtual {p0, p2}, Lcom/dchoc/hud/Rectangle;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iput p3, p0, Lcom/dchoc/hud/Rectangle;->mColor:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/hud/Rectangle;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/Rectangle;->mColor:I

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/Rectangle;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/Rectangle;->getY()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/Rectangle;->mWidth:I

    iget v3, p0, Lcom/dchoc/hud/Rectangle;->mHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    :cond_0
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
