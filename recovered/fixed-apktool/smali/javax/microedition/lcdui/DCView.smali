.class public Ljavax/microedition/lcdui/DCView;
.super Landroid/view/View;

# interfaces
.implements Ljavax/microedition/lcdui/IDCView;


# instance fields
.field private displayable:Ljavax/microedition/lcdui/Displayable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljavax/microedition/lcdui/Displayable;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    return-void
.end method


# virtual methods
.method public createGraphicsContext()V
    .locals 0

    return-void
.end method

.method public destroyGraphicsContext()V
    .locals 0

    return-void
.end method

.method public doDraw()V
    .locals 0

    invoke-virtual {p0}, Ljavax/microedition/lcdui/DCView;->postInvalidate()V

    return-void
.end method

.method public doRequestRender()V
    .locals 0

    return-void
.end method

.method public getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isGraphicsContextReady()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    invoke-static {}, Ljavax/microedition/lcdui/GLGraphics;->getInstance()Ljavax/microedition/lcdui/GLGraphics;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/GLGraphics;->setCanvas(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Displayable;->paint(Ljavax/microedition/lcdui/GLGraphics;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/Displayable;->keyPressed(I)V

    const/4 v0, 0x1

    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/Displayable;->keyReleased(I)V

    const/4 v0, 0x1

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/lcdui/Displayable;->pointerPressed(II)V

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/lcdui/Displayable;->pointerReleased(II)V

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Ljavax/microedition/lcdui/DCView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/lcdui/Displayable;->pointerDragged(II)V

    :cond_2
    return v3
.end method
