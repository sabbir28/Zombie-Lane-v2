.class public Ljavax/microedition/lcdui/DCSurfaceView;
.super Landroid/opengl/GLSurfaceView;

# interfaces
.implements Ljavax/microedition/lcdui/IDCView;
.implements Landroid/view/View$OnTouchListener;


# static fields
.field private static lastGestureEventAt:J

.field private static mScalefactor:I

.field public static scaleDelta:I


# instance fields
.field private T:Ljava/lang/String;

.field private aKeyData:Landroid/view/KeyCharacterMap$KeyData;

.field private c:Landroid/graphics/Canvas;

.field displayable:Ljavax/microedition/lcdui/Displayable;

.field private glReady:Z

.field private initDistance:F

.field private inputChars:[C

.field private mRenderer:Ljavax/microedition/lcdui/DCRenderer;

.field private surfaceIsReady:Z

.field private zoomingIn:Z

.field private zoomingOut:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    sput v2, Ljavax/microedition/lcdui/DCSurfaceView;->scaleDelta:I

    const-wide/16 v0, 0x0

    sput-wide v0, Ljavax/microedition/lcdui/DCSurfaceView;->lastGestureEventAt:J

    sput v2, Ljavax/microedition/lcdui/DCSurfaceView;->mScalefactor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljavax/microedition/lcdui/Displayable;)V
    .locals 8

    const/4 v7, 0x1

    const/16 v1, 0x8

    const/4 v5, 0x0

    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->c:Landroid/graphics/Canvas;

    const-string v0, "Pinch"

    iput-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->T:Ljava/lang/String;

    iput-boolean v5, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingIn:Z

    iput-boolean v5, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingOut:Z

    iput-object p2, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    new-array v0, v7, [C

    iput-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->inputChars:[C

    new-instance v0, Landroid/view/KeyCharacterMap$KeyData;

    invoke-direct {v0}, Landroid/view/KeyCharacterMap$KeyData;-><init>()V

    iput-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->aKeyData:Landroid/view/KeyCharacterMap$KeyData;

    move-object v0, p0

    move v2, v1

    move v3, v1

    move v4, v1

    move v6, v5

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/DCSurfaceView;->setEGLConfigChooser(IIIIII)V

    invoke-virtual {p0}, Ljavax/microedition/lcdui/DCSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, v7}, Landroid/view/SurfaceHolder;->setFormat(I)V

    new-instance v0, Ljavax/microedition/lcdui/DCRenderer;

    invoke-direct {v0, p1, p2}, Ljavax/microedition/lcdui/DCRenderer;-><init>(Landroid/content/Context;Ljavax/microedition/lcdui/Displayable;)V

    iput-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->mRenderer:Ljavax/microedition/lcdui/DCRenderer;

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->mRenderer:Ljavax/microedition/lcdui/DCRenderer;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/DCSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    invoke-virtual {p0, v5}, Ljavax/microedition/lcdui/DCSurfaceView;->setRenderMode(I)V

    invoke-virtual {p0, p0}, Ljavax/microedition/lcdui/DCSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private callKeyEventWithChars(Landroid/view/KeyEvent;I)V
    .locals 4

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->aKeyData:Landroid/view/KeyCharacterMap$KeyData;

    invoke-virtual {p1, v0}, Landroid/view/KeyEvent;->getKeyData(Landroid/view/KeyCharacterMap$KeyData;)Z

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->aKeyData:Landroid/view/KeyCharacterMap$KeyData;

    iget-object v0, v0, Landroid/view/KeyCharacterMap$KeyData;->meta:[C

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    :cond_0
    const/16 v1, 0x39

    if-eq p2, v1, :cond_1

    const/16 v1, 0x3a

    if-eq p2, v1, :cond_1

    const/16 v1, 0x3b

    if-eq p2, v1, :cond_1

    const/16 v1, 0x3c

    if-eq p2, v1, :cond_1

    const/16 v1, 0x42

    if-eq p2, v1, :cond_1

    const/16 v1, 0x19

    if-eq p2, v1, :cond_1

    const/16 v1, 0x18

    if-eq p2, v1, :cond_1

    const/16 v1, 0x17

    if-eq p2, v1, :cond_1

    const/16 v1, 0x14

    if-eq p2, v1, :cond_1

    const/16 v1, 0x15

    if-eq p2, v1, :cond_1

    const/16 v1, 0x16

    if-eq p2, v1, :cond_1

    const/16 v1, 0x13

    if-eq p2, v1, :cond_1

    const/4 v1, 0x4

    if-eq p2, v1, :cond_1

    const/16 v1, 0x43

    if-eq p2, v1, :cond_1

    const/16 v1, 0x52

    if-eq p2, v1, :cond_1

    const/4 v1, 0x5

    if-eq p2, v1, :cond_1

    const/16 v1, 0x1b

    if-eq p2, v1, :cond_1

    const/16 v1, 0x50

    if-eq p2, v1, :cond_1

    iget-object v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->inputChars:[C

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v3

    aget-char v0, v0, v3

    aput-char v0, v1, v2

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-direct {p0, p1}, Ljavax/microedition/lcdui/DCSurfaceView;->getEventType(Landroid/view/KeyEvent;)I

    move-result v1

    iget-object v2, p0, Ljavax/microedition/lcdui/DCSurfaceView;->inputChars:[C

    invoke-virtual {v0, p2, v1, v2}, Ljavax/microedition/lcdui/Displayable;->keyEventWithChars(II[C)V

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-direct {p0, p1}, Ljavax/microedition/lcdui/DCSurfaceView;->getEventType(Landroid/view/KeyEvent;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2}, Ljavax/microedition/lcdui/Displayable;->keyEventWithChars(II[C)V

    goto :goto_0
.end method

.method private createGL()V
    .locals 0

    return-void
.end method

.method private destroyGL()V
    .locals 0

    return-void
.end method

.method public static disableDrag()Z
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Ljavax/microedition/lcdui/DCSurfaceView;->lastGestureEventAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x190

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private getDistance(Landroid/view/MotionEvent;)F
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/compat/Compat;->sqrt(F)F

    move-result v0

    return v0
.end method

.method private getEventType(Landroid/view/KeyEvent;)I
    .locals 1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :pswitch_0
    const/4 v0, 0x0

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public createGraphicsContext()V
    .locals 0

    return-void
.end method

.method public destroyGraphicsContext()V
    .locals 0

    invoke-virtual {p0}, Ljavax/microedition/lcdui/DCSurfaceView;->onPause()V

    return-void
.end method

.method public doDraw()V
    .locals 1

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->isGLReady()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/DCSurfaceView;->onDraw(Ljavax/microedition/khronos/opengles/GL11;)V

    :cond_0
    return-void
.end method

.method public doRequestRender()V
    .locals 0

    invoke-virtual {p0}, Ljavax/microedition/lcdui/DCSurfaceView;->requestRender()V

    return-void
.end method

.method public getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;
    .locals 1

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    return-object v0
.end method

.method public isGraphicsContextReady()Z
    .locals 1

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->isGLReady()Z

    move-result v0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    invoke-static {}, Ljavax/microedition/lcdui/GLGraphics;->getInstance()Ljavax/microedition/lcdui/GLGraphics;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/GLGraphics;->setCanvas(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Displayable;->paint(Ljavax/microedition/lcdui/GLGraphics;)V

    return-void
.end method

.method protected onDraw(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 2

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Ljavax/microedition/lcdui/GLGraphics;->getInstance()Ljavax/microedition/lcdui/GLGraphics;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/GLGraphics;->setGl(Ljavax/microedition/khronos/opengles/GL11;)V

    iget-object v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v1, v0}, Ljavax/microedition/lcdui/Displayable;->paint(Ljavax/microedition/lcdui/GLGraphics;)V

    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL11;->glPopMatrix()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x4f

    if-eq p1, v1, :cond_0

    const/16 v1, 0x55

    if-eq p1, v1, :cond_0

    const/16 v1, 0x56

    if-eq p1, v1, :cond_0

    const/16 v1, 0x5a

    if-eq p1, v1, :cond_0

    const/16 v1, 0x57

    if-eq p1, v1, :cond_0

    const/16 v1, 0x58

    if-eq p1, v1, :cond_0

    const/16 v1, 0x59

    if-ne p1, v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v1, p1}, Ljavax/microedition/lcdui/Displayable;->keyPressed(I)V

    invoke-direct {p0, p2, p1}, Ljavax/microedition/lcdui/DCSurfaceView;->callKeyEventWithChars(Landroid/view/KeyEvent;I)V

    const/16 v1, 0x18

    if-eq p1, v1, :cond_0

    const/16 v1, 0x19

    if-eq p1, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x4f

    if-eq p1, v0, :cond_0

    const/16 v0, 0x55

    if-eq p1, v0, :cond_0

    const/16 v0, 0x56

    if-eq p1, v0, :cond_0

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_0

    const/16 v0, 0x57

    if-eq p1, v0, :cond_0

    const/16 v0, 0x58

    if-eq p1, v0, :cond_0

    const/16 v0, 0x59

    if-ne p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v0, p1}, Ljavax/microedition/lcdui/Displayable;->keyReleased(I)V

    invoke-direct {p0, p2, p1}, Ljavax/microedition/lcdui/DCSurfaceView;->callKeyEventWithChars(Landroid/view/KeyEvent;I)V

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    :goto_0
    const-wide/16 v0, 0xf

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return v4

    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    invoke-direct {p0, p2}, Ljavax/microedition/lcdui/DCSurfaceView;->getDistance(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->initDistance:F

    goto :goto_0

    :cond_2
    sput-boolean v3, Lcom/dchoc/idead/isometric/IsometricScene;->FORCE_GESTURE_EVENT:Z

    invoke-direct {p0, p2}, Ljavax/microedition/lcdui/DCSurfaceView;->getDistance(Landroid/view/MotionEvent;)F

    move-result v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Ljavax/microedition/lcdui/DCSurfaceView;->lastGestureEventAt:J

    sget v1, Lcom/dchoc/idead/tuner/Tuner;->TOUCH_DRAG_THRESHOLD:I

    int-to-float v1, v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    float-to-int v0, v0

    int-to-float v0, v0

    iget v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->initDistance:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    shr-int/lit8 v1, v0, 0x5

    sput v1, Ljavax/microedition/lcdui/DCSurfaceView;->scaleDelta:I

    sget v1, Ljavax/microedition/lcdui/DCSurfaceView;->mScalefactor:I

    if-le v1, v0, :cond_4

    iget-boolean v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingIn:Z

    if-eqz v1, :cond_3

    invoke-direct {p0, p2}, Ljavax/microedition/lcdui/DCSurfaceView;->getDistance(Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->initDistance:F

    :cond_3
    iput-boolean v3, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingOut:Z

    iput-boolean v4, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingIn:Z

    :goto_2
    sput v0, Ljavax/microedition/lcdui/DCSurfaceView;->mScalefactor:I

    goto :goto_0

    :cond_4
    iget-boolean v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingOut:Z

    if-eqz v1, :cond_5

    invoke-direct {p0, p2}, Ljavax/microedition/lcdui/DCSurfaceView;->getDistance(Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, p0, Ljavax/microedition/lcdui/DCSurfaceView;->initDistance:F

    :cond_5
    iput-boolean v3, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingIn:Z

    iput-boolean v4, p0, Ljavax/microedition/lcdui/DCSurfaceView;->zoomingOut:Z

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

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

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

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

    iget-object v0, p0, Ljavax/microedition/lcdui/DCSurfaceView;->displayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/lcdui/Displayable;->pointerDragged(II)V

    :cond_2
    const-wide/16 v0, 0xf

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v3

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/opengl/GLSurfaceView;->onWindowFocusChanged(Z)V

    return-void
.end method
