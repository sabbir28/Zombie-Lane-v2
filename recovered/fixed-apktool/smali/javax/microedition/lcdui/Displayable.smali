.class public abstract Ljavax/microedition/lcdui/Displayable;
.super Ljava/lang/Object;


# static fields
.field protected static view:Ljavax/microedition/lcdui/DCSurfaceView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static destroyView()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    return-void
.end method

.method public static getView()Ljavax/microedition/lcdui/IDCView;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    return-object v0
.end method


# virtual methods
.method protected getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/DCSurfaceView;->getGraphicsContext()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getHeight()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getWidth()I

    move-result v0

    return v0
.end method

.method protected abstract keyEventWithChars(II[C)V
.end method

.method protected abstract keyPressed(I)V
.end method

.method protected abstract keyReleased(I)V
.end method

.method protected abstract keyRepeated(I)V
.end method

.method protected abstract paint(Ljavax/microedition/lcdui/GLGraphics;)V
.end method

.method protected abstract pointerDragged(II)V
.end method

.method protected abstract pointerPressed(II)V
.end method

.method protected abstract pointerReleased(II)V
.end method

.method protected setView(Ljavax/microedition/midlet/MIDlet;)V
    .locals 2

    const/4 v1, 0x1

    packed-switch v1, :pswitch_data_0

    :goto_0
    :pswitch_0
    sget-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    sget-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    return-void

    :pswitch_1
    new-instance v0, Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-direct {v0, p1, p0}, Ljavax/microedition/lcdui/DCSurfaceView;-><init>(Landroid/content/Context;Ljavax/microedition/lcdui/Displayable;)V

    sput-object v0, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
