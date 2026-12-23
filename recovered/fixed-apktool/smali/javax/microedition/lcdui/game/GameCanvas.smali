.class public abstract Ljavax/microedition/lcdui/game/GameCanvas;
.super Ljavax/microedition/lcdui/Canvas;


# direct methods
.method protected constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/lcdui/Canvas;-><init>()V

    return-void
.end method


# virtual methods
.method public flushGraphics()V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public flushGraphics(IIII)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getGraphics()Ljavax/microedition/lcdui/Graphics;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFullScreenMode(Z)V
    .locals 0

    return-void
.end method
