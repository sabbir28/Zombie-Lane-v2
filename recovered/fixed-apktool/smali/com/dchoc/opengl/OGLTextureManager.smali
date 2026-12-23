.class public Lcom/dchoc/opengl/OGLTextureManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_TEXTURE_CAPACITY:I = 0x100


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadTexture(II)Lcom/dchoc/opengl/OGLTexture;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/dchoc/opengl/OGLTextureManager;->loadTexture(Ljava/lang/String;I)Lcom/dchoc/opengl/OGLTexture;

    move-result-object v0

    return-object v0
.end method

.method public static loadTexture(Ljava/lang/String;I)Lcom/dchoc/opengl/OGLTexture;
    .locals 6

    new-instance v2, Lcom/dchoc/opengl/OGLTexture;

    invoke-direct {v2, p0, p1}, Lcom/dchoc/opengl/OGLTexture;-><init>(Ljava/lang/String;I)V

    const/4 v1, 0x0

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smProcessingTexturesLock:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/opengl/OGLTexture;

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLTexture;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v1, v0

    :cond_1
    if-eqz v1, :cond_4

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/opengl/OGLTexture;

    invoke-virtual {v0}, Lcom/dchoc/opengl/OGLTexture;->getFilename()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    move-object v0, v1

    :goto_1
    :try_start_1
    monitor-exit v3

    return-object v0

    :cond_4
    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v2

    goto :goto_1
.end method

.method public static unloadTexture(Lcom/dchoc/opengl/OGLTexture;)V
    .locals 2

    sget-object v1, Ljavax/microedition/lcdui/DCRenderer;->smProcessingTexturesLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
