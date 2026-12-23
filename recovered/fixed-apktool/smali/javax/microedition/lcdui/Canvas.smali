.class public abstract Ljavax/microedition/lcdui/Canvas;
.super Ljavax/microedition/lcdui/Displayable;


# static fields
.field public static final DOWN:I = 0x14

.field public static final EVENT_KEY_PRESSED:I = 0x0

.field public static final EVENT_KEY_RELEASED:I = 0x1

.field public static final EVENT_KEY_REPEATED:I = 0x2

.field public static final FIRE:I = 0x17

.field public static final GAME_A:I = 0x1d

.field public static final GAME_B:I = 0x1e

.field public static final GAME_C:I = 0x1f

.field public static final GAME_D:I = 0x20

.field public static final KEY_NUM0:I = 0x7

.field public static final KEY_NUM1:I = 0x8

.field public static final KEY_NUM2:I = 0x9

.field public static final KEY_NUM3:I = 0xa

.field public static final KEY_NUM4:I = 0xb

.field public static final KEY_NUM5:I = 0xc

.field public static final KEY_NUM6:I = 0xd

.field public static final KEY_NUM7:I = 0xe

.field public static final KEY_NUM8:I = 0xf

.field public static final KEY_NUM9:I = 0x10

.field public static final KEY_POUND:I = 0x12

.field public static final KEY_STAR:I = 0x11

.field public static final LEFT:I = 0x15

.field public static final RIGHT:I = 0x16

.field public static final UP:I = 0x13


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/lcdui/Displayable;-><init>()V

    return-void
.end method


# virtual methods
.method public getGameAction(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return p1

    :pswitch_1
    const/16 p1, 0x13

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x14

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x15

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x16

    goto :goto_0

    :pswitch_5
    const/16 p1, 0x17

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public final isGLReady()Z
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/DCSurfaceView;->isGraphicsContextReady()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected keyEventWithChars(II[C)V
    .locals 0

    return-void
.end method

.method protected keyPressed(I)V
    .locals 0

    return-void
.end method

.method protected keyReleased(I)V
    .locals 0

    return-void
.end method

.method protected keyRepeated(I)V
    .locals 0

    return-void
.end method

.method public final makeGl()Z
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/DCSurfaceView;->createGraphicsContext()V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected pointerDragged(II)V
    .locals 0

    return-void
.end method

.method protected pointerPressed(II)V
    .locals 0

    return-void
.end method

.method protected pointerReleased(II)V
    .locals 0

    return-void
.end method

.method public final releaseGL()V
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/DCSurfaceView;->destroyGraphicsContext()V

    :cond_0
    return-void
.end method

.method public final repaint()V
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Canvas;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/DCSurfaceView;->doDraw()V

    :cond_0
    return-void
.end method

.method public final serviceRepaints()V
    .locals 0

    return-void
.end method
