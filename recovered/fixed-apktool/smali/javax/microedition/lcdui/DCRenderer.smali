.class public Ljavax/microedition/lcdui/DCRenderer;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljavax/microedition/lcdui/DCRenderer$Texture;
    }
.end annotation


# static fields
.field private static _height:I

.field private static mGL:Ljavax/microedition/khronos/opengles/GL;

.field public static mGLReady:Z

.field public static mLoadingComplete:Z

.field public static smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue",
            "<",
            "Lcom/dchoc/opengl/OGLTexture;",
            ">;"
        }
    .end annotation
.end field

.field public static smDrawLoadingScreen:Z

.field public static smFrameCounter:I

.field public static smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue",
            "<",
            "Lcom/dchoc/opengl/OGLTexture;",
            ">;"
        }
    .end annotation
.end field

.field public static smProcessingTexturesLock:Ljava/lang/Object;

.field public static smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue",
            "<",
            "Lcom/dchoc/opengl/OGLTexture;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private _width:I

.field private mContext:Landroid/content/Context;

.field private mDisplayable:Ljavax/microedition/lcdui/Displayable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    sput-boolean v1, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    sput-boolean v1, Ljavax/microedition/lcdui/DCRenderer;->mLoadingComplete:Z

    sput-boolean v1, Ljavax/microedition/lcdui/DCRenderer;->smDrawLoadingScreen:Z

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/DCRenderer;->smProcessingTexturesLock:Ljava/lang/Object;

    sput v1, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljavax/microedition/lcdui/Displayable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljavax/microedition/lcdui/DCRenderer;->mContext:Landroid/content/Context;

    iput-object p2, p0, Ljavax/microedition/lcdui/DCRenderer;->mDisplayable:Ljavax/microedition/lcdui/Displayable;

    return-void
.end method

.method public static getGL()Ljavax/microedition/khronos/opengles/GL;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->mGL:Ljavax/microedition/khronos/opengles/GL;

    return-object v0
.end method

.method public static getSurfaceHeight()I
    .locals 1

    sget v0, Ljavax/microedition/lcdui/DCRenderer;->_height:I

    return v0
.end method

.method public static isGLReady()Z
    .locals 1

    sget-boolean v0, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    return v0
.end method

.method public static sleepUntilTexturesLoaded()V
    .locals 2

    :goto_0
    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {}, Lcom/dchoc/compat/Compat;->wakeRenderer()V

    const-wide/16 v0, 0x32

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 9

    const/4 v6, 0x5

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    move-object v1, p1

    check-cast v1, Ljavax/microedition/khronos/opengles/GL11;

    sget v2, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    sget v2, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    if-gez v2, :cond_0

    sput v6, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    :cond_0
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v2

    if-nez v2, :cond_1

    sget v2, Ljavax/microedition/lcdui/DCRenderer;->smFrameCounter:I

    if-ge v2, v6, :cond_3

    :cond_1
    move v2, v3

    :goto_0
    if-eqz v2, :cond_2

    const/16 v2, 0xc11

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    invoke-interface {v1, v5, v5, v5, v7}, Ljavax/microedition/khronos/opengles/GL11;->glClearColor(FFFF)V

    const/16 v2, 0x4000

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glClear(I)V

    const/16 v2, 0xc11

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    :cond_2
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v2

    if-eqz v2, :cond_4

    sput-boolean v4, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    sget-object v1, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    :goto_1
    return-void

    :cond_3
    move v2, v4

    goto :goto_0

    :cond_4
    sput-boolean v3, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    sget-object v2, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz v2, :cond_7

    sget-object v2, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v2

    if-lez v2, :cond_7

    sget-object v5, Ljavax/microedition/lcdui/DCRenderer;->smProcessingTexturesLock:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    sget-object v2, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dchoc/opengl/OGLTexture;

    move-object v0, p1

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    move-object v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/opengl/OGLTexture;->load(Ljavax/microedition/khronos/opengles/GL11;)V

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_6
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_7
    const/16 v2, 0x1701

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    iget v2, p0, Ljavax/microedition/lcdui/DCRenderer;->_width:I

    int-to-float v2, v2

    sget v3, Ljavax/microedition/lcdui/DCRenderer;->_height:I

    int-to-float v3, v3

    invoke-static {v1, v7, v2, v7, v3}, Landroid/opengl/GLU;->gluOrtho2D(Ljavax/microedition/khronos/opengles/GL10;FFFF)V

    const/16 v2, 0x1700

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->isGLReady()Z

    move-result v2

    if-eqz v2, :cond_8

    :try_start_2
    invoke-static {}, Ljavax/microedition/lcdui/GLGraphics;->getInstance()Ljavax/microedition/lcdui/GLGraphics;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljavax/microedition/lcdui/GLGraphics;->setGl(Ljavax/microedition/khronos/opengles/GL11;)V

    iget-object v3, p0, Ljavax/microedition/lcdui/DCRenderer;->mDisplayable:Ljavax/microedition/lcdui/Displayable;

    invoke-virtual {v3, v2}, Ljavax/microedition/lcdui/Displayable;->paint(Ljavax/microedition/lcdui/GLGraphics;)V

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glPopMatrix()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_8
    :goto_3
    sget-object v1, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz v1, :cond_c

    sget-object v1, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v1

    if-lez v1, :cond_c

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smProcessingTexturesLock:Ljava/lang/Object;

    monitor-enter v3

    :try_start_3
    sget-object v1, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/opengl/OGLTexture;

    sget-object v2, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_9
    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dchoc/opengl/OGLTexture;

    invoke-virtual {v2}, Lcom/dchoc/opengl/OGLTexture;->getFilename()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/dchoc/opengl/OGLTexture;->getFilename()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    sget-object v7, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v7, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_5

    :catchall_1
    move-exception v1

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1

    :catch_0
    move-exception v1

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DRAW EXCEPTION! "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    :cond_a
    :try_start_4
    move-object v0, p1

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    move-object v2, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/opengl/OGLTexture;->unload(Ljavax/microedition/khronos/opengles/GL11;)V

    sget-object v2, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_b
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_c
    sput-boolean v4, Lcom/dchoc/toolkit/Toolkit;->sm_okToPaint:Z

    goto/16 :goto_1
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 3

    const/16 v2, 0xc11

    const/4 v0, 0x0

    const/4 v1, 0x0

    check-cast p1, Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {p1, v0, v0, p2, p3}, Ljavax/microedition/khronos/opengles/GL11;->glViewport(IIII)V

    const/16 v0, 0x1701

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    const/16 v0, 0x4000

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glClear(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-interface {p1, v1, v1, v1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glClearColor(FFFF)V

    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    const/16 v0, 0x1700

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    iput p2, p0, Ljavax/microedition/lcdui/DCRenderer;->_width:I

    sput p3, Ljavax/microedition/lcdui/DCRenderer;->_height:I

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 4

    const/16 v3, 0x1102

    const/4 v2, 0x0

    const/4 v1, 0x0

    check-cast p1, Ljavax/microedition/khronos/opengles/GL11;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-interface {p1, v1, v1, v1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glClearColor(FFFF)V

    const/16 v0, 0xc50

    invoke-interface {p1, v0, v3}, Ljavax/microedition/khronos/opengles/GL11;->glHint(II)V

    const/16 v0, 0xc52

    invoke-interface {p1, v0, v3}, Ljavax/microedition/khronos/opengles/GL11;->glHint(II)V

    sput-boolean v2, Ljavax/microedition/lcdui/DCRenderer;->mLoadingComplete:Z

    sput-object p1, Ljavax/microedition/lcdui/DCRenderer;->mGL:Ljavax/microedition/khronos/opengles/GL;

    sput-boolean v2, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    return-void
.end method
